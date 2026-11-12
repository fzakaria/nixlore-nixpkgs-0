From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtier-benchmark: 2.5.2 -> 2.6.1
Date: Thu, 12 Nov 2026 20:34:24 +0000
Message-ID: <586735.c6835231588@nixpkgs.nixlore.dev>
In-Reply-To: <586735@nixpkgs.nixlore.dev>
References: <586735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586735#issuecomment-6835231588
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586735`
Commit: [`2ee2f567e095d5d839c57f1053fea168d00a58bb`](https://github.com/NixOS/nixpkgs/commit/2ee2f567e095d5d839c57f1053fea168d00a58bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ee2f567e095d5d839c57f1053fea168d00a58bb..pull/586735/head))
Merge: [`b46b48e87bebe189d32566b5ac97d3d65323af9a`](https://github.com/NixOS/nixpkgs/commit/b46b48e87bebe189d32566b5ac97d3d65323af9a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43290146870/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jfkxdrkf528f2liy65zlc7za8f33691f-memtier-benchmark-2.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fmnjm2aa3nzqmx2hg914850wxf6vrbbk-memtier-benchmark-2.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/308f19m5gc8i02kk3c4ij20z7jcmkhjb-memtier-benchmark-2.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- memtier-benchmark

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- memtier-benchmark

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- memtier-benchmark
