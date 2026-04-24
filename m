From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.3.0 -> 17.4.0
Date: Fri, 24 Apr 2026 14:56:15 +0000
Message-ID: <513100.c4314109057@nixpkgs.nixlore.dev>
In-Reply-To: <513100@nixpkgs.nixlore.dev>
References: <513100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513100#issuecomment-4314109057
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513100`
Commit: [`d2f8ddcb569044eeeabaf144981d07f09087f7c1`](https://github.com/NixOS/nixpkgs/commit/d2f8ddcb569044eeeabaf144981d07f09087f7c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2f8ddcb569044eeeabaf144981d07f09087f7c1..pull/513100/head))
Merge: [`ec188d48cf9f6ff931badf69b5b1600c1e0e83c4`](https://github.com/NixOS/nixpkgs/commit/ec188d48cf9f6ff931badf69b5b1600c1e0e83c4)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/24895398207

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513100-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/fi701lmlady31mld7axhl2x5f2i9c0n8-topgrade-17.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513100-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/5pi5v9blmx2i4bsi0lg75ag3l75lp07f-topgrade-17.4.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513100-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/wdr1zpdxdggjkv8y8a22d5ixn33mk52g-topgrade-17.4.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513100-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/2xhw4fwm7jlixprn24rk10naadn7j5ry-topgrade-17.4.0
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
