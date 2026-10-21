From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monetdb: 11.55.7 -> 11.55.9
Date: Wed, 21 Oct 2026 03:15:44 +0000
Message-ID: <571164.c6307135734@nixpkgs.nixlore.dev>
In-Reply-To: <571164@nixpkgs.nixlore.dev>
References: <571164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571164#issuecomment-6307135734
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571164`
Commit: [`9d80a4b70cdc0473ba94d583292e5d41817f016b`](https://github.com/NixOS/nixpkgs/commit/9d80a4b70cdc0473ba94d583292e5d41817f016b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d80a4b70cdc0473ba94d583292e5d41817f016b..pull/571164/head))
Merge: [`464465927440472a73a851a81f16e91f0ad4aadf`](https://github.com/NixOS/nixpkgs/commit/464465927440472a73a851a81f16e91f0ad4aadf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39536850413/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6wrjmzrrzwiss47d4xsh8pag7v0kxbl8-monetdb-11.55.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9yrz2qvclgamc11nkyd8pidp9lhgvx1f-monetdb-11.55.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/69fhs6cp945w3adjlpi9a2z461i2sd58-monetdb-11.55.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- monetdb

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- monetdb

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- monetdb
