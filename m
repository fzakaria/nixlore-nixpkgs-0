From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] calibre: 9.8.0 -> 9.9.0
Date: Mon, 08 Jun 2026 02:52:39 +0000
Message-ID: <529283.c4645055411@nixpkgs.nixlore.dev>
In-Reply-To: <529283@nixpkgs.nixlore.dev>
References: <529283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529283#issuecomment-4645055411
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fd9c4a7`](https://github.com/Defelo/nixpkgs-review-gha/commit/fd9c4a7116347888b1ca8beea3cc79dc01045f75))

Command: `nixpkgs-review pr 529283`
Commit: [`dec607914a6087e869bba86ca85db55b4107f4e8`](https://github.com/NixOS/nixpkgs/commit/dec607914a6087e869bba86ca85db55b4107f4e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dec607914a6087e869bba86ca85db55b4107f4e8..pull/529283/head))
Merge: [`9136eb8e13d84b845f3d4fa2792ccd3358899cd9`](https://github.com/NixOS/nixpkgs/commit/9136eb8e13d84b845f3d4fa2792ccd3358899cd9)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27106604506

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a66im7mxln6cdhzr08dzm93f50k1v1lk-calibre-9.9.0 \
  /nix/store/i9aflk5kn3y1i9l4r6h3l28mq85jhlxz-unbook-0.9.1 \
  /nix/store/98m08h2v6dfmmklnmbdq5js96g1nccva-calibre-9.9.0 \
  /nix/store/ip7c9is1f85386g43x3r4dq816lkcvp3-convertx-0.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3lf1s0yspzppa9kbh62l6vidx4rkb76v-unbook-0.9.1 \
  /nix/store/mblksaxf93dzc0kphi60bhsbi27j4vdd-calibre-9.9.0 \
  /nix/store/9b75k1l06xl96gf5m0hnvyy3hbkg8n20-calibre-9.9.0 \
  /nix/store/cxkxa5jx6dzbgbwh1p8jarfi1yrxz1c8-convertx-0.17.0
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- calibre
- calibre-no-speech
- convertx
- unbook

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- calibre
- calibre-no-speech
- convertx
- unbook

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
