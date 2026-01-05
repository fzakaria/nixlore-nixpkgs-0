From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GSmartControl: error on launch
Date: Mon, 05 Jan 2026 21:44:51 +0000
Message-ID: <477289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477289
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I am getting an error when launching `GSmartControl 2.0.2` using `NixOS 25.05`:
```
gsmartcontrol 
<error> [hz] Error: gspawn: Failed to execute child process “smartctl” (No such file or directory)
<error> [app] bool CommandExecutor::execute(): cmdex_.execute() failed.
```
https://github.com/user-attachments/assets/17619e04-0c00-425e-9b6f-a135cad09c77

### Steps to reproduce

Simply try to launch `GSmartControl 2.0.2` using `NixOS 25.05`.

### Expected behaviour

GSmartControl should launch without errors.

### Additional context

This is my system:
```
OS: NixOS 25.05 (Warbler) x86_64
Host: UDPC-1
Kernel: Linux 6.18.2
Uptime: 4 hours, 51 mins
Packages: 1901 (nix-system), 64 (flatpak)
Shell: fish 4.0.8
Display (PHLC324): 1920x1080 @ 60 Hz in 24" [External] *
Display (PHLC324): 1920x1080 @ 60 Hz in 24" [External]
DE: GNOME 48.2
WM: Mutter (X11)
WM Theme: Adwaita
Theme: Adwaita [GTK2/3/4]
Icons: Papirus-Dark [GTK2/3/4]
Font: Adwaita Sans (11pt) [GTK2/3/4]
Cursor: Adwaita (24px)
Terminal: .com.github.ame
CPU: AMD Ryzen 7 5700G (16) @ 4.67 GHz
GPU: AMD Radeon Vega Series / Radeon Vega Mobile Series [Integrated]
Memory: 16.62 GiB / 30.72 GiB (54%)
Swap: 0 B / 15.36 GiB (0%)
Disk (/): 854.19 GiB / 1.79 TiB (47%) - ext4
Local IP (wlp3s0): 192.168.2.117/24
Locale: de_DE.UTF-8
```
### System metadata

nix-shell -p nix-info --run "nix-info -m"
these 6 paths will be fetched (0.76 MiB download, 10.24 MiB unpacked):
  /nix/store/4zpfjm2r6chc8b10c1xa1d6asy100sqv-file-5.45
  /nix/store/rwyj9q50lxgg2krci51hr7afiql2p8km-gnu-config-2024-01-01
  /nix/store/xpsgmdsqym0ydx6hkvpxrp6174s4fwbl-gnumake-4.4.1
  /nix/store/5wf9wpdkxs30811kfgkicn9i3nz9jhsh-patchelf-0.15.0
  /nix/store/lfwfj17y9fpjb73nsj2m35rmkh587a0x-stdenv-linux
  /nix/store/f244pq7qm9ga22jpa4l0vca2ys4q7wh7-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/rwyj9q50lxgg2krci51hr7afiql2p8km-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/4zpfjm2r6chc8b10c1xa1d6asy100sqv-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/xpsgmdsqym0ydx6hkvpxrp6174s4fwbl-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5wf9wpdkxs30811kfgkicn9i3nz9jhsh-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/f244pq7qm9ga22jpa4l0vca2ys4q7wh7-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/lfwfj17y9fpjb73nsj2m35rmkh587a0x-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.05 (Warbler), 25.05.813798.40ee5e1944be`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/ifk8ak1kbx26l6hdz0aib07s4y577l39-nixos-25.05/nixos`

### Notify maintainers

@qknight could you please take a look.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477289
