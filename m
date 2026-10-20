From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.opera: 0-unstable-2026-08-21 -> 0-unstable-2026-10-12
Date: Tue, 20 Oct 2026 17:38:33 +0000
Message-ID: <572482.c6297191203@nixpkgs.nixlore.dev>
In-Reply-To: <572482@nixpkgs.nixlore.dev>
References: <572482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572482#issuecomment-6297191203
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572482`
Commit: [`60c70ecddca185651f13b717b7a15da0a94a39b1`](https://github.com/NixOS/nixpkgs/commit/60c70ecddca185651f13b717b7a15da0a94a39b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60c70ecddca185651f13b717b7a15da0a94a39b1..pull/572482/head))
Merge: [`1a88d1a26f6fb2e0a65fcadb37a93865f1cf9be8`](https://github.com/NixOS/nixpkgs/commit/1a88d1a26f6fb2e0a65fcadb37a93865f1cf9be8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39459349367/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/piwnxjv97jvrdv3jyxyc9zgsxjnpfpsc-libretro-opera-0-unstable-2026-10-09 \
  /nix/store/z47vcnf2vyg51jgllyxrr536gsrjwm1p-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cc3710igvq2z5iygg2l7xkbp5acirlnl-libretro-opera-0-unstable-2026-10-09 \
  /nix/store/ya5bnc1xg29k7ngjhzzfhw3giz5x6waw-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libretro.opera
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libretro.opera
- retroarch-full

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
