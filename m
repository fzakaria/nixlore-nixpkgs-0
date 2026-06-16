From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kerbrute: fix installCheckPhase attribute
Date: Tue, 16 Jun 2026 21:58:12 +0000
Message-ID: <532436.c4723988850@nixpkgs.nixlore.dev>
In-Reply-To: <532436@nixpkgs.nixlore.dev>
References: <532436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532436#issuecomment-4723988850
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ff36915`](https://github.com/Defelo/nixpkgs-review-gha/commit/ff36915f1e28da0b665acd3c3c5cc93c6bcb12c1))

Command: `nixpkgs-review pr 532436`
Commit: [`f05db2b79d3336d4a12541d3fe142820953831b9`](https://github.com/NixOS/nixpkgs/commit/f05db2b79d3336d4a12541d3fe142820953831b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f05db2b79d3336d4a12541d3fe142820953831b9..pull/532436/head))
Merge: [`67bf611e58c52ff8da4ba3a746204f76e1b47a79`](https://github.com/NixOS/nixpkgs/commit/67bf611e58c52ff8da4ba3a746204f76e1b47a79)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27650561252/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/frdq35q582vnhmzckzircl0wbr9lly6j-kerbrute-0.0.2-dist \
  /nix/store/qz661nnzv1bkmpi9s580qgll1f9k3bgh-kerbrute-0.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/8yspqsa9rbymyqshwk5vmpcs71izybqx-kerbrute-0.0.2-dist \
  /nix/store/gmg1rfqm9amy7yhdd8il26l822jvik7j-kerbrute-0.0.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mqq67s64icikbl194yv7cqnnqlj2hn4g-kerbrute-0.0.2-dist \
  /nix/store/rj4g9h1nzx7xw9ng0r8mb4s6hm5841x9-kerbrute-0.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/l95ddj2b60rqq8bbkjr55k0384grpdnn-kerbrute-0.0.2 \
  /nix/store/j37dyjr6xqa726d9nfm2dazcpg0595m9-kerbrute-0.0.2-dist
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- kerbrute

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- kerbrute

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- kerbrute

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- kerbrute
