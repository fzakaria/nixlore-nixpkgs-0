From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] dn42-registry-wizard: 0.4.20 -> 0.4.21
Date: Wed, 22 Jul 2026 12:54:54 +0000
Message-ID: <544535.c5046008219@nixpkgs.nixlore.dev>
In-Reply-To: <544535@nixpkgs.nixlore.dev>
References: <544535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544535#issuecomment-5046008219
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9667cdd`](https://github.com/Defelo/nixpkgs-review-gha/commit/9667cdd93107bb213bf8aebb8b38ee89e066af5a))

Command: `nixpkgs-review pr 544535`
Commit: [`f3f8098f79a09a23994933dd05805855e7869948`](https://github.com/NixOS/nixpkgs/commit/f3f8098f79a09a23994933dd05805855e7869948) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f3f8098f79a09a23994933dd05805855e7869948..pull/544535/head))
Merge: [`9eb48c466f3c2e430716d4dcff39ca1845e471b4`](https://github.com/NixOS/nixpkgs/commit/9eb48c466f3c2e430716d4dcff39ca1845e471b4)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/29920989596/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d8c09cw2rplnfml14zz12gp298ahdyyd-dn42-registry-wizard-0.4.21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/903jvvhdfip43x4867hgam1b0vb9cxnx-dn42-registry-wizard-0.4.21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m9qxpfgris7yn7l6ddwhg0vk7aymaljd-dn42-registry-wizard-0.4.21
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- dn42-registry-wizard

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- dn42-registry-wizard

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dn42-registry-wizard
