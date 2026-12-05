From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ogre: 14.6.3 -> 14.6.4
Date: Sat, 05 Dec 2026 18:08:57 +0000
Message-ID: <595154.c7442870921@nixpkgs.nixlore.dev>
In-Reply-To: <595154@nixpkgs.nixlore.dev>
References: <595154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595154#issuecomment-7442870921
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595154`
Commit: [`9d9b7950387abb53d8b9b5ff5700f93148a97d82`](https://github.com/NixOS/nixpkgs/commit/9d9b7950387abb53d8b9b5ff5700f93148a97d82) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d9b7950387abb53d8b9b5ff5700f93148a97d82..pull/595154/head))
Merge: [`3d2ef270f0449b1ee307807cdb05b8376e6b39b9`](https://github.com/NixOS/nixpkgs/commit/3d2ef270f0449b1ee307807cdb05b8376e6b39b9)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/47543079009/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/324bhpmw0rcplrc8ppl0ljm5r6f3k8v8-opencv-4.13.0-cxxdev \
  /nix/store/v54knplsprnvzjkhbfbzsh7h8q4nnw6m-cegui-0-unstable-2025-04-06 \
  /nix/store/gp3ikv03i056vwm2ksnj8hs6fv1dkgzc-opencv-4.13.0 \
  /nix/store/149vik4gqr12v91qckrcpcqim8nrch4b-opencv-4.13.0-cxxdev \
  /nix/store/6m48pi09cyx1pafzgcb3br9s0c0yh5q8-ogre-14.6.4 \
  /nix/store/2a4dz6jk8x612ds5p63ilp9gggb92nvs-opencv-4.13.0-package_tests \
  /nix/store/f5a2x1qd0lllwjyyxs8lys73q19iym2z-opencv-4.13.0-package_tests \
  /nix/store/7l89r0r47zl3hqcjvwnqs4z55vgkd6f3-linux-enable-ir-emitter-6.1.2 \
  /nix/store/rrzv2hbbv6ywn7yfqdspwpvsgxcrf4s4-opencv-4.13.0 \
  /nix/store/p2ccv0jqx60kq1bpcdjqysp6k6ag7mj6-howdy-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/xjhcdr6mm87q98szbh8bs45ss33g26if-cegui-0-unstable-2025-04-06 \
  /nix/store/6358wnbxw20gxgdbiv1jih8i22k7sdi9-ogre-14.6.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/z2jsa3nmhdg86gjinfl83ynyz1568mxy-ogre-14.6.4
```
---
### `x86_64-linux`
:white_check_mark: 6 packages built:

- cegui
- ogre (ogre_14)
- linux-enable-ir-emitter
- python314Packages.opencv4Full
- howdy
- python313Packages.opencv4Full

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- ogre (ogre_14)
- cegui

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ogre (ogre_14)
