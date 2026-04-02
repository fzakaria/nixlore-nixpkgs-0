From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.1.0 -> 17.2.0
Date: Thu, 02 Apr 2026 16:22:44 +0000
Message-ID: <506011.c4178997669@nixpkgs.nixlore.dev>
In-Reply-To: <506011@nixpkgs.nixlore.dev>
References: <506011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506011#issuecomment-4178997669
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506011`
Commit: [`af5c65545ae5ad22b2d54faa300a46fd3f623377`](https://github.com/NixOS/nixpkgs/commit/af5c65545ae5ad22b2d54faa300a46fd3f623377) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af5c65545ae5ad22b2d54faa300a46fd3f623377..pull/506011/head))
Merge: [`246db875d3a01489ce1b9ac28815faf71782e2d8`](https://github.com/NixOS/nixpkgs/commit/246db875d3a01489ce1b9ac28815faf71782e2d8)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/23909975739

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506011-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/fg3mcpdsk1fzhkb7fs0masg03k0rcm9i-topgrade-17.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506011-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/pc1b72m8a1gq1z6yl34scq6c77p41frh-topgrade-17.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506011-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/zhlbnjn8ycnwz8gim6p28zm4lcg7f4lj-topgrade-17.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506011-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/983n3lqlszz7266p0wkcf7jcja7109lc-topgrade-17.2.0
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
