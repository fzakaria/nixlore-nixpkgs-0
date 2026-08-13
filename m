From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direvent: Fix on Darwin
Date: Thu, 13 Aug 2026 19:47:47 +0000
Message-ID: <523471.c5285618362@nixpkgs.nixlore.dev>
In-Reply-To: <523471@nixpkgs.nixlore.dev>
References: <523471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523471#issuecomment-5285618362
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 523471`
Commit: [`2993c6d9a381ae81363f2d9ec883870d6a600fa0`](https://github.com/NixOS/nixpkgs/commit/2993c6d9a381ae81363f2d9ec883870d6a600fa0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2993c6d9a381ae81363f2d9ec883870d6a600fa0..pull/523471/head))
Merge: [`79a1b05ab7e4a21db2cd6a991ce3034d3ce6b66c`](https://github.com/NixOS/nixpkgs/commit/79a1b05ab7e4a21db2cd6a991ce3034d3ce6b66c)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/31737242735/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/kjjsnv4mg0j4widrf3x7zrvds8q3gjsz-direvent-5.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/8gidq9nagxjj5cqnryjmgxr24246mipk-direvent-5.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/zvaa1pyl6wrb9fwwhdnc9b5krshgi87r-direvent-5.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- direvent

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- direvent

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- direvent
