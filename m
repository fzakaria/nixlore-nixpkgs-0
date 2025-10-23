From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fcitx5
Date: Thu, 23 Oct 2025 12:58:05 +0000
Message-ID: <454887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454887
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Attempt to update system with fctix5 declared in system packages.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
sudo nixos-rebuild switch --flake ~/nix_configs#<hostname>
building the system configuration...
error: Cannot build '/nix/store/0qy4sypfpw5bllzd3kqfwqvn1bchk84n-fcitx5-qt6-5.1.10.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/mw1s30mriq3vflg9pkck5ivpr7hhzcnv-fcitx5-qt6-5.1.10
       Last 25 log lines:
       >     KDE_INSTALL_INFODIR
       >     KDE_INSTALL_KCFGDIR
       >     KDE_INSTALL_KCONFUPDATEDIR
       >     KDE_INSTALL_KNOTIFY5RCDIR
       >     KDE_INSTALL_KSERVICES5DIR
       >     KDE_INSTALL_KSERVICETYPES5DIR
       >     KDE_INSTALL_KXMLGUI5DIR
       >     KDE_INSTALL_LIBDIR
       >     KDE_INSTALL_LIBEXECDIR
       >     KDE_INSTALL_LOCALEDIR
       >     KDE_INSTALL_LOCALSTATEDIR
       >     KDE_INSTALL_MANDIR
       >     KDE_INSTALL_METAINFODIR
       >     KDE_INSTALL_MIMEDIR
       >     KDE_INSTALL_PLUGINDIR
       >     KDE_INSTALL_QMLDIR
       >     KDE_INSTALL_QTPLUGINDIR
       >     KDE_INSTALL_SBINDIR
       >     KDE_INSTALL_SOUNDDIR
       >     KDE_INSTALL_SYSCONFDIR
       >     KDE_INSTALL_TEMPLATEDIR
       >     KDE_INSTALL_WALLPAPERDIR
       >
       >
       > CMake Generate step failed.  Build files cannot be regenerated correctly.
       For full logs, run:
         nix log /nix/store/0qy4sypfpw5bllzd3kqfwqvn1bchk84n-fcitx5-qt6-5.1.10.drv
error: Cannot build '/nix/store/wx9iawqk38z2cysbkmkv8kxf8brq8yb7-fcitx5-configtool-5.1.10.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/q4azhcym4k9cxxf00qzm9gv9qy88fqx0-fcitx5-configtool-5.1.10
error: Cannot build '/nix/store/i5fifqx6qzzx8n4s3f3q69s4qq9nj24z-fcitx5-with-addons-5.1.14.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yaj8v4f8hrjviis5wddpsr1jzf1idwkr-fcitx5-with-addons-5.1.14
error: Cannot build '/nix/store/5mnclmw5qx4wv59rcbansscw40izwsp0-fcitx5-configtool-5.1.10_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/v2zy4v2a7z1016qk3by4824vzb3s4w9a-fcitx5-configtool-5.1.10_fish-completions
error: Cannot build '/nix/store/bjyi1i20q9d43zbd5xx16vg87dnmvkzx-gtk3-immodule.cache.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vzg6zijwwhshq7pvg5bnc88sdai4hh28-gtk3-immodule.cache
error: Cannot build '/nix/store/6ys0z216x93z5abm5izcxikd1a4wqmlj-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qkbx6xywlnamwcmrngr953lspank76xa-man-paths
error: Cannot build '/nix/store/ilgw42bqmkznhgry4y54rl2kq92f1y1f-set-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6a9s1bm2mgv0ziy8sr3fy7zxnydk95mr-set-environment
error: Cannot build '/nix/store/xlz97f0b2was46kg57xzwbdpbrrz0s6s-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k5d9q1mn9ipdx2z6hbcb1lrn0mld22iw-system-path
error: Cannot build '/nix/store/2ski3qx7bdbv3gk9iahrxg8vbdzy14gy-nixos-system-vyasapura-25.11.20251022.01f116e.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/n0qndjgqaq6w34pjc09fharm9dy91ygs-nixos-system-vyasapura-25.11.20251022.01f116e
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/ryann/nix_configs#nixosConfigurations."vyasapura".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

fastfetch
          ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖
          ▜███▙       ▜███▙  ▟███▛             ---------------
           ▜███▙       ▜███▙▟███▛              OS: NixOS 25.11 (Xantusia) x86_64
            ▜███▙       ▜██████▛               Host: Katana 15 B13VFK (REV:1.0)
     ▟█████████████████▙ ▜████▛     ▟▙         Kernel: Linux 6.16.9
    ▟███████████████████▙ ▜███▙    ▟██▙        Uptime: 2 hours, 48 mins
           ▄▄▄▄▖           ▜███▙  ▟███▛        Packages: 6393 (nix-system), 5421 (nix-user), 10 (flatpak-system), 81 (flatpak-user)
          ▟███▛             ▜██▛ ▟███▛         Shell: fish 4.1.1
         ▟███▛               ▜▛ ▟███▛          Display (CMN154C): 2560x1440 @ 1.5x in 16", 165 Hz [Built-in]
▟███████████▛                  ▟██████████▙    DE: KDE Plasma
▜██████████▛                  ▟███████████▛    WM: KWin (Wayland)
      ▟███▛ ▟▙               ▟███▛             WM Theme: Breeze
     ▟███▛ ▟██▙             ▟███▛              Theme: Breeze (Dark) [Qt], Breeze-Dark [GTK2], Breeze [GTK3/4]
    ▟███▛  ▜███▙           ▝▀▀▀▀               Icons: Tela-purple-dark [Qt], Tela-purple-dark [GTK2/3/4]
    ▜██▛    ▜███▙ ▜██████████████████▛         Font: Noto Sans (10pt) [Qt], Noto Sans (10pt) [GTK2/3/4]
     ▜▛     ▟████▙ ▜████████████████▛          Cursor: breeze (24px)
           ▟██████▙       ▜███▙                Terminal: WezTerm 0-unstable-2025-08-14
          ▟███▛▜███▙       ▜███▙               Terminal Font: Courier Prime
         ▟███▛  ▜███▙       ▜███▙              CPU: 13th Gen Intel(R) Core(TM) i7-13620H (16) @ 4.90 GHz
         ▝▀▀▀    ▀▀▀▀▘       ▀▀▀▘              GPU 1: NVIDIA GeForce RTX 4060 Max-Q / Mobile [Discrete]
                                               GPU 2: Intel UHD Graphics @ 1.50 GHz [Integrated]
                                               Memory: 5.77 GiB / 15.33 GiB (38%)
                                               Swap: 1.77 GiB / 7.66 GiB (23%)
                                               Disk (/): 433.71 GiB / 650.17 GiB (67%) - btrfs
                                               Disk (/mnt/Lexar_SSD): 463.94 GiB / 953.85 GiB (49%) - btrfs
                                               Local IP (wlo1): 192.168.1.9/24
                                               Battery (BIF0_9): 60% [AC Connected]
                                               Locale: en_SG.UTF-8

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@poscat0x04

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454887
