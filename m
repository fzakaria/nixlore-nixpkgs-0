From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] holo-cli: 0.5.0-unstable-2025-09-22 -> 0.5.0-unstable-2026-03-15
Date: Wed, 17 Jun 2026 11:49:30 +0000
Message-ID: <504411.c4729593987@nixpkgs.nixlore.dev>
In-Reply-To: <504411@nixpkgs.nixlore.dev>
References: <504411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504411#issuecomment-4729593987
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`844ab1c`](https://github.com/Defelo/nixpkgs-review-gha/commit/844ab1c54c7b3c8d96fcf2c4c82185e2f2634d98))

Command: `nixpkgs-review pr 504411`
Commit: [`01f56714cdc9fb35d42488169adc0ebaaff9824f`](https://github.com/NixOS/nixpkgs/commit/01f56714cdc9fb35d42488169adc0ebaaff9824f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01f56714cdc9fb35d42488169adc0ebaaff9824f..pull/504411/head))
Merge: [`c8387575699b2790e16a77da71b9cc7d6a1dafee`](https://github.com/NixOS/nixpkgs/commit/c8387575699b2790e16a77da71b9cc7d6a1dafee)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/27686453265/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/xwv9y7cykl8qkbzz6l2qv2q3jb5wd93a-holo-cli-0.5.0-unstable-2026-03-15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/3g7ap1i6yz0rrqp0424q2r6y41gwjzha-holo-cli-0.5.0-unstable-2026-03-15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/7k4hy8iwz7bcrirrhap9fjxzbr8jqb13-holo-cli-0.5.0-unstable-2026-03-15
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- holo-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- holo-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- holo-cli
