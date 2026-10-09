From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-desktop: 0.16.0 -> 0.17.0
Date: Fri, 09 Oct 2026 13:45:07 +0000
Message-ID: <572102.c6082173399@nixpkgs.nixlore.dev>
In-Reply-To: <572102@nixpkgs.nixlore.dev>
References: <572102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572102#issuecomment-6082173399
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`626c294`](https://github.com/Defelo/nixpkgs-review-gha/commit/626c294a26ccaad6071c73676c70e80fd2ce1435))

Command: `nixpkgs-review pr 572102 --tests`
Commit: [`65f2eaaad420c109cdc5d14550e20e5a296f5906`](https://github.com/NixOS/nixpkgs/commit/65f2eaaad420c109cdc5d14550e20e5a296f5906) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/65f2eaaad420c109cdc5d14550e20e5a296f5906..pull/572102/head))
Merge: [`8ff1db3e76a24029dcaf902095181c9dc62c0413`](https://github.com/NixOS/nixpkgs/commit/8ff1db3e76a24029dcaf902095181c9dc62c0413)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/37936170517/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3ma73da8g8v8iw2vn2nkf1dxydi30pdy-radicle-desktop-0.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rnarb2cjydiclahzqk9f1bawfrgakhqn-radicle-desktop-0.17.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pli55l67imapp64x561qxlb3gxgza8mm-radicle-desktop-0.17.0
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
