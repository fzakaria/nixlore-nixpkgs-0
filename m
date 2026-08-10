From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug: masterpdfeditor4 is missing its icon on Gnome using NixOS 26.06
Date: Mon, 10 Aug 2026 23:43:17 +0000
Message-ID: <551308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551308
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug: `masterpdfeditor4` is missing its icon on Gnome using NixOS 26.05.

https://github.com/user-attachments/assets/2e37ab0a-91ba-4708-857a-07cd0d7eb438
```
environment.systemPackages = [
    pkgs.masterpdfeditor4
  ];
```
Here is my system:
```
OS: NixOS 26.05 (Yarara) x86_64
Host: UDPC-1
Kernel: Linux 6.18.43
Uptime: 18 mins
Packages: 71 (flatpak), 2071 (nix-system)
Shell: fish 4.7.1
Display (Philips Consumer Electronics Company 24"): 1920x1080 in 24", 60 Hz [External] *
Display (PHLC324): 1920x1080 in 24", 60 Hz [External]
DE: GNOME 50.4
WM: Mutter (Wayland)
WM Theme: Adwaita
Theme: Adwaita [GTK2/3/4]
Icons: Papirus-Dark [GTK2/3/4]
Font: Adwaita Sans (11pt) [GTK2/3/4]
Cursor: Adwaita (24px)
Terminal: .com.github.ame
CPU: AMD Ryzen 7 5700G (16) @ 4.67 GHz
GPU: AMD Radeon Vega Series / Radeon Vega Mobile Series [Integrated]
Memory: 11.93 GiB / 30.73 GiB (39%)
Swap: 0 B / 15.36 GiB (0%)
Disk (/): 961.44 GiB / 1.79 TiB (52%) - ext4
Local IP (wlp3s0): 192.168.2.117/24
Locale: de_DE.UTF-8
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/551308
