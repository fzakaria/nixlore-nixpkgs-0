From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: Remove usage of AUR from packages marked as secure
Date: Tue, 04 Aug 2026 16:26:41 +0000
Message-ID: <549179.c5181828975@nixpkgs.nixlore.dev>
In-Reply-To: <549179@nixpkgs.nixlore.dev>
References: <549179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549179#issuecomment-5181828975
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549179`
Commit: [`44cfb2b9d20b5eea5f0b3be347b98726a543a247`](https://github.com/NixOS/nixpkgs/commit/44cfb2b9d20b5eea5f0b3be347b98726a543a247) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44cfb2b9d20b5eea5f0b3be347b98726a543a247..pull/549179/head))
Merge: [`13a9a67edced2f737f86d8a05a51f2cfe0408e05`](https://github.com/NixOS/nixpkgs/commit/13a9a67edced2f737f86d8a05a51f2cfe0408e05)

Triggered by @theCapypara (3512122)
Logs: https://github.com/theCapypara/nixpkgs-review-gha/actions/runs/30923164424/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages marked as broken and skipped:

- rxvt-unicode
- rxvt-unicode-emoji
:x: 2 packages failed to build:

- python313Packages.pynest2d
- python314Packages.pynest2d
:white_check_mark: 38 packages built:

- amarok
- cantata
- epson-escpr2
- fbterm
- gtkhtml
- htop-vim
- icon-slicer
- libgaminggear
- libsForQt5.qtstyleplugins
- linuxKernel.packages.linux_5_10.netatop
- linuxKernel.packages.linux_5_15.netatop
- linuxKernel.packages.linux_6_1.netatop
- linuxKernel.packages.linux_6_12.netatop
- linuxPackages.netatop (linuxKernel.packages.linux_6_18.netatop)
- linuxKernel.packages.linux_6_6.netatop
- linuxPackages_latest.netatop (linuxKernel.packages.linux_7_1.netatop)
- linuxPackages_xanmod.netatop (linuxKernel.packages.linux_xanmod.netatop)
- linuxPackages_xanmod_latest.netatop (linuxKernel.packages.linux_xanmod_latest.netatop, linuxPackages_xanmod_stable.netatop)
- linuxPackages_zen.netatop (linuxKernel.packages.linux_zen.netatop)
- openmsx
- openzone-cursors
- pdisk
- pokerth
- pokerth-server
- python313Packages.libsavitar
- python313Packages.sip4
- python314Packages.libsavitar
- python314Packages.sip4
- roccat-tools
- rxvt-unicode-unwrapped
- rxvt-unicode-unwrapped-emoji
- seafile-client
- stacktile
- taglib_extras
- thc-secure-delete
- webos.novacomd
- winbox3
- xiphos

---
### `aarch64-linux`
:fast_forward: 2 packages marked as broken and skipped:

- rxvt-unicode
- rxvt-unicode-emoji
:x: 2 packages failed to build:

- python313Packages.pynest2d
- python314Packages.pynest2d
:white_check_mark: 35 packages built:

- amarok
- cantata
- epson-escpr2
- fbterm
- gtkhtml
- htop-vim
- icon-slicer
- libgaminggear
- libsForQt5.qtstyleplugins
- linuxKernel.packages.linux_5_10.netatop
- linuxKernel.packages.linux_5_15.netatop
- linuxKernel.packages.linux_6_1.netatop
- linuxKernel.packages.linux_6_12.netatop
- linuxPackages.netatop (linuxKernel.packages.linux_6_18.netatop)
- linuxKernel.packages.linux_6_6.netatop
- linuxPackages_latest.netatop (linuxKernel.packages.linux_7_1.netatop)
- openmsx
- openzone-cursors
- pdisk
- pokerth
- pokerth-server
- python313Packages.libsavitar
- python313Packages.sip4
- python314Packages.libsavitar
- python314Packages.sip4
- roccat-tools
- rxvt-unicode-unwrapped
- rxvt-unicode-unwrapped-emoji
- seafile-client
- stacktile
- taglib_extras
- thc-secure-delete
- webos.novacomd
- winbox3
- xiphos

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 2 packages marked as broken and skipped:

- rxvt-unicode
- rxvt-unicode-emoji
:white_check_mark: 10 packages built:

- htop-vim
- pdisk
- python313Packages.libsavitar
- python313Packages.sip4
- python314Packages.libsavitar
- python314Packages.sip4
- rxvt-unicode-unwrapped
- rxvt-unicode-unwrapped-emoji
- taglib_extras
- thc-secure-delete
