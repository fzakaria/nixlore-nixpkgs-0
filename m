From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: migrate to typescript 7
Date: Tue, 08 Sep 2026 16:05:35 +0000
Message-ID: <560625.c5588161055@nixpkgs.nixlore.dev>
In-Reply-To: <560625@nixpkgs.nixlore.dev>
References: <560625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560625#issuecomment-5588161055
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 560625`
Commit: [`a52e804135f15d17cbf912c4287063bbcb7ee7fd`](https://github.com/NixOS/nixpkgs/commit/a52e804135f15d17cbf912c4287063bbcb7ee7fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a52e804135f15d17cbf912c4287063bbcb7ee7fd..pull/560625/head))
Merge: [`7eb0a551d0e8f10deb17f05b1f473e12d0fef350`](https://github.com/NixOS/nixpkgs/commit/7eb0a551d0e8f10deb17f05b1f473e12d0fef350)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/34248113702/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/4r51ax6bg7kybf4fklnawblvair5z9gx-weylus-0.11.4-unstable-2025-10-08
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/lnkg19zc56k5klmnij8rldc6b8imqmg8-weylus-0.11.4-unstable-2025-10-08
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/p7k98129kjjprp2jmvv4g8v2bd4lybbd-weylus-0.11.4-unstable-2025-10-08
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- weylus

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- weylus

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- weylus
