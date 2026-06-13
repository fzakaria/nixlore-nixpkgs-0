From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeradius: 3.2.8 -> 3.2.10
Date: Sat, 13 Jun 2026 15:24:26 +0000
Message-ID: <531312.c4698940376@nixpkgs.nixlore.dev>
In-Reply-To: <531312@nixpkgs.nixlore.dev>
References: <531312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531312#issuecomment-4698940376
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531312`
Commit: [`34e7918c86322476f4308b98a0b7232a476a2d78`](https://github.com/NixOS/nixpkgs/commit/34e7918c86322476f4308b98a0b7232a476a2d78) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/34e7918c86322476f4308b98a0b7232a476a2d78..pull/531312/head))
Merge: [`9b6fea868f9f2afd04acc5dcdda4570c1ccdbea6`](https://github.com/NixOS/nixpkgs/commit/9b6fea868f9f2afd04acc5dcdda4570c1ccdbea6)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27470709940/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/syrj17kya4dkyv83ilx95q04hk7z104y-freeradius-3.2.10-doc \
  /nix/store/9q42z8byb97h9rv6rqj1ncqsgjzqqgxi-freeradius-3.2.10-dev \
  /nix/store/w6qpphg858794sfdixm9cj1gf3hlqc4p-freeradius-3.2.10 \
  /nix/store/y0l2lq2vkvzf4wd26kf9qcxaa0igs9m5-freeradius-3.2.10-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/icffds4fasahnbj2a0ynfwdg58ylp3rh-freeradius-3.2.10-man \
  /nix/store/zqzk7a1bn9717jmha604y2vj0q0sg1n9-freeradius-3.2.10 \
  /nix/store/8hi5vs7bv95na63f5zczc63727m9ar3l-freeradius-3.2.10-dev \
  /nix/store/nlaxd4viiy4np5mv1hg4f66hlf75prrz-freeradius-3.2.10-doc
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- freeradius

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- freeradius

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
