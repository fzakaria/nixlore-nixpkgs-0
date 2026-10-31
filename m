From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-explorer: 0-unstable-2026-10-23 -> 0-unstable-2026-10-29
Date: Sat, 31 Oct 2026 16:38:28 +0000
Message-ID: <581467.c6546185039@nixpkgs.nixlore.dev>
In-Reply-To: <581467@nixpkgs.nixlore.dev>
References: <581467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581467#issuecomment-6546185039
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6212f83`](https://github.com/Defelo/nixpkgs-review-gha/commit/6212f835e1fb85f049f2002315356c5bc33fc756))

Command: `nixpkgs-review pr 581467 --tests`
Commit: [`5bce6feec4087fa2b3fce82ca055a926b7798826`](https://github.com/NixOS/nixpkgs/commit/5bce6feec4087fa2b3fce82ca055a926b7798826) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5bce6feec4087fa2b3fce82ca055a926b7798826..pull/581467/head))
Merge: [`62a95d159ed3df41adcb6222b854c2d0e4c7e706`](https://github.com/NixOS/nixpkgs/commit/62a95d159ed3df41adcb6222b854c2d0e4c7e706)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/41220085796/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5rzwp7881jxv6wsxqd2bagi2616gz1xm-radicle-explorer-0-unstable-2026-10-29
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qk6p9l82l6ydf0z08xsah9mml0l0aizp-radicle-explorer-0-unstable-2026-10-29
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/an9kwh9azgrf80146zc7xvlh8jh87q75-radicle-explorer-0-unstable-2026-10-29
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- radicle-explorer

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-explorer

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-explorer
