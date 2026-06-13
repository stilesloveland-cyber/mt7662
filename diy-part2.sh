#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#

# Modify default IP
#sed -i 's/192.168.1.1/192.168.50.5/g' package/base-files/files/bin/config_generate

# Modify default theme
#sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' feeds/luci/collections/luci/Makefile

# Modify hostname
#sed -i 's/OpenWrt/P3TERX-Router/g' package/base-files/files/bin/config_generate
# 启用 MT76x2 (MT7612U/MT7662) 驱动 + 固件
sed -i 's/# CONFIG_PACKAGE_kmod-mt76x2u is not set/CONFIG_PACKAGE_kmod-mt76x2u=y/' .config
sed -i 's/# CONFIG_PACKAGE_firmware-mt76x2u is not set/CONFIG_PACKAGE_firmware-mt76x2u=y/' .config

# 启用 USB 基础依赖（USB无线网卡必备）
sed -i 's/# CONFIG_PACKAGE_kmod-usb-core is not set/CONFIG_PACKAGE_kmod-usb-core=y/' .config
sed -i 's/# CONFIG_PACKAGE_kmod-usb3 is not set/CONFIG_PACKAGE_kmod-usb3=y/' .config
sed -i 's/# CONFIG_PACKAGE_kmod-usb-ohci is not set/CONFIG_PACKAGE_kmod-usb-ohci=y/' .config
sed -i 's/# CONFIG_PACKAGE_kmod-usb-uhci is not set/CONFIG_PACKAGE_kmod-usb-uhci=y/' .config


# 补充 USB 以太网/CDC 驱动（防兼容问题）
sed -i 's/# CONFIG_PACKAGE_kmod-usb-net is not set/CONFIG_PACKAGE_kmod-usb-net=y/' .config
sed -i 's/# CONFIG_PACKAGE_kmod-usb-net-cdc-ether is not set/CONFIG_PACKAGE_kmod-usb-net-cdc-ether=y/' .config

# 强制 defconfig 生效配置
make defconfig
