From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.0.0 -> 17.1.0
Date: Sun, 15 Mar 2026 09:46:21 +0000
Message-ID: <500026.c4062672364@nixpkgs.nixlore.dev>
In-Reply-To: <500026@nixpkgs.nixlore.dev>
References: <500026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500026#issuecomment-4062672364
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500026`
Commit: [`4255da06b9fcf7362ab99cd74d8fab62b7a139b0`](https://github.com/NixOS/nixpkgs/commit/4255da06b9fcf7362ab99cd74d8fab62b7a139b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4255da06b9fcf7362ab99cd74d8fab62b7a139b0..pull/500026/head))
Merge: [`60acf0564e14884013a6888be0d4f6bf13d89489`](https://github.com/NixOS/nixpkgs/commit/60acf0564e14884013a6888be0d4f6bf13d89489)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/23107723032

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500026-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/lbfvbwkk0i51fl192avl18ahw1f0ikrx-topgrade-17.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500026-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/b81qax6ml88q2a39hwk74pxl44phy4hs-topgrade-17.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500026-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/hzbjgic5fqd22vgy0d80ms2wygvw9m4s-topgrade-17.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500026-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/8z39zx9kaymfgpfggcwba4qvqq2ry0pg-topgrade-17.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade
