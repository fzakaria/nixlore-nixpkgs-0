From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] aerc: 0.20.1 -> 0.21.0
Date: Thu, 28 Aug 2025 16:43:37 +0000
Message-ID: <437961.c3234218309@nixpkgs.nixlore.dev>
In-Reply-To: <437961@nixpkgs.nixlore.dev>
References: <437961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437961#issuecomment-3234218309
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437961`
Commit: [`953de6877e373dd5870c7fceb547b52a639a7228`](https://github.com/NixOS/nixpkgs/commit/953de6877e373dd5870c7fceb547b52a639a7228) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/953de6877e373dd5870c7fceb547b52a639a7228..pull/437961/head))
Merge: [`349be93aa78d6a7dd39c9e45084fff3ce9edfabf`](https://github.com/NixOS/nixpkgs/commit/349be93aa78d6a7dd39c9e45084fff3ce9edfabf)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17302040171

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-437961-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/maii54kzaghgki7xqr6h26bj94scmhjl-aerc-0.21.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-437961-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qw9af6jvayq15p81af03pz5ikr6la4z6-aerc-0.21.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-437961-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4z532yy8z7mg1ig1si1mmra9irag9yfa-aerc-0.21.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-437961-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sf4qnh14q5s6b8xh7i2cyw9qhdy6746z-aerc-0.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aerc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aerc

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- aerc

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- aerc
