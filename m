From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colmena: 0.5.0 -> 0.6.0
Date: Sun, 06 Dec 2026 20:13:03 +0000
Message-ID: <598113.c7464091036@nixpkgs.nixlore.dev>
In-Reply-To: <598113@nixpkgs.nixlore.dev>
References: <598113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598113#issuecomment-7464091036
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 598113 --tests`
Commit: [`24745c6387a0d8f629b8c868ed64d2633c591e50`](https://github.com/NixOS/nixpkgs/commit/24745c6387a0d8f629b8c868ed64d2633c591e50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24745c6387a0d8f629b8c868ed64d2633c591e50..pull/598113/head))
Merge: [`814d3b1ac72f9054607a0badab006ab35df73db1`](https://github.com/NixOS/nixpkgs/commit/814d3b1ac72f9054607a0badab006ab35df73db1)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/47694976690/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/raasssmq45wx6gvx0fgv4zfg1f8ysc96-colmena-0.6.0 \
  /nix/store/p2868na5fq1g7gg8kpmv09q2bgyc63f1-colmena-0.6.0 \
  /nix/store/1y2gbxbf4azr8fzv294drih6mj6grpzb-colmena-0.6.0 \
  /nix/store/1ai93z07yh9j092y0qb7gn0qkn107b9c-colmena-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/rqbkfnxc0hmcwy2q4h7grjdjg681pz1j-colmena-0.6.0 \
  /nix/store/xwq4fd2dr9hg2i6nrgp2hdv90bhn6gr6-colmena-0.6.0 \
  /nix/store/myg1kjp049jdzgyznq21fg7m78mwi184-colmena-0.6.0 \
  /nix/store/3rv5055x3p5aa6p9gbcxnr5z8i5m6dyh-colmena-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/c7d3c2s72gwnag3p9l127xydcc4ismya-colmena-0.6.0 \
  /nix/store/z312qzpg6hpbj6rgawssv5wg3li8545z-colmena-0.6.0 \
  /nix/store/x9s264mabyga499wqr8c3hn841vcd7vm-colmena-0.6.0 \
  /nix/store/abh1gk8l5xa804gkn5wjpf7h3gjjfmkx-colmena-0.6.0
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- colmena
- lixPackageSets.git.colmena
- lixPackageSets.lix_2_96.colmena
- lixPackageSets.stable.colmena (lixPackageSets.lix_2_95.colmena, lixPackageSets.latest.colmena)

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
