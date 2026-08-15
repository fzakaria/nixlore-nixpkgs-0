From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtags: 2.41-unstable-2025-12-29 -> 2.46
Date: Sat, 15 Aug 2026 22:09:08 +0000
Message-ID: <490235.c5304462690@nixpkgs.nixlore.dev>
In-Reply-To: <490235@nixpkgs.nixlore.dev>
References: <490235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490235#issuecomment-5304462690
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 490235`
Commit: [`84acd3831c099086d8df96ee8556720f797be696`](https://github.com/NixOS/nixpkgs/commit/84acd3831c099086d8df96ee8556720f797be696) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84acd3831c099086d8df96ee8556720f797be696..pull/490235/head))
Merge: [`532bf8f7844fbb6fd4da2472bc8128633373da25`](https://github.com/NixOS/nixpkgs/commit/532bf8f7844fbb6fd4da2472bc8128633373da25)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/31911141604/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/0glr8j9ss7g759ls5s8ira0wdaczvllg-rtags-2.46
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/pvg9rwlyjly6qkjsl0vpxph2d51dpny7-rtags-2.46
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/79a5db69zr6rrjkzv7q6d2hdcrp8cspx-rtags-2.46
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rtags

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rtags

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- rtags
