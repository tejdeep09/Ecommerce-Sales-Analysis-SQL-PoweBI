create database commersales;
use commersales;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


INSERT INTO customers VALUES
(1,'Amit Sharma','Delhi','2023-01-10'),
(2,'Priya Verma','Mumbai','2023-01-15'),
(3,'Rahul Singh','Bangalore','2023-02-01'),
(4,'Sneha Iyer','Chennai','2023-02-10'),
(5,'Karan Mehta','Pune','2023-02-20'),
(6,'Neha Kapoor','Hyderabad','2023-03-05'),
(7,'Rohit Jain','Jaipur','2023-03-12'),
(8,'Anjali Das','Kolkata','2023-03-18'),
(9,'Vikas Gupta','Noida','2023-04-01'),
(10,'Pooja Nair','Kochi','2023-04-10');

INSERT INTO products VALUES
(101,'Laptop','Electronics'),
(102,'Smartphone','Electronics'),
(103,'Headphones','Accessories'),
(104,'Office Chair','Furniture'),
(105,'Desk Lamp','Furniture'),
(106,'Backpack','Accessories'),
(107,'Wireless Mouse','Accessories'),
(108,'Monitor','Electronics');

INSERT INTO orders VALUES
(1001,1,'2023-07-01',55000),
(1002,2,'2023-07-03',30000),
(1003,1,'2023-07-10',2000),
(1004,3,'2023-07-15',45000),
(1005,4,'2023-08-01',15000),
(1006,2,'2023-08-05',1200),
(1007,5,'2023-08-10',8000),
(1008,6,'2023-08-18',60000),
(1009,1,'2023-09-01',10000),
(1010,7,'2023-09-05',2500),
(1011,8,'2023-09-12',18000),
(1012,9,'2023-09-20',40000);

INSERT INTO order_items VALUES
(1,1001,101,1,55000),
(2,1002,102,1,30000),
(3,1003,103,1,2000),
(4,1004,108,1,45000),
(5,1005,104,1,15000),
(6,1006,103,1,1200),
(7,1007,106,2,4000),
(8,1008,101,1,60000),
(9,1009,105,2,5000),
(10,1010,107,1,2500),
(11,1011,104,1,18000),
(12,1012,102,1,40000),
(13,1001,107,1,1500),
(14,1004,103,2,2000),
(15,1008,108,1,30000);


select * from customers;
select * from products;
select * from orders;
select * from order_items;