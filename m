From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipe: 2.4.9 -> 2.6.0
Date: Sat, 21 Nov 2026 01:05:10 +0000
Message-ID: <590108.c7054775981@nixpkgs.nixlore.dev>
In-Reply-To: <590108@nixpkgs.nixlore.dev>
References: <590108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590108#issuecomment-7054775981
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121010510.NqP8QFgr1ravjQjLaMCvpGcV8rgvUzda5n_1DWfF2aE@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590108`
Commit: [`884aac82befd10df038c1bd2a8f74cbad372b5c9`](https://github.com/NixOS/nixpkgs/commit/884aac82befd10df038c1bd2a8f74cbad372b5c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/884aac82befd10df038c1bd2a8f74cbad372b5c9..pull/590108/head))
Merge: [`c41c535e13d13d7653e01ff9d0e1d6a49da5f97c`](https://github.com/NixOS/nixpkgs/commit/c41c535e13d13d7653e01ff9d0e1d6a49da5f97c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44844041137/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wznf0kbizqy795i8k76mwb2cdz9v3lms-steampipe-2.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dk6fnmm664yxarx0blv1c5fisi7rv6ym-steampipe-2.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steampipe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- steampipe

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- steampipe
