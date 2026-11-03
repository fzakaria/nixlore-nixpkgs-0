From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ziglint: 0.7.1 -> 0.8.0
Date: Tue, 03 Nov 2026 03:57:36 +0000
Message-ID: <582526.c6595065290@nixpkgs.nixlore.dev>
In-Reply-To: <582526@nixpkgs.nixlore.dev>
References: <582526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582526#issuecomment-6595065290
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582526`
Commit: [`691406a2f6394f573fa07c775d89c2e26b7b7153`](https://github.com/NixOS/nixpkgs/commit/691406a2f6394f573fa07c775d89c2e26b7b7153) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/691406a2f6394f573fa07c775d89c2e26b7b7153..pull/582526/head))
Merge: [`fea1700d55f05606e4d6ca206ca5f73f9b5de744`](https://github.com/NixOS/nixpkgs/commit/fea1700d55f05606e4d6ca206ca5f73f9b5de744)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41574748247/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/891if3xik1brbflf3165hg454l8c7dl9-ziglint-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1s41l5qnhz1bc6v8fs68476x360wjkrw-ziglint-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3x7lfwnbsacnpwhb9z9iqscgbph8bvga-ziglint-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ziglint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ziglint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ziglint
