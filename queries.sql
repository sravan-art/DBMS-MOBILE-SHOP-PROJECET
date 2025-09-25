
CREATE TABLE Roles (
    role_id INT PRIMARY KEY AUTO_INCREMENT,
    role_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255)
);


CREATE TABLE Permissions (
    permission_id INT PRIMARY KEY AUTO_INCREMENT,
    permission_name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255)
);


CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    
);

CREATE TABLE Logins (
    login_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    login_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    status VARCHAR(20) CHECK (status IN ('SUCCESS', 'FAILED')),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);


CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) UNIQUE,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255)
);


CREATE TABLE Mobiles (
    mobile_id INT PRIMARY KEY AUTO_INCREMENT,
    brand VARCHAR(50) NOT NULL,
    model VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0
);


CREATE TABLE Sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    mobile_name VARCHAR(50) NOT NULL,
    sale_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    quantity INT NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
  
);


CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    sale_id INT NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(12,2) NOT NULL,
    method VARCHAR(50) CHECK (method IN ('CASH','CARD','UPI','BANK_TRANSFER')),
    status VARCHAR(20) CHECK (status IN ('PENDING','COMPLETED','FAILED')),
    FOREIGN KEY (sale_id) REFERENCES Sales(sale_id)
);


INSERT INTO Roles (role_name, description) VALUES
('Admin', 'System administrator'),
('SalesExec', 'Handles sales'),
('Technician', 'Handles service');



INSERT INTO Permissions (permission_name, description) VALUES
('ADD_MOBILE', 'Add new mobile phones'),
('PROCESS_SALE', 'Handle customer sales'),
('VIEW_REPORTS', 'View sales reports');



INSERT INTO Users (username, email, password_hash) VALUES
('Amit', 'amit@example.com', 'hashedpwd1'),
('Masthan', 'masthan@example.com', 'hashedpwd2'),
('Srinu', 'srinu@example.com', 'hashedpwd3'),
('Priya', 'priya@example.com', 'hashedpwd4');


INSERT INTO Customers (name, phone, email, address) VALUES
('Ravi Kumar', '9876543210', 'ravi@example.com', 'Delhi'),
('Bhaskar', '9635283999', 'bhaskar@example.com', 'Anbra Pradesh'),
('Arun teja', '7989247397', 'Teja@example.com', 'Telangana'),
('Neha Singh', '9123456789', 'neha@example.com', 'Mumbai');


INSERT INTO Mobiles (brand, model, price, stock) VALUES
('Samsung', 'Galaxy S23', 70000, 10),
('Apple', 'iPhone 15', 60000, 35),
('OnePlus', 'Nord CE 3 Lite', 25000, 20),
('Infinix','GT 30 Pro 5G', 30000, 50),
('Motorola', 'G86 Power', 17999, 20),
('Motorola', 'G96 5G', 17785, 20),
('Samsung', 'Galaxy Z Fold6 5G', 124999, 10),
('Apple', 'iPhone 16', 90000, 20),
('Vivo', 'Vivo X200', 95000, 20),
('Realme', '15T', 22200, 30),
('iQ', 'Neo 10', 41000, 15),
('OPPO','Reno14 5G',37998,4),
('OPPO', 'Reno14 Pro 5G', 60000,5);

INSERT INTO Sales (customer_id, mobile_name, quantity, total_amount) VALUES
(1,  'Galaxy S23', 1, 70000.00),
(2, 'iPhone 15', 1, 60000.00),
(3, 'iPhone 16', 1, 90000.00),
(4, 'Reno14 Pro 5G,GT 30 Pro 5G', 2, 90000.00);  


INSERT INTO Payments (sale_id, amount, method, status) VALUES
(1, 70000.00, 'CASH', 'COMPLETED'),
(2, 60000.00, 'CARD', 'PENDING'),
(3, 90000.00, 'CASH', 'COMPLETED'),
(4, 90000.00, 'BANK_TRANSFER', 'COMPLETED');

select *from Sales;
select* from Users;
select * from Mobiles where brand LIKE 'S%';
select *from Mobiles where price < 50000;
select * from Payments where method = 'UPI';
select brand,model from Mobiles;
select model from Mobiles where brand='Samsung';
select* from Users where username LIKE '%n';
select* from Payments where status = 'PENDING';
