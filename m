From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortran-fpm: 0.13.0 -> 0.14.0
Date: Sun, 29 Nov 2026 00:40:10 +0000
Message-ID: <594690.c7248270786@nixpkgs.nixlore.dev>
In-Reply-To: <594690@nixpkgs.nixlore.dev>
References: <594690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594690#issuecomment-7248270786
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594690`
Commit: [`afb860af6a3e4cab7a755d87f94d103570d2f64b`](https://github.com/NixOS/nixpkgs/commit/afb860af6a3e4cab7a755d87f94d103570d2f64b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afb860af6a3e4cab7a755d87f94d103570d2f64b..pull/594690/head))
Merge: [`5561e62263e35fb4e9aef3e676d5b21ac222bf9b`](https://github.com/NixOS/nixpkgs/commit/5561e62263e35fb4e9aef3e676d5b21ac222bf9b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46205673434/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n3fddggdfvyf4g1gk059l61dzj0lgsjf-fortran-fpm-0.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rcy9advhd868dziqlyakzk4xdlscjjck-fortran-fpm-0.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dkwkl7xqmr1kmzqjfpm7c5svjrlw4arc-fortran-fpm-0.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fortran-fpm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fortran-fpm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fortran-fpm
