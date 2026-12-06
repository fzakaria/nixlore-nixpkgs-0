From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] colmena: 0.5.0 -> 0.6.0
Date: Sun, 06 Dec 2026 21:04:19 +0000
Message-ID: <598452.c7464907574@nixpkgs.nixlore.dev>
In-Reply-To: <598452@nixpkgs.nixlore.dev>
References: <598452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598452#issuecomment-7464907574
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 598452 --tests`
Commit: [`2ac6bc1459eabef049e4907a53dadb9b62b1b0fe`](https://github.com/NixOS/nixpkgs/commit/2ac6bc1459eabef049e4907a53dadb9b62b1b0fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ac6bc1459eabef049e4907a53dadb9b62b1b0fe..pull/598452/head))
Merge: [`71c8013ee8695b57b7de79cc3438fa046857d3dd`](https://github.com/NixOS/nixpkgs/commit/71c8013ee8695b57b7de79cc3438fa046857d3dd)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/47700218214/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/r4zd0gw3kg58mfmwmdwfhfh0r4v40j4x-colmena-0.6.0 \
  /nix/store/9ap0sbxvj5k4zmgz5qa1lv72naypfjg1-colmena-0.6.0 \
  /nix/store/4hhrgrhpiinv9hjrz5b3j4x72hsrc9s1-colmena-0.6.0 \
  /nix/store/iyzwwpk3p6xldb031z136ncp6pmqwzq1-colmena-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/w081kbn4wm17n20ivplv5fhbly0w9m5b-colmena-0.6.0 \
  /nix/store/s8vmhy530s2wlyl39fy8hayk3nflby9c-colmena-0.6.0 \
  /nix/store/k8m0mkzx39dnqw473whia8v1kvp5mych-colmena-0.6.0 \
  /nix/store/g2fbglbp1nsyr18n1cx6hykyniayhz0n-colmena-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/iki5br9dvx0b60mh2ghcv14g4m13h1an-colmena-0.6.0 \
  /nix/store/099iz3k4kb28x5msf1c39cm78fi6nb3q-colmena-0.6.0 \
  /nix/store/ahqbgvdx6gqj3vs3z9zrc6jjyqa9rqjx-colmena-0.6.0 \
  /nix/store/3if8wmcspayzl4xipds7wn1xjpld8bqi-colmena-0.6.0
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- colmena
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_95.colmena, lixPackageSets.stable.colmena)
- lixPackageSets.git.colmena
- lixPackageSets.lix_2_96.colmena

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- colmena
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_95.colmena, lixPackageSets.stable.colmena)
- lixPackageSets.lix_2_96.colmena
- lixPackageSets.git.colmena

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- colmena
- lixPackageSets.git.colmena
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_95.colmena, lixPackageSets.stable.colmena)
- lixPackageSets.lix_2_96.colmena
