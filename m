From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.27 -> 0.0.28
Date: Fri, 03 Apr 2026 10:37:20 +0000
Message-ID: <506247.c4182939232@nixpkgs.nixlore.dev>
In-Reply-To: <506247@nixpkgs.nixlore.dev>
References: <506247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506247#issuecomment-4182939232
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506247`
Commit: [`0a13d3362fa7c1ada73d4e8c354969864424ca28`](https://github.com/NixOS/nixpkgs/commit/0a13d3362fa7c1ada73d4e8c354969864424ca28) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a13d3362fa7c1ada73d4e8c354969864424ca28..pull/506247/head))
Merge: [`9f6b9c90e47b158f463896c70f12c1e9efb48dec`](https://github.com/NixOS/nixpkgs/commit/9f6b9c90e47b158f463896c70f12c1e9efb48dec)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/23942023305

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506247-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/bsddir68awm44qp9kbhlrvkhjvgjgich-python3.13-ty-0.0.28 \
  /nix/store/dm37zcl5z7wx1xcn9lf309vmafdx3rf0-python3.13-ty-0.0.28-dist \
  /nix/store/1gyx8v4yjpxqxa07wwljv0zl5ynfyc42-python3.14-ty-0.0.28 \
  /nix/store/fyp757w33c86k43q7f99nnli5dv613fx-python3.14-ty-0.0.28-dist \
  /nix/store/xqg6xpcgb62hr8sqid4kvns85z4dhvyg-ty-0.0.28
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506247-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/9fp9l28gdq848a8r2i4ah1rf0b55wbmk-python3.13-ty-0.0.28 \
  /nix/store/5j25gvjsqvmd6dsap9617kdnlczfkch1-python3.13-ty-0.0.28-dist \
  /nix/store/wid2mxrlbjp3lgy8mhklikq5q58swna5-python3.14-ty-0.0.28 \
  /nix/store/p2xfk2mir7fijxffn4vwciiag8qlmnxq-python3.14-ty-0.0.28-dist \
  /nix/store/h58xx949nvvpx1x6ca8mqk865a07g096-ty-0.0.28
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506247-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/908skb63yx55q1m1zyh0px2l9v0dq6ba-python3.13-ty-0.0.28 \
  /nix/store/yql20ijasvcxqhyyrv0as84hfcyk0ymq-python3.13-ty-0.0.28-dist \
  /nix/store/hzb2nxqxym5yf7gg39aadq7ykcxhvqg6-python3.14-ty-0.0.28 \
  /nix/store/yxac72wwkg06cc2jxgvqxcjlarpb6rpj-python3.14-ty-0.0.28-dist \
  /nix/store/zvqazr4lwnlj4zgc4hhxvws94naasn7n-ty-0.0.28
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506247-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/sgnpwb7w70q93i8m0wizmsz1vc600s22-python3.13-ty-0.0.28 \
  /nix/store/kqmzq5920ivsckvp6xags49qjndba17a-python3.13-ty-0.0.28-dist \
  /nix/store/ygp8bs6la7hmv6y8v70wzbrsrg0q8l7c-python3.14-ty-0.0.28 \
  /nix/store/27nw6j2lxxk5h82lvswjj0qlxjr2mk29-python3.14-ty-0.0.28-dist \
  /nix/store/87lsdkgs712shskb43ih5p5km7z8vjp4-ty-0.0.28
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.ty
- python313Packages.ty.dist
- python314Packages.ty
- python314Packages.ty.dist
- ty

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.ty
- python313Packages.ty.dist
- python314Packages.ty
- python314Packages.ty.dist
- ty

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- python313Packages.ty
- python313Packages.ty.dist
- python314Packages.ty
- python314Packages.ty.dist
- ty

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- python313Packages.ty
- python313Packages.ty.dist
- python314Packages.ty
- python314Packages.ty.dist
- ty
