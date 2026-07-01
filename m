From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrmypdf: 17.7.1 -> 17.8.0
Date: Wed, 01 Jul 2026 23:51:16 +0000
Message-ID: <537618.c4860955855@nixpkgs.nixlore.dev>
In-Reply-To: <537618@nixpkgs.nixlore.dev>
References: <537618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537618#issuecomment-4860955855
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537618`
Commit: [`840882f722280f053950a359ba5e1a2e2a4fe5ca`](https://github.com/NixOS/nixpkgs/commit/840882f722280f053950a359ba5e1a2e2a4fe5ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/840882f722280f053950a359ba5e1a2e2a4fe5ca..pull/537618/head))
Merge: [`a18c01f1f75681bda63056e20eb43336032e7d15`](https://github.com/NixOS/nixpkgs/commit/a18c01f1f75681bda63056e20eb43336032e7d15)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28554620251/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/h08di4v5y75dshgid2fj997bqw93igsy-python3.13-ocrmypdf-17.8.0-dist \
  /nix/store/ah42gfs8hwcxrpf0ic2q8rf8c2qw9z8w-python3.14-ocrmypdf-17.8.0 \
  /nix/store/8cszg95nj9z3ngn4r6z9jm5wzswj6k7j-scantpaper-3.0.9 \
  /nix/store/2s8fwy8ql3rr2k7jsffziaswrbpncxcb-python3.14-ocrmypdf-17.8.0-dist \
  /nix/store/lbyjj3672pa80904wz1v2864d8w6sg5v-python3.13-ocrmypdf-17.8.0 \
  /nix/store/94z4bi6mnjn7w5m2mvc8w5p59bwizr3v-scantpaper-3.0.9-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/vf65zax1dw4aqsnrxgx8kbsk7cvc97hm-scantpaper-3.0.9 \
  /nix/store/2bn47hrq76wpcb3m80fdrv8vqgbch6fq-python3.14-ocrmypdf-17.8.0-dist \
  /nix/store/498pvix5gpv4ckjci6h16fj6mh76vhrm-scantpaper-3.0.9-dist \
  /nix/store/9g4jsi7zi38gik8n3jgjph6jnhzidzjz-python3.13-ocrmypdf-17.8.0-dist \
  /nix/store/z6z6xj1blj90cnnsrcz6ymizxaxdsh26-python3.13-ocrmypdf-17.8.0 \
  /nix/store/3cik31wkcr66zss72rp53dfksn6qqanz-python3.14-ocrmypdf-17.8.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7kr9v7lhl6babx050g452vb4lqcmkxk1-python3.13-ocrmypdf-17.8.0 \
  /nix/store/s8dc76m6gxqvmf8r4jvv9kfkcha3y7jm-python3.14-ocrmypdf-17.8.0 \
  /nix/store/mzia2xxlfj1s8hs94093acpcys5ifkb1-python3.13-ocrmypdf-17.8.0-dist \
  /nix/store/z7nijv07hhadv4js0ncr7y3wsrw2amjd-python3.14-ocrmypdf-17.8.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6kfh6bhyv4ni83fqvmzxs7fsp41cvf6w-python3.13-ocrmypdf-17.8.0-dist \
  /nix/store/asdwlpqa74ydlnjm4046igsrfsw0y1n6-python3.13-ocrmypdf-17.8.0 \
  /nix/store/hvlq11dsmhf6lqxg3f959z4hirf7gzci-python3.14-ocrmypdf-17.8.0-dist \
  /nix/store/96rgi78msz88hmw7h7v8q4jv9igh8pdz-python3.14-ocrmypdf-17.8.0
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- ocrmypdf (python313Packages.ocrmypdf)
- python314Packages.ocrmypdf
- scantpaper

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- ocrmypdf (python313Packages.ocrmypdf)
- python314Packages.ocrmypdf
- scantpaper

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- ocrmypdf (python313Packages.ocrmypdf)
- python314Packages.ocrmypdf

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- ocrmypdf (python313Packages.ocrmypdf)
- python314Packages.ocrmypdf
