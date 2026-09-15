From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8188eus-aircrack: 2026-06-22 -> 2026-08-18
Date: Tue, 15 Sep 2026 20:03:04 +0000
Message-ID: <563604.c5687322595@nixpkgs.nixlore.dev>
In-Reply-To: <563604@nixpkgs.nixlore.dev>
References: <563604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563604#issuecomment-5687322595
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 563604`
Commit: [`4cae299800b21817ac674ace7cd4e6b692bdefe3`](https://github.com/NixOS/nixpkgs/commit/4cae299800b21817ac674ace7cd4e6b692bdefe3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4cae299800b21817ac674ace7cd4e6b692bdefe3..pull/563604/head))
Merge: [`64b96565f415099c9cd15a0b87402998f480473c`](https://github.com/NixOS/nixpkgs/commit/64b96565f415099c9cd15a0b87402998f480473c)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/35016336574/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/077m2a60lgjn4b4gy1nprgh3i5jlmskk-rtl8188eus-aircrack-7.2.6-unstable-2026-08-18 \
  /nix/store/gdn8wpjcfgx776xcqcpqi7q227n9sqxx-rtl8188eus-aircrack-6.18.52-unstable-2026-08-18 \
  /nix/store/79gjd1gbb7wxsnkbaq5i0a8dy94pnhy9-rtl8188eus-aircrack-7.2.6-unstable-2026-08-18 \
  /nix/store/3b449xfdvi05k54hk3lfigxv3nk4ldkk-rtl8188eus-aircrack-6.18.52-unstable-2026-08-18 \
  /nix/store/2md1ixyv15ypxdvfgjr29wninrzil03d-rtl8188eus-aircrack-7.2.6-unstable-2026-08-18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/zyw97gxha7v68klq12q67cs2l7by7vsz-rtl8188eus-aircrack-7.2.6-unstable-2026-08-18 \
  /nix/store/8bnpllvkkp86099k9vfxg7mw4cdbn3f5-rtl8188eus-aircrack-6.18.52-unstable-2026-08-18
```
---
### `x86_64-linux`
:x: 5 packages failed to build:

- linuxKernel.packages.linux_5_15.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_10.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_1.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_6.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_12.rtl8188eus-aircrack
:white_check_mark: 5 packages built:

- linuxPackages_latest.rtl8188eus-aircrack (linuxKernel.packages.linux_7_2.rtl8188eus-aircrack)
- linuxPackages_xanmod.rtl8188eus-aircrack (linuxKernel.packages.linux_xanmod.rtl8188eus-aircrack)
- linuxPackages.rtl8188eus-aircrack (linuxKernel.packages.linux_6_18.rtl8188eus-aircrack)
- linuxPackages_zen.rtl8188eus-aircrack (linuxKernel.packages.linux_zen.rtl8188eus-aircrack)
- linuxPackages_xanmod_latest.rtl8188eus-aircrack (linuxKernel.packages.linux_xanmod_stable.rtl8188eus-aircrack, linuxPackages_xanmod_stable.rtl8188eus-aircrack)

---
### `aarch64-linux`
:x: 5 packages failed to build:

- linuxKernel.packages.linux_5_10.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_15.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_1.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_6.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_12.rtl8188eus-aircrack
:white_check_mark: 2 packages built:

- linuxPackages.rtl8188eus-aircrack (linuxKernel.packages.linux_6_18.rtl8188eus-aircrack)
- linuxPackages_latest.rtl8188eus-aircrack (linuxKernel.packages.linux_7_2.rtl8188eus-aircrack)
