From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrok: 1.4.6 -> 1.5.0
Date: Thu, 14 May 2026 20:12:12 +0000
Message-ID: <520189.c4454347882@nixpkgs.nixlore.dev>
In-Reply-To: <520189@nixpkgs.nixlore.dev>
References: <520189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520189#issuecomment-4454347882
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520189`
Commit: [`391fe6dba7901626994e40eddafcad9004d64b94`](https://github.com/NixOS/nixpkgs/commit/391fe6dba7901626994e40eddafcad9004d64b94) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/391fe6dba7901626994e40eddafcad9004d64b94..pull/520189/head))
Merge: [`3314c94f38bbf86c2e249c31f101a42b217b1d28`](https://github.com/NixOS/nixpkgs/commit/3314c94f38bbf86c2e249c31f101a42b217b1d28)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25882509870

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520189-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qjj4lhv2k19vn56g0w6brhpdih8rsbjp-pgrok-1.5.0 \
  /nix/store/ljpxjhgmxf5axjl0v7bqfv12rlclzqgd-pgrok-1.5.0-server
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520189-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/slydbkxdcm3ihsc7lan9v5884sjlv6d2-pgrok-1.5.0 \
  /nix/store/xfh7y2dxmsm8v7l5nlxfcaw02lwy1x6i-pgrok-1.5.0-server
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520189-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6an9dhg3wnadvzrszgnksfap4bh80gj8-pgrok-1.5.0 \
  /nix/store/3ccbds8lhkjim7dps3bm3j5ynm3z4phm-pgrok-1.5.0-server
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520189-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zx7wl4nkrnzgm7r0hns4n8g4zm12dijj-pgrok-1.5.0 \
  /nix/store/fcp1rmcicsi9mri99vjpasf10331lwak-pgrok-1.5.0-server
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- pgrok
- pgrok.server

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- pgrok
- pgrok.server

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- pgrok
- pgrok.server

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- pgrok
- pgrok.server
