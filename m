From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic-greeter: Flashing underscore, fails to load login screen after recent update
Date: Sun, 05 Oct 2025 06:34:25 +0000
Message-ID: <448617.c3368795129@nixpkgs.nixlore.dev>
In-Reply-To: <448617@nixpkgs.nixlore.dev>
References: <448617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448617#issuecomment-3368795129
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on Intel (here's a copy of my `fastfetch` on the new SSD)

```
❯ fastfetch
           ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖             gavin@gavin-laptop-nixos-1
           ▜███▙       ▜███▙  ▟███▛             --------------------------
            ▜███▙       ▜███▙▟███▛       ▗      OS: NixOwOS 25.11 (Xantusia) x86_64
     ▐▄      ▜███▙       ▜██████▛    ▄▄▞▀▛      Host: 20L7S37500 (ThinkPad T480s)
      ▜▀▀▀▄▄  ▜█████████▙ ▜████▛  ▄█▛▀  ▗▘      Kernel: Linux 6.16.9
       ▌   ▀█▄▟██████████▙ ▜███▙▟█▛    ▗▞       Uptime: 10 hours, 52 mins
       ▐  ▙▖▟▙▄▄▖           ▜████▙▄▟▘  ▟▘       Packages: 1275 (nix-system), 545 (nix-user)
        ▜▖▝████▛             ▜██▛██▄▄▄▞▘        Shell: bash 5.3.3
         ▝▟███▛ ▀▚▄       ▄▞▀ ▜▛ ▟███▛          Display (IVO057D): 1920x1080 in 14", 60 Hz [Built-in]
 ▟███████████▛ ▗▄▄▞▘     ▝▚▄▄▖  ▟██████████▙    DE: COSMIC
 ▜██████████▛  /// ▟▘ ▄ ▝▙ /// ▟███████████▛    WM: cosmic-comp (Wayland)
       ▟███▛ ▟▙    ▜▄▟▀▙▄▛    ▟███▛             Theme: Breeze [GTK2]
      ▟███▛ ▟██▙             ▟███▛      ▄       Icons: breeze [GTK2/3/4]
     ▟███▛  ▜███▙           ▝▀▀▀▀  ▗▄▛▀▀        Font: Noto Sans (10pt) [GTK2/3/4]
     ▜██▛  ▗▌▜███▙ ▜██████████████████▛         Cursor: breeze (24px)
      ▜▛  ▗▛ ▟████▙ ▜████████████████▛          Terminal: .cosmic-term-wr
          ▝▌▟██████▙     ▄▄▜███▙                CPU: Intel(R) Core(TM) i5-8350U (8) @ 3.60 GHz
           ▟███▛▜███▙▄▄▟▀▘  ▜███▙               GPU: Intel UHD Graphics 620 @ 1.10 GHz [Integrated]
          ▟███▛▄▄▜███▙       ▜███▙              Memory: 11.38 GiB / 23.22 GiB (49%)
          ▝▀▀▀    ▀▀▀▀▘       ▀▀▀▘              Swap: 1.22 MiB / 33.96 GiB (0%)
                                                Disk (/): 39.26 GiB / 907.16 GiB (4%) - btrfs
                                                Local IP (wlp61s0): 10.8.19.122/18
                                                Battery (01AV479): 86% [Charging, AC Connected]
                                                Locale: en_US.UTF-8
```

And I'm using just standard COSMIC, with

```
    services.displayManager.cosmic-greeter.enable = true;
    services.desktopManager.cosmic.enable = true;
```

_However_, about a month and a half ago for a few days, I did use KDE Plasma with COSMIC greeter and without COSMIC DE to do some testing. I then switched back to having both KDE plasma and COSMIC available, and then only COSMIC available again.
