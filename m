From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fast-float: 8.2.8 -> 8.2.10
Date: Sat, 20 Jun 2026 18:21:10 +0000
Message-ID: <533655.c4759522414@nixpkgs.nixlore.dev>
In-Reply-To: <533655@nixpkgs.nixlore.dev>
References: <533655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533655#issuecomment-4759522414
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533655 -p fast-float`
Commit: [`2ebd5ffa129c5131091efde610fbb72f19300ee8`](https://github.com/NixOS/nixpkgs/commit/2ebd5ffa129c5131091efde610fbb72f19300ee8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ebd5ffa129c5131091efde610fbb72f19300ee8..pull/533655/head))
Merge: [`7e49d2567d67f0d3890c2f791455cc518aa746fc`](https://github.com/NixOS/nixpkgs/commit/7e49d2567d67f0d3890c2f791455cc518aa746fc)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/27879784798/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/pgri6cpapj96q2675dgjc26h8ayy20wx-fast-float-8.2.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/7ifrky1n29wc20mcfmh1ji4k65lk6gx1-fast-float-8.2.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/10wkrjfsjxldc5ghyrk0ijzhzhzlz0z8-fast-float-8.2.10
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- fast-float

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- fast-float

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- fast-float
