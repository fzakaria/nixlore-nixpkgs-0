From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.6.3 -> 4.6.4
Date: Tue, 07 Jul 2026 09:18:21 +0000
Message-ID: <539206.c4902189330@nixpkgs.nixlore.dev>
In-Reply-To: <539206@nixpkgs.nixlore.dev>
References: <539206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539206#issuecomment-4902189330
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`434cc06`](https://github.com/Defelo/nixpkgs-review-gha/commit/434cc06e968970fc5328cf1fe80bc2803cb6f8a2))

Command: `nixpkgs-review pr 539206 -a zipline.tests`
Commit: [`6f9ab1e456ed1972e8a46f23cca1f77c27cdeb55`](https://github.com/NixOS/nixpkgs/commit/6f9ab1e456ed1972e8a46f23cca1f77c27cdeb55) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f9ab1e456ed1972e8a46f23cca1f77c27cdeb55..pull/539206/head))
Merge: [`1f8fe2de245c941afa8cc19a5532d5d74829fa23`](https://github.com/NixOS/nixpkgs/commit/1f8fe2de245c941afa8cc19a5532d5d74829fa23)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28854609526/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ry5730kkdfygkz6xz0z2h3q62872b188-zipline-4.6.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qalm2zw1hjpa8kw3h34qcgb10kwywyla-zipline-4.6.4
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- zipline.tests.zipline
:white_check_mark: 1 package built:

- zipline

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- zipline
:grey_question: 1 package not supported on this runner:

- zipline.tests.zipline

---
### `aarch64-darwin` (sandbox = relaxed)
:grey_question: 1 package not supported on this runner:

- zipline.tests.zipline
