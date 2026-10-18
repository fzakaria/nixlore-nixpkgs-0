From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyafaray: unstable-2022-09-17 -> 3.5.1-unstable-2024-01-28
Date: Sun, 18 Oct 2026 15:09:24 +0000
Message-ID: <575631.c6251490847@nixpkgs.nixlore.dev>
In-Reply-To: <575631@nixpkgs.nixlore.dev>
References: <575631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575631#issuecomment-6251490847
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575631`
Commit: [`776b91f5f0929b5f286dfe466c836f85e2b2e0b3`](https://github.com/NixOS/nixpkgs/commit/776b91f5f0929b5f286dfe466c836f85e2b2e0b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/776b91f5f0929b5f286dfe466c836f85e2b2e0b3..pull/575631/head))
Merge: [`c5371b683b90102597a64a70dc6c60ef1abcde54`](https://github.com/NixOS/nixpkgs/commit/c5371b683b90102597a64a70dc6c60ef1abcde54)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/39138646277/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/b5yf3qg2hia36agk6gdvnijrz9z75x1h-libyafaray-3.5.1-unstable-2024-01-28
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/3xg0l0rnm7v3xvlbawca3f0kbxjz043h-libyafaray-3.5.1-unstable-2024-01-28
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/l8iq5yprdd19rz9fi65kflid78pzgvqb-libyafaray-3.5.1-unstable-2024-01-28
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- libyafaray

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- libyafaray

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- libyafaray
