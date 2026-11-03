From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kew: 4.4.1 -> 4.4.2
Date: Tue, 03 Nov 2026 10:10:09 +0000
Message-ID: <581379.c6600817444@nixpkgs.nixlore.dev>
In-Reply-To: <581379@nixpkgs.nixlore.dev>
References: <581379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581379#issuecomment-6600817444
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581379`
Commit: [`c7eaf7efd0222655a0719e4ca01daa3622a1af2c`](https://github.com/NixOS/nixpkgs/commit/c7eaf7efd0222655a0719e4ca01daa3622a1af2c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7eaf7efd0222655a0719e4ca01daa3622a1af2c..pull/581379/head))
Merge: [`64ab70e3393308fd6325b6d45feeb9552c4c70d2`](https://github.com/NixOS/nixpkgs/commit/64ab70e3393308fd6325b6d45feeb9552c4c70d2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41614640025/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n7grsjdfzxlrdfg5rg4gjpr3xr5hzfwj-kew-4.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k9ydl6ivjjbxyj8dgwj49m3v7kj4im25-kew-4.4.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yb3c64bjgg8q7i402qfjr9zj4lfs6vsk-kew-4.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kew

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kew

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kew
