# ----------------------------------------------
# MINI PROJECT: IRIS FLOWER CLASSIFICATION IN R
# Algorithm: Decision Tree
# Dataset: Iris (Built-in)
# ----------------------------------------------

# 1. Install and Load Required Packages
if(!require(rpart)) install.packages("rpart", dependencies=TRUE)
if(!require(rpart.plot)) install.packages("rpart.plot", dependencies=TRUE)

library(rpart)
library(rpart.plot)

# 2. Load the Dataset
data(iris)
print("First few rows of the dataset:")
print(head(iris))       
print("Dataset Summary:")
print(summary(iris))     

# 3. Split Dataset into Training and Testing Sets (80%-20%)
set.seed(123)
sample_index <- sample(1:nrow(iris), size = 0.8 * nrow(iris))
train_data <- iris[sample_index, ]
test_data <- iris[-sample_index, ]

# 4. Build Decision Tree Model
model <- rpart(Species ~ ., data = train_data, method = "class")
print("Decision Tree model created successfully.")

# 5. Visualize the Tree
rpart.plot(model,
           main = "Decision Tree for Iris Flower Classification",
           type = 2,
           extra = 102,
           fallen.leaves = TRUE)

# 6. Make Predictions on Test Data
predictions <- predict(model, test_data, type = "class")
print("Predictions made successfully.")
print(head(predictions))

# 7. Evaluate Model Performance
conf_matrix <- table(Actual = test_data$Species, Predicted = predictions)
print("Confusion Matrix:")
print(conf_matrix)

accuracy <- sum(diag(conf_matrix)) / sum(conf_matrix)
print(paste("Model Accuracy:", round(accuracy * 100, 2), "%"))

# 8. Visualize Classification Results
plot(test_data$Petal.Length, test_data$Petal.Width,
     col = as.numeric(predictions),
     pch = 19,
     main = "Decision Tree Classification Results",
     xlab = "Petal Length",
     ylab = "Petal Width")
legend("topright", legend = levels(iris$Species),
       col = 1:3, pch = 19)

# 9. Conclusion
print("----------------------------------------------")
print("Conclusion:")
print("The Decision Tree model successfully classifies Iris flowers")
print("into Setosa, Versicolor, and Virginica species.")
print(paste("The achieved accuracy is around", round(accuracy * 100, 2), "%"))
print("This project demonstrates the use of classification algorithms in R.")
print("----------------------------------------------")
