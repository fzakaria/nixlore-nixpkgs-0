From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flycast: fix darwin build
Date: Thu, 13 Aug 2026 11:00:21 +0000
Message-ID: <547070.c5279536484@nixpkgs.nixlore.dev>
In-Reply-To: <547070@nixpkgs.nixlore.dev>
References: <547070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547070#issuecomment-5279536484
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 547070`
Commit: [`eb780ffedb8a8d79e7624d776dee9daf493c06fa`](https://github.com/NixOS/nixpkgs/commit/eb780ffedb8a8d79e7624d776dee9daf493c06fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb780ffedb8a8d79e7624d776dee9daf493c06fa..pull/547070/head))
Merge: [`0f87a6cceae78fa757b99c991358d42557818692`](https://github.com/NixOS/nixpkgs/commit/0f87a6cceae78fa757b99c991358d42557818692)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/31693040004/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/0jm5nsdif5a0fn8l152wxiwbm75xm36r-flycast-2.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/plx2pnlgq9nimrmh5ssj3i7wc1kkf8wq-flycast-2.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/zdfr68q8g00qy37l26zc4m23yrfdyybg-flycast-2.6
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- flycast

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- flycast

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- flycast
