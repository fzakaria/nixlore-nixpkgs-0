From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radicle-desktop: 0.18.0 -> 0.19.0; radicle-{desktop,httpd}: fetch from seed.radicle.dev
Date: Mon, 23 Nov 2026 19:55:33 +0000
Message-ID: <587714.c7112306356@nixpkgs.nixlore.dev>
In-Reply-To: <587714@nixpkgs.nixlore.dev>
References: <587714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587714#issuecomment-7112306356
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 587714 --tests`
Commit: [`be1797381b79b9c1ee874bb3cf7f88fac43e2ddc`](https://github.com/NixOS/nixpkgs/commit/be1797381b79b9c1ee874bb3cf7f88fac43e2ddc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be1797381b79b9c1ee874bb3cf7f88fac43e2ddc..pull/587714/head))
Merge: [`516f53e8ad13eaed40d2c620397339c86a14f7a1`](https://github.com/NixOS/nixpkgs/commit/516f53e8ad13eaed40d2c620397339c86a14f7a1)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/45248113067/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cibh76ss2fhc2lg7yh2mq47b1ivky3sp-radicle-desktop-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3cy3q714l96vl0bd8d9sm98akf2lyj6w-radicle-desktop-0.19.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7898g5l7ynn7l6cxazzp932z1v9qldvy-radicle-desktop-0.19.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- radicle-desktop

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-desktop
