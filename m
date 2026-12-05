From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 3.1.0 -> 3.1.1
Date: Sat, 05 Dec 2026 05:33:26 +0000
Message-ID: <597726.c7432712835@nixpkgs.nixlore.dev>
In-Reply-To: <597726@nixpkgs.nixlore.dev>
References: <597726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597726#issuecomment-7432712835
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4a3b94c`](https://github.com/Defelo/nixpkgs-review-gha/commit/4a3b94c280cebb0175f6d7e61f71aafdeeb2e95f))

Command: `nixpkgs-review pr 597726 --tests`
Commit: [`8b56838decfb3e7a6203cb3551f91c34cd5e733a`](https://github.com/NixOS/nixpkgs/commit/8b56838decfb3e7a6203cb3551f91c34cd5e733a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b56838decfb3e7a6203cb3551f91c34cd5e733a..pull/597726/head))
Merge: [`3c601e9e2ff8f2f66e75bf9eb88a37f478f77ad6`](https://github.com/NixOS/nixpkgs/commit/3c601e9e2ff8f2f66e75bf9eb88a37f478f77ad6)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/47483383364/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8bmmvkb7ap7fhprifp1s9zbhvdv5j913-dua-3.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qnbzxr37zyvshq2sw3s030xd23mjbwgf-dua-3.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ipmzsq87w5wizyzkw5dyhvmdankb2xd8-dua-3.1.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- dua

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- dua

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dua
