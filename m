From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] hyfetch: 2.0.5 -> 2.1.0
Date: Sat, 06 Jun 2026 00:05:30 +0000
Message-ID: <528627.c4636521928@nixpkgs.nixlore.dev>
In-Reply-To: <528627@nixpkgs.nixlore.dev>
References: <528627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528627#issuecomment-4636521928
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`55b46ce`](https://github.com/Defelo/nixpkgs-review-gha/commit/55b46ce6ad3e77e3f6fcbcc5b6c51ded6ecd144c))

Command: `nixpkgs-review pr 528627`
Commit: [`cdb16195ed783fcd8681120639d305b789169b97`](https://github.com/NixOS/nixpkgs/commit/cdb16195ed783fcd8681120639d305b789169b97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cdb16195ed783fcd8681120639d305b789169b97..pull/528627/head))
Merge: [`751b7e680806552e03420db7ab6b3f5c09ca2919`](https://github.com/NixOS/nixpkgs/commit/751b7e680806552e03420db7ab6b3f5c09ca2919)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27046418666

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ms12ajq335l94jwl9i2wdzzl1bj7a20b-hyfetch-2.1.0 \
  /nix/store/ql73l6vm2hlm91mb912l0lvwdr4ddjwf-hyfetch-2.1.0-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fab7lk2c8wpz0f02pwgaymm4dqnpmfmz-hyfetch-2.1.0 \
  /nix/store/bhfgl1ixlixxznfgd42njhav1gjsd74d-hyfetch-2.1.0-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mah4c0n3rprpdngkm3hqbwq597xwnmd1-hyfetch-2.1.0-man \
  /nix/store/1jk54k01yx0dkrqvrvli1mc4p2v45l1y-hyfetch-2.1.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- hyfetch

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- hyfetch

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- hyfetch
