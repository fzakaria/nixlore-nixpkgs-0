From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: 0.21.0 -> 0.22.0
Date: Tue, 28 Jul 2026 16:56:27 +0000
Message-ID: <546750.c5107186610@nixpkgs.nixlore.dev>
In-Reply-To: <546750@nixpkgs.nixlore.dev>
References: <546750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546750#issuecomment-5107186610
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`58cdf53`](https://github.com/Defelo/nixpkgs-review-gha/commit/58cdf530b1149b3d878390009438cfb391f89d00))

Command: `nixpkgs-review pr 546750`
Commit: [`76817d240fbfaa7c0d7636059cfb580541c81909`](https://github.com/NixOS/nixpkgs/commit/76817d240fbfaa7c0d7636059cfb580541c81909) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76817d240fbfaa7c0d7636059cfb580541c81909..pull/546750/head))
Merge: [`fcef73dd98a20efb6271a3c0109d25ced9ca06b1`](https://github.com/NixOS/nixpkgs/commit/fcef73dd98a20efb6271a3c0109d25ced9ca06b1)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/30379976010/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rgkxjgxw719fbaj5cqkyavlc6pklg0zq-aerc-0.22.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hh2kqvf8d22nq2qn0c2d0sqh9l3f20dd-aerc-0.22.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mxwz4zfcicibh0vdiib5bwhr9sd61bq9-aerc-0.22.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- aerc

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- aerc

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- aerc
