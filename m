From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dasel: document v2 to v3 breaking changes
Date: Sun, 01 Mar 2026 18:33:44 +0000
Message-ID: <481541.c3980721704@nixpkgs.nixlore.dev>
In-Reply-To: <481541@nixpkgs.nixlore.dev>
References: <481541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481541#issuecomment-3980721704
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481541`
Commit: [`50689d9c34d235cac23a54fec75a40a9480f74d6`](https://github.com/NixOS/nixpkgs/commit/50689d9c34d235cac23a54fec75a40a9480f74d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50689d9c34d235cac23a54fec75a40a9480f74d6..pull/481541/head))
Merge: [`f134c375cd4a866a481c9c2fe0fdf6ada642f66a`](https://github.com/NixOS/nixpkgs/commit/f134c375cd4a866a481c9c2fe0fdf6ada642f66a)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22545836336

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481541-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/a42p23641671g5yz94hns067493i5k75-dasel-3.2.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481541-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/f43hlp4y7vnya5wyd2mxmr3f4mw4fh3r-dasel-3.2.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481541-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1zq5p5j63j459qcz2c0m4vv8fhv5sb2z-dasel-3.2.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481541-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/a0h2j8bi2x7rajywbj4112qrcf7pd3xp-dasel-3.2.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- convertx

  :white_check_mark: 1 package built:

- dasel

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- convertx

  :white_check_mark: 1 package built:

- dasel

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dasel

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dasel
