From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisub: 3.5.0 -> 3.5.1
Date: Sun, 18 Oct 2026 11:16:40 +0000
Message-ID: <575452.c6249241357@nixpkgs.nixlore.dev>
In-Reply-To: <575452@nixpkgs.nixlore.dev>
References: <575452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575452#issuecomment-6249241357
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575452`
Commit: [`2af5dd3c43c617585fe7c422ea14dba927f5c5bc`](https://github.com/NixOS/nixpkgs/commit/2af5dd3c43c617585fe7c422ea14dba927f5c5bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2af5dd3c43c617585fe7c422ea14dba927f5c5bc..pull/575452/head))
Merge: [`efb55741114c369875579050f7fb9d1ee1e1106d`](https://github.com/NixOS/nixpkgs/commit/efb55741114c369875579050f7fb9d1ee1e1106d)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/39121955865/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/gr9r8xy7w7fw6nmxzxqgzpjwpmqxcf9n-aegisub-3.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/v7jva6s6wqrdr1p79nlwhi6q109qq2zl-aegisub-3.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/1157hbzqmzvs7865h1aa1hv2p978yikr-aegisub-3.5.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- aegisub

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- aegisub

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- aegisub
