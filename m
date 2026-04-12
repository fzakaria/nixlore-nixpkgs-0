From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove nobody/nogroup [part 1]
Date: Sun, 12 Apr 2026 21:51:12 +0000
Message-ID: <509391.c4232817835@nixpkgs.nixlore.dev>
In-Reply-To: <509391@nixpkgs.nixlore.dev>
References: <509391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509391#issuecomment-4232817835
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `8d670525645af9b76adf0517a617b97562580d23`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- domino-chain
- toppler

  :white_check_mark: 36 packages built:

- cabal2nix
- clerk
- i3-layout-manager
- leocad
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nix-prefetch-fossil
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
- nixtamal
- nixtamal.bin
- nixtamal.data
- nixtamal.doc
- nixtamal.lib
- nixtamal.man
- pinentry-rofi
- plasma-hud
- povray
- rofi
- rofi-blezz
- rofi-calc
- rofi-emoji
- rofi-file-browser
- rofi-games
- rofi-menugen
- rofi-pass
- rofi-pass-wayland
- rofi-pulse-select
- rofi-screenshot
- rofi-systemd
- rofi-top
- rofi-unwrapped
- rofi-vpn
- todofi-sh
- wl-mirror

Notes: domino-chain is broken in master; toppler appears to break whenever the povray derivation is changed, even adding an empty line in `postPatch` is enough.
