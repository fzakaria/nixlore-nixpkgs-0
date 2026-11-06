From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspectrum: 1.6.3 -> 1.8.0
Date: Fri, 06 Nov 2026 03:54:44 +0000
Message-ID: <582792.c6676428375@nixpkgs.nixlore.dev>
In-Reply-To: <582792@nixpkgs.nixlore.dev>
References: <582792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582792#issuecomment-6676428375
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582792`
Commit: [`6a3d944c61338b84d74e3ed45d2b4447cadd9ac9`](https://github.com/NixOS/nixpkgs/commit/6a3d944c61338b84d74e3ed45d2b4447cadd9ac9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a3d944c61338b84d74e3ed45d2b4447cadd9ac9..pull/582792/head))
Merge: [`af469c3b15c1a698160bc9af0333dd5d5926800d`](https://github.com/NixOS/nixpkgs/commit/af469c3b15c1a698160bc9af0333dd5d5926800d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42158736429/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/738wzl756jjmqsq6zqqsbli61qjzn9nr-libspectrum-1.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mwi7a8fc09vml6pg2is4sgl53vcbhlbv-libspectrum-1.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7nwyz1awbbk3ahv19sqpmva6i2zr0m1q-libspectrum-1.8.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- fuse-emulator

  :white_check_mark: 1 package built:

- libspectrum

---
### `aarch64-linux`

  :x: 1 package failed to build:

- fuse-emulator

  :white_check_mark: 1 package built:

- libspectrum

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libspectrum
