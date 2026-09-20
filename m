From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvc: 1.22.1 -> 1.23.0
Date: Sun, 20 Sep 2026 21:44:42 +0000
Message-ID: <565025.c5752894706@nixpkgs.nixlore.dev>
In-Reply-To: <565025@nixpkgs.nixlore.dev>
References: <565025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565025#issuecomment-5752894706
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 565025`
Commit: [`f9f1063ce3d5df052d44397025b42c5c3c1dbd50`](https://github.com/NixOS/nixpkgs/commit/f9f1063ce3d5df052d44397025b42c5c3c1dbd50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f9f1063ce3d5df052d44397025b42c5c3c1dbd50..pull/565025/head))
Merge: [`95ca964ba562441243292f8867bc29828f87c92d`](https://github.com/NixOS/nixpkgs/commit/95ca964ba562441243292f8867bc29828f87c92d)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/35539362897/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/3qfm6q2hcf2dzzxhcihxv251qz4pl5h0-nvc-1.23.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/czj4lzfdxjn37n3dmdqsp23qgs0k5ypq-nvc-1.23.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/07mr7rxm2z3g74r8lc5jxf6akrryqr32-nvc-1.23.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- nvc

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- nvc

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- nvc
