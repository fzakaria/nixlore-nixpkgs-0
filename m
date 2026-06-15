From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.githubkit: 0.14.4 -> 0.16.0, unbreak
Date: Mon, 15 Jun 2026 08:41:57 +0000
Message-ID: <531815.c4706100173@nixpkgs.nixlore.dev>
In-Reply-To: <531815@nixpkgs.nixlore.dev>
References: <531815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531815#issuecomment-4706100173
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531815 --package pdm --package spoolman`
Commit: [`53be62886a25e78ea04a8b3150678b8d4866aa00`](https://github.com/NixOS/nixpkgs/commit/53be62886a25e78ea04a8b3150678b8d4866aa00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53be62886a25e78ea04a8b3150678b8d4866aa00..pull/531815/head))
Merge: [`ae4b71187f6e732295146e169aa26921e427d245`](https://github.com/NixOS/nixpkgs/commit/ae4b71187f6e732295146e169aa26921e427d245)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27533230004/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qcw3v43mcicf1apv8xzd2a7ryd4pvcm1-python3.12-spoolman-0.23.1-dist \
  /nix/store/nkvh5c8inx84xymyi4qcczdhkdrzfspb-python3.12-spoolman-0.23.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/gis7xb4c4dxidf5c67146gq61d4z0n77-python3.12-spoolman-0.23.1 \
  /nix/store/vlx30alb54w7zvmi3a5cw7birbn5ng5c-python3.12-spoolman-0.23.1-dist
```
---
### `x86_64-linux`
:x: 1 package still failing to build (also failed on master):

- pdm
:white_check_mark: 1 package built:

- spoolman

---
### `aarch64-linux`
:x: 1 package still failing to build (also failed on master):

- pdm
:white_check_mark: 1 package built:

- spoolman

---
### `x86_64-darwin` (sandbox = false)
:x: 2 packages still failing to build (also failed on master):

- pdm
- spoolman

---
### `aarch64-darwin` (sandbox = false)
:x: 2 packages still failing to build (also failed on master):

- pdm
- spoolman
