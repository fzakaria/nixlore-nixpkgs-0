From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anyzig: 2026_10_23 -> 2026_11_03
Date: Thu, 05 Nov 2026 14:06:55 +0000
Message-ID: <583612.c6660026944@nixpkgs.nixlore.dev>
In-Reply-To: <583612@nixpkgs.nixlore.dev>
References: <583612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583612#issuecomment-6660026944
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`2ec0d14`](https://github.com/Defelo/nixpkgs-review-gha/commit/2ec0d14d35f29363fd79771112d22f0b6da774c6))

Command: `nixpkgs-review pr 583612 --tests`
Commit: [`1c12621625f9910643739f8ce0f60b3be245ee4c`](https://github.com/NixOS/nixpkgs/commit/1c12621625f9910643739f8ce0f60b3be245ee4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c12621625f9910643739f8ce0f60b3be245ee4c..pull/583612/head))
Merge: [`f4e689faca745fc620a41521448e96a89f016542`](https://github.com/NixOS/nixpkgs/commit/f4e689faca745fc620a41521448e96a89f016542)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/42035448948/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y86msvn6j7kdfz442wl6kwm9mn3hc0ki-anyzig-2026_11_03
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sj5aa9aa3k8cs5xqfmc0flq8hb3d3nm4-anyzig-2026_11_03
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mc8pbw8scfhyjwsmrmfdpcq9s4xkmqc5-anyzig-2026_11_03
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- anyzig

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- anyzig

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- anyzig
