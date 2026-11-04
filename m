From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zizmor: 1.31.1 -> 1.32.0
Date: Wed, 04 Nov 2026 00:53:48 +0000
Message-ID: <582925.c6619500427@nixpkgs.nixlore.dev>
In-Reply-To: <582925@nixpkgs.nixlore.dev>
References: <582925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582925#issuecomment-6619500427
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`2ec0d14`](https://github.com/Defelo/nixpkgs-review-gha/commit/2ec0d14d35f29363fd79771112d22f0b6da774c6))

Command: `nixpkgs-review pr 582925 --tests`
Commit: [`32990e4a8540e6d091b8090fb8a4984f2f8dcf21`](https://github.com/NixOS/nixpkgs/commit/32990e4a8540e6d091b8090fb8a4984f2f8dcf21) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32990e4a8540e6d091b8090fb8a4984f2f8dcf21..pull/582925/head))
Merge: [`01f9d3707799a377bf412b9772daa594b4db8b47`](https://github.com/NixOS/nixpkgs/commit/01f9d3707799a377bf412b9772daa594b4db8b47)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/41748445342/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6aj46rr3xqdc7wpbnzsqk402rbp235w4-zizmor-1.32.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jrqwhkwpppcf3aklpkm1gb7x072yadyc-zizmor-1.32.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7nrsr8y3v1dq2wgl3w7vlkvfkjrhqsvg-zizmor-1.32.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- zizmor

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- zizmor

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- zizmor
