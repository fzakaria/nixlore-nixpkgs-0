From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-artifact: 0.18.0 -> 0.19.0
Date: Fri, 18 Sep 2026 11:01:44 +0000
Message-ID: <564548.c5729057666@nixpkgs.nixlore.dev>
In-Reply-To: <564548@nixpkgs.nixlore.dev>
References: <564548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564548#issuecomment-5729057666
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d82efe8`](https://github.com/Defelo/nixpkgs-review-gha/commit/d82efe87a01d7844431db950d1eb0f2eaa3181d3))

Command: `nixpkgs-review pr 564548 --tests`
Commit: [`3171f0d4de9a9bb7e225abd8d927fea997661725`](https://github.com/NixOS/nixpkgs/commit/3171f0d4de9a9bb7e225abd8d927fea997661725) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3171f0d4de9a9bb7e225abd8d927fea997661725..pull/564548/head))
Merge: [`6e366ab758b97480eb8279695447e5af68896115`](https://github.com/NixOS/nixpkgs/commit/6e366ab758b97480eb8279695447e5af68896115)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/35336092818/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lzns938ni5ij8xmd0mmb5xq26lgn14ym-radicle-artifact-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yad8hr5isr65r48w2a4d7acl8d5zvz83-radicle-artifact-0.19.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5v84vcvl9axvlwaal79812irns9riln7-radicle-artifact-0.19.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-artifact
