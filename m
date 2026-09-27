From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goredo: 2.6.0 -> 2.10.0, modernize, update homepage and source URL
Date: Sun, 27 Sep 2026 05:26:36 +0000
Message-ID: <527897.c5852975676@nixpkgs.nixlore.dev>
In-Reply-To: <527897@nixpkgs.nixlore.dev>
References: <527897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527897#issuecomment-5852975676
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 527897`
Commit: [`7e7970338959db3bd68b46b96283eba0dd63944a`](https://github.com/NixOS/nixpkgs/commit/7e7970338959db3bd68b46b96283eba0dd63944a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e7970338959db3bd68b46b96283eba0dd63944a..pull/527897/head))
Merge: [`9bf001905745d5b767845ffec76f23748dad3acd`](https://github.com/NixOS/nixpkgs/commit/9bf001905745d5b767845ffec76f23748dad3acd)

Triggered by @acid-bong (94849097)
Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/36297001473/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/zv02g01qzqfakq2ndq6s0dqvkryh73bx-goredo-2.10.0 \
  /nix/store/ka7nyfnns48zldmgjk9lbnxfvcsqccly-goredo-2.10.0-info
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/3pk0f0yihxa0x4i7mj76jyb5di95dk2y-goredo-2.10.0 \
  /nix/store/1wfkakr5yiwwn1ylghcgca83pfd79dsq-goredo-2.10.0-info
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- goredo

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- goredo

---
### `aarch64-darwin` (sandbox = true)
:x: 1 package failed to build:

- goredo
