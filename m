From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] radicle-desktop: 0.18.0 -> 0.19.0; radicle-{desktop,httpd}: fetch from seed.radicle.dev
Date: Mon, 23 Nov 2026 22:15:38 +0000
Message-ID: <592268.c7115529375@nixpkgs.nixlore.dev>
In-Reply-To: <592268@nixpkgs.nixlore.dev>
References: <592268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592268#issuecomment-7115529375
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 592268 --tests`
Commit: [`14e711273d3197c0ac68abe22d76e3420e8b5239`](https://github.com/NixOS/nixpkgs/commit/14e711273d3197c0ac68abe22d76e3420e8b5239) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14e711273d3197c0ac68abe22d76e3420e8b5239..pull/592268/head))
Merge: [`a1d4274b6957e7da5fe17603714a897f8575f1ea`](https://github.com/NixOS/nixpkgs/commit/a1d4274b6957e7da5fe17603714a897f8575f1ea)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/45269077450/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q7irwk6hcs5igka9gjv2adybsvkqmbab-radicle-desktop-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/10fdb2hrc0pqs15wb8c2w7r7kjr1qdf4-radicle-desktop-0.19.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xq6xq1vjcn44isivhvgclb3i0f768dc3-radicle-desktop-0.19.0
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
