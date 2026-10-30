From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] janusgraph: 1.1.0 -> 1.2.0
Date: Fri, 30 Oct 2026 06:40:02 +0000
Message-ID: <580352.c6516662011@nixpkgs.nixlore.dev>
In-Reply-To: <580352@nixpkgs.nixlore.dev>
References: <580352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580352#issuecomment-6516662011
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580352`
Commit: [`3978b5e1bc4892dfde8027c708f88c43f59f98d7`](https://github.com/NixOS/nixpkgs/commit/3978b5e1bc4892dfde8027c708f88c43f59f98d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3978b5e1bc4892dfde8027c708f88c43f59f98d7..pull/580352/head))
Merge: [`a81c2cc7f9d141f823ca978498f1d62a0fde44b7`](https://github.com/NixOS/nixpkgs/commit/a81c2cc7f9d141f823ca978498f1d62a0fde44b7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41015012276/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0dh49f1ynnh1da5ghvzv5b0kj7bkjbdm-janusgraph-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ldg70zgpdxn0f719wygcnipzmmg2i19z-janusgraph-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bnynaxc3q9yy9766cpwi671yajn54wnc-janusgraph-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- janusgraph

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- janusgraph

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- janusgraph
