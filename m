From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: 0.2.1 -> 0.3.0
Date: Tue, 03 Nov 2026 06:34:12 +0000
Message-ID: <582219.c6597122958@nixpkgs.nixlore.dev>
In-Reply-To: <582219@nixpkgs.nixlore.dev>
References: <582219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582219#issuecomment-6597122958
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582219`
Commit: [`6624a1531df028535c4938b9e9f43422b1881921`](https://github.com/NixOS/nixpkgs/commit/6624a1531df028535c4938b9e9f43422b1881921) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6624a1531df028535c4938b9e9f43422b1881921..pull/582219/head))
Merge: [`3bdc8ac226a1550e9b05fb0b3f09aef5936fe65f`](https://github.com/NixOS/nixpkgs/commit/3bdc8ac226a1550e9b05fb0b3f09aef5936fe65f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41588555157/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/49b4fi729hpivk9ds196n1k089snar6h-gh-stack-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b2s2na6pqyf9sx9942vc3vzpbfyq8vyc-gh-stack-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nrcyb7smb5nbjjnpb4rhhk4svznpk2aj-gh-stack-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gh-stack

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gh-stack

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gh-stack
