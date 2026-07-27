From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-desktop: 0.13.0 -> 0.14.0
Date: Mon, 27 Jul 2026 16:57:33 +0000
Message-ID: <546350.c5094260719@nixpkgs.nixlore.dev>
In-Reply-To: <546350@nixpkgs.nixlore.dev>
References: <546350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546350#issuecomment-5094260719
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`58cdf53`](https://github.com/Defelo/nixpkgs-review-gha/commit/58cdf530b1149b3d878390009438cfb391f89d00))

Command: `nixpkgs-review pr 546350`
Commit: [`f17fc50979d2c567edfbab97bfe5ef150e2645a9`](https://github.com/NixOS/nixpkgs/commit/f17fc50979d2c567edfbab97bfe5ef150e2645a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f17fc50979d2c567edfbab97bfe5ef150e2645a9..pull/546350/head))
Merge: [`6afe068c1cf724bc16177414b852e799f53e2398`](https://github.com/NixOS/nixpkgs/commit/6afe068c1cf724bc16177414b852e799f53e2398)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/30284727545/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bddh40j0d5cb8nfkw2gd6ixl9nab6wvk-radicle-desktop-0.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7ln74cwbjdzwiafb36gdd99i5j1kqirw-radicle-desktop-0.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/861ik9y0fj6nz69dngfr2x3w14cksm21-radicle-desktop-0.14.0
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
