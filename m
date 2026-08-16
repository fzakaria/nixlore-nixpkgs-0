From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oras: 1.3.0 -> 1.3.3
Date: Sun, 16 Aug 2026 08:00:36 +0000
Message-ID: <501585.c5306434543@nixpkgs.nixlore.dev>
In-Reply-To: <501585@nixpkgs.nixlore.dev>
References: <501585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501585#issuecomment-5306434543
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 501585`
Commit: [`d9e87c972f159bf2975ca91da7dc177edb10c054`](https://github.com/NixOS/nixpkgs/commit/d9e87c972f159bf2975ca91da7dc177edb10c054) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9e87c972f159bf2975ca91da7dc177edb10c054..pull/501585/head))
Merge: [`9d40c06950fe1095ace4bf0925b9f69392888ae3`](https://github.com/NixOS/nixpkgs/commit/9d40c06950fe1095ace4bf0925b9f69392888ae3)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/31934944404/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/y0vc5jaljizpa3cvq7fs4ic6b4wm5bfy-copacetic-0.14.2 \
  /nix/store/dss0kgzsz9azn6i847kpivy4524slx1m-oras-1.3.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/2y6xbdiiv4rm8pyy31yf52l1imnvc9jl-oras-1.3.3 \
  /nix/store/whvl3j34pxsfz25c06c5pzg27g838xmm-copacetic-0.14.2
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- copacetic
- oras

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- copacetic
- oras

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- copacetic
- oras
