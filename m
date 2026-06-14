From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sandhole: 0.10.0 -> 0.10.1
Date: Sun, 14 Jun 2026 02:38:33 +0000
Message-ID: <531512.c4700483041@nixpkgs.nixlore.dev>
In-Reply-To: <531512@nixpkgs.nixlore.dev>
References: <531512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531512#issuecomment-4700483041
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531512`
Commit: [`b16461d0af493ffcd7f8bebdefd0b29af3a7e719`](https://github.com/NixOS/nixpkgs/commit/b16461d0af493ffcd7f8bebdefd0b29af3a7e719) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b16461d0af493ffcd7f8bebdefd0b29af3a7e719..pull/531512/head))
Merge: [`d206c67bef01e7f765fa01ffad6fb3cbd49cbb30`](https://github.com/NixOS/nixpkgs/commit/d206c67bef01e7f765fa01ffad6fb3cbd49cbb30)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27484809808/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/aagd7f613az61wj85q20ghxxh99jdj6s-sandhole-0.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zab1dq39ki8vwfn6ss8fic5ggvp3mxqs-sandhole-0.10.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/8dv5m8fkvdlvgcm71s3ld16vgs57gi17-sandhole-0.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kdb4sn3j9bmr5nlmfcy08z6f521irjr9-sandhole-0.10.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- sandhole

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sandhole

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sandhole

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sandhole
