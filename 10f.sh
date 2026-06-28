#!/bin/bash

echo
echo " Измерение скорости печати на клавиатуре"
echo " напечатайте любую фразу и нажмите Enter"
echo

# Время начала
time1=$(date +%s)

# Ввод текста
read -p " " text

# Время окончания
time2=$(date +%s)

# Подсчет количества символов
quantity=${#text}

# Умножаем на 100
quantity100=$(($quantity*100))

# Вычисляем длительность времени печати
timedif=$(($time2-$time1))

# Промежуточное вычисление скорости печати
speed100=$(($quantity100 / $timedif))

# Скорость печати символов в минуту
speed_minutes=$(($speed100 * 60 / 100))

echo
echo " Скорость, симв/мин.: $speed_minutes"
echo
