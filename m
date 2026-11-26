From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] ncdu: 2.12.0 -> 2.13.0
Date: Thu, 26 Nov 2026 13:56:02 +0000
Message-ID: <593641.c7194039960@nixpkgs.nixlore.dev>
In-Reply-To: <593641@nixpkgs.nixlore.dev>
References: <593641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593641#issuecomment-7194039960
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 593641 --tests`
Commit: [`96101a13d57e138fdf29b8e8b914230327a79b98`](https://github.com/NixOS/nixpkgs/commit/96101a13d57e138fdf29b8e8b914230327a79b98) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96101a13d57e138fdf29b8e8b914230327a79b98..pull/593641/head))
Merge: [`b5d59109fee8e4d8a618673d55aab0f3025846fd`](https://github.com/NixOS/nixpkgs/commit/b5d59109fee8e4d8a618673d55aab0f3025846fd)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/45832157649/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cza4xfgci0is9j9n396hh112y5nzl55y-ncdu-2.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bqhgvl7c1f1xhnam89rj9y614gxzcjv1-ncdu-2.13.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/202i24sn8ff48w6bb9vg45jnxv8ayb8h-ncdu-2.13.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ncdu

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ncdu

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ncdu
