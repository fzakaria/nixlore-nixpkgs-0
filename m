From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goimapnotify: 2.5.7 -> 2.6.0
Date: Fri, 30 Oct 2026 20:49:11 +0000
Message-ID: <554135.c6533167306@nixpkgs.nixlore.dev>
In-Reply-To: <554135@nixpkgs.nixlore.dev>
References: <554135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554135#issuecomment-6533167306
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 554135`
Commit: [`a95a87879eb28ab7a85dd6e3e996ecc214ae2537`](https://github.com/NixOS/nixpkgs/commit/a95a87879eb28ab7a85dd6e3e996ecc214ae2537) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a95a87879eb28ab7a85dd6e3e996ecc214ae2537..pull/554135/head))
Merge: [`881b5b03fcd31e3e8b616a1dd94234c2d4ebbfe3`](https://github.com/NixOS/nixpkgs/commit/881b5b03fcd31e3e8b616a1dd94234c2d4ebbfe3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41125479257/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/byj6qgadm2lmwqaa18avvkgrgsxv1kfz-goimapnotify-2.5.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iyh6gb740jzydy0gdxf0mm6b21gychdz-goimapnotify-2.5.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goimapnotify

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goimapnotify

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- goimapnotify
