From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-array: 0.9.6 -> 1.0.0
Date: Mon, 13 Apr 2026 15:24:05 +0000
Message-ID: <509192.c4237561926@nixpkgs.nixlore.dev>
In-Reply-To: <509192@nixpkgs.nixlore.dev>
References: <509192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509192#issuecomment-4237561926
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-merge-bot merge

---

Manually test, it works well. 
```
[yanganto@p14s]$ I2026-04-13 23:21:10.108538 instance.cpp:1420] Override Enabled Addons: {}
I2026-04-13 23:21:10.110354 instance.cpp:1421] Override Disabled Addons: {}
I2026-04-13 23:21:10.115589 addonmanager.cpp:204] Loaded addon wayland
I2026-04-13 23:21:10.119541 addonmanager.cpp:204] Loaded addon xcb
I2026-04-13 23:21:10.122394 addonmanager.cpp:204] Loaded addon quickphrase
I2026-04-13 23:21:10.123400 addonmanager.cpp:204] Loaded addon clipboard
I2026-04-13 23:21:10.123737 addonmanager.cpp:204] Loaded addon imselector
I2026-04-13 23:21:10.124262 keyboard.cpp:229] Attempting to load keyboard from: ["/nix/store/236vd39km0m7h18gs04mfwcd4fzvyng5-xkeyboard-config-2.47/etc/X11/xkb"] Rule: evdev
I2026-04-13 23:21:10.126804 addonmanager.cpp:204] Loaded addon keyboard
I2026-04-13 23:21:10.128053 addonmanager.cpp:204] Loaded addon waylandim
I2026-04-13 23:21:10.128637 addonmanager.cpp:204] Loaded addon unicode
I2026-04-13 23:21:10.130643 addonmanager.cpp:204] Loaded addon dbus
I2026-04-13 23:21:10.131620 addonmanager.cpp:204] Loaded addon dbusfrontend
I2026-04-13 23:21:10.133087 addonmanager.cpp:204] Loaded addon fcitx4frontend
I2026-04-13 23:21:10.134447 addonmanager.cpp:204] Loaded addon ibusfrontend
I2026-04-13 23:21:10.135494 addonmanager.cpp:204] Loaded addon xim
I2026-04-13 23:21:10.151775 inputmethodmanager.cpp:210] Found 749 input method(s) in addon keyboard
I2026-04-13 23:21:10.152668 addonmanager.cpp:204] Loaded addon kimpanel
I2026-04-13 23:21:10.153144 addonmanager.cpp:204] Loaded addon virtualkeyboard
I2026-04-13 23:21:10.164567 classicui.cpp:110] Created classicui for wayland display:
I2026-04-13 23:21:10.164584 addonmanager.cpp:204] Loaded addon classicui
I2026-04-13 23:21:10.165409 addonmanager.cpp:204] Loaded addon notificationitem
I2026-04-13 23:21:10.166123 addonmanager.cpp:204] Loaded addon notifications
I2026-04-13 23:21:10.167853 dbusmodule.cpp:841] Service name change: org.fcitx.Fcitx5  :1.171
I2026-04-13 23:21:10.167885 kimpanel.cpp:116] Kimpanel new owner:
I2026-04-13 23:21:10.167894 virtualkeyboard.cpp:218] VirtualKeyboard new owner:
I2026-04-13 23:21:11.299624 array.cpp:72] OK: found array.db!!!
I2026-04-13 23:21:11.299879 addonmanager.cpp:204] Loaded addon array
```
