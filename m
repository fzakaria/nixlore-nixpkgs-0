From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intelephense: 1.18.2 -> 1.18.5
Date: Tue, 03 Nov 2026 08:33:40 +0000
Message-ID: <581760.c6599004916@nixpkgs.nixlore.dev>
In-Reply-To: <581760@nixpkgs.nixlore.dev>
References: <581760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581760#issuecomment-6599004916
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581760`
Commit: [`5602cdeacb08bdbe0621462be43ffa0f988eacb7`](https://github.com/NixOS/nixpkgs/commit/5602cdeacb08bdbe0621462be43ffa0f988eacb7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5602cdeacb08bdbe0621462be43ffa0f988eacb7..pull/581760/head))
Merge: [`fc635ccf485f72a44f7c6d4834a7dea901b9a55d`](https://github.com/NixOS/nixpkgs/commit/fc635ccf485f72a44f7c6d4834a7dea901b9a55d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41602042428/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zhkxxd659hnaiwiqfgk35690nisrxshf-intelephense-1.18.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p72i9cc2g3555ngf1dph5l3in58bx3wv-intelephense-1.18.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r9ikb1dyriz2jlyxaw70larybimj00b3-intelephense-1.18.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- intelephense

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- intelephense

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- intelephense
