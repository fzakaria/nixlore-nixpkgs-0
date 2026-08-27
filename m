From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasmedge: 0.16.3 -> 0.17.1, modernize, add ilkecan to maintainers
Date: Thu, 27 Aug 2026 00:14:36 +0000
Message-ID: <556171.c5432630685@nixpkgs.nixlore.dev>
In-Reply-To: <556171@nixpkgs.nixlore.dev>
References: <556171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556171#issuecomment-5432630685
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 556171`
Commit: [`33ce9a955c5ae46fcfa4afc186557efaa70b2bd5`](https://github.com/NixOS/nixpkgs/commit/33ce9a955c5ae46fcfa4afc186557efaa70b2bd5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33ce9a955c5ae46fcfa4afc186557efaa70b2bd5..pull/556171/head))
Merge: [`1df26c079781fa85e0f24c1057adf2c9a24f7eba`](https://github.com/NixOS/nixpkgs/commit/1df26c079781fa85e0f24c1057adf2c9a24f7eba)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/33025447590/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/x0dm1lz05vy5c0wfq9ny6dfg3ygg2by9-wasmedge-0.17.1 \
  /nix/store/sxk2akm7jg60pw9csavrsycd0hj9xqxg-miracle-wm-0.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/b9cjdqx8p9fas5gpjxdhfrvrayy9y2c3-wasmedge-0.17.1 \
  /nix/store/0qw1k4zqa0sd3bqbbkfxwp7wm76mn6c4-miracle-wm-0.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/0gfgw0nmca7qjilr58yj7zlw0n365pkx-wasmedge-0.17.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- miracle-wm
- wasmedge

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- miracle-wm
- wasmedge

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- wasmedge
