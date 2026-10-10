From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c99sh: 1.1.1 -> 1.2.0
Date: Sat, 10 Oct 2026 14:38:13 +0000
Message-ID: <571825.c6098624610@nixpkgs.nixlore.dev>
In-Reply-To: <571825@nixpkgs.nixlore.dev>
References: <571825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571825#issuecomment-6098624610
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6329a68`](https://github.com/Defelo/nixpkgs-review-gha/commit/6329a68ddf674cb91eb7025970c78a36d6b10399))

Command: `nixpkgs-review pr 571825`
Commit: [`207075286d442b832909520d6f803b908c730ea3`](https://github.com/NixOS/nixpkgs/commit/207075286d442b832909520d6f803b908c730ea3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/207075286d442b832909520d6f803b908c730ea3..pull/571825/head))
Merge: [`d1cee33689626acf79693210add219121f00ae40`](https://github.com/NixOS/nixpkgs/commit/d1cee33689626acf79693210add219121f00ae40)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/38059926351/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7j489ppkj2xrnmwpyj9ck1w8hh1hqcvx-c99sh-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fcbiz1lph6gs2gcfg74mmh2imcq30k6j-c99sh-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g5spsapwfh5hm4idf1h2h6q1ilsikhki-c99sh-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- c99sh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- c99sh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- c99sh
