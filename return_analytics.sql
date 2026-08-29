CREATE DATABASE return_analytics;
USE return_analytics;
USE return_analytics;

SELECT COUNT(*) AS total_rows
FROM cleaned_returns;
USE return_analytics;

DROP TABLE cleaned_returns;
SHOW TABLES;
USE return_analytics;
SHOW TABLES;

SELECT *
FROM cleaned_returns
LIMIT 5;
USE return_analytics;

SHOW TABLES;
SELECT
    COUNT(*) AS total_orders,
    SUM(CASE 
        WHEN Return_Status = 'Returned' THEN 1 
        ELSE 0 
    END) AS returned_orders,
    ROUND(
        SUM(CASE 
            WHEN Return_Status = 'Returned' THEN 1 
            ELSE 0 
        END) * 100.0 / COUNT(*),
        2
    ) AS return_rate_percentage
FROM cleaned_returns;
SELECT
    Product_Category,
    COUNT(*) AS total_orders,
    SUM(CASE 
        WHEN Return_Status = 'Returned' THEN 1 
        ELSE 0 
    END) AS returned_orders,
    ROUND(
        SUM(CASE 
            WHEN Return_Status = 'Returned' THEN 1 
            ELSE 0 
        END) * 100.0 / COUNT(*),
        2
    ) AS return_rate_percentage
FROM cleaned_returns
GROUP BY Product_Category
ORDER BY return_rate_percentage DESC;

SELECT
    Return_Reason,
    COUNT(*) AS returned_orders
FROM cleaned_returns
WHERE Return_Status = 'Returned'
GROUP BY Return_Reason
ORDER BY returned_orders DESC;

SELECT
    Product_Category,
    COUNT(*) AS returned_orders,
    ROUND(SUM(Return_Cost), 2) AS total_return_cost,
    ROUND(SUM(Profit_Loss), 2) AS total_profit_loss
FROM cleaned_returns
WHERE Return_Status = 'Returned'
GROUP BY Product_Category
ORDER BY total_profit_loss ASC;

SELECT
    Product_Category,
    COUNT(*) AS returned_orders,
    ROUND(AVG(Return_Cost), 2) AS average_return_cost
FROM cleaned_returns
WHERE Return_Status = 'Returned'
GROUP BY Product_Category
ORDER BY average_return_cost DESC;

SELECT
    User_Gender,
    COUNT(*) AS total_orders,
    SUM(CASE
        WHEN Return_Status = 'Returned' THEN 1
        ELSE 0
    END) AS returned_orders,
    ROUND(
        SUM(CASE
            WHEN Return_Status = 'Returned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS return_rate_percentage
FROM cleaned_returns
GROUP BY User_Gender
ORDER BY return_rate_percentage DESC;

SELECT
    COUNT(*) AS returned_orders,
    ROUND(AVG(Days_to_Return), 2) AS average_days_to_return,
    MIN(Days_to_Return) AS minimum_days,
    MAX(Days_to_Return) AS maximum_days
FROM cleaned_returns
WHERE Return_Status = 'Returned';

SELECT
    Product_Category,
    COUNT(*) AS returned_orders
FROM cleaned_returns
WHERE Return_Status = 'Returned'
GROUP BY Product_Category
ORDER BY returned_orders DESC;

SELECT
    Return_Status,
    COUNT(*) AS total_orders,
    ROUND(SUM(Order_Value), 2) AS total_order_value,
    ROUND(AVG(Order_Value), 2) AS average_order_value
FROM cleaned_returns
GROUP BY Return_Status
ORDER BY total_order_value DESC;

SELECT
    COUNT(*) AS loss_making_orders,
    ROUND(SUM(Profit_Loss), 2) AS total_loss,
    ROUND(AVG(Profit_Loss), 2) AS average_loss_per_order,
    ROUND(MIN(Profit_Loss), 2) AS maximum_loss
FROM cleaned_returns
WHERE Profit_Loss < 0;