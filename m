From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnglab: add shell completions and manpages
Date: Mon, 16 Nov 2026 15:57:16 +0000
Message-ID: <589067.c6921533233@nixpkgs.nixlore.dev>
In-Reply-To: <589067@nixpkgs.nixlore.dev>
References: <589067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589067#issuecomment-6921533233
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 589067`
Commit: [`91abf0aba35f1411100f4e036ed6c9165b8f4462`](https://github.com/NixOS/nixpkgs/commit/91abf0aba35f1411100f4e036ed6c9165b8f4462) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91abf0aba35f1411100f4e036ed6c9165b8f4462..pull/589067/head))
Merge: [`9f508f69ad3d3b71acb7736272f161499d25400d`](https://github.com/NixOS/nixpkgs/commit/9f508f69ad3d3b71acb7736272f161499d25400d)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/43899122552/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/b4bjm7l68x5lwpzw0xz7rpzpdi39xw75-dnglab-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/l5nsv910vymv1fx2rkmhm73il0h5hlyf-dnglab-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/s7yncqb0c6lgq40plqjapi0p8l3kfg9y-dnglab-0.8.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- dnglab

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- dnglab

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dnglab
