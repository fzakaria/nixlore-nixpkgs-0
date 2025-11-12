From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguardhome: 0.107.65 -> 0.107.69
Date: Wed, 12 Nov 2025 22:03:50 +0000
Message-ID: <461052.c3524103019@nixpkgs.nixlore.dev>
In-Reply-To: <461052@nixpkgs.nixlore.dev>
References: <461052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461052#issuecomment-3524103019
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461052`
Commit: [`a6281f29b1ced684e02160ec5f9658586f844eb6`](https://github.com/NixOS/nixpkgs/commit/a6281f29b1ced684e02160ec5f9658586f844eb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6281f29b1ced684e02160ec5f9658586f844eb6..pull/461052/head))
Merge: [`f5eb141323ca52fe692e77c939d925c055ba3d1d`](https://github.com/NixOS/nixpkgs/commit/f5eb141323ca52fe692e77c939d925c055ba3d1d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19312742258

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461052-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xjj0zri42b781a6a8mrmxplmbn34gqg3-adguardhome-0.107.69
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461052-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nni7g19gq9v3gn6vlw0j6q64yzjjjq9b-adguardhome-0.107.69
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- adguardhome

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- adguardhome

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- adguardhome

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- adguardhome
