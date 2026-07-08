From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2026-07-07 -> 2026-07-08
Date: Wed, 08 Jul 2026 23:37:16 +0000
Message-ID: <539700.c4920133382@nixpkgs.nixlore.dev>
In-Reply-To: <539700@nixpkgs.nixlore.dev>
References: <539700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539700#issuecomment-4920133382
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 539700`
Commit: [`ea0880a62cd7b8e413abb085d3c458c5986b62e2`](https://github.com/NixOS/nixpkgs/commit/ea0880a62cd7b8e413abb085d3c458c5986b62e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea0880a62cd7b8e413abb085d3c458c5986b62e2..pull/539700/head))
Merge: [`2253f36d7a581fa66a3506b50258982ca5069c8e`](https://github.com/NixOS/nixpkgs/commit/2253f36d7a581fa66a3506b50258982ca5069c8e)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28982958525/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qh7x2fmv3b6fxzllm7sbgss049np7gkp-exploitdb-2026-07-08
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/v47wlkrib7as9337xnvxz2k6drd5kwk8-exploitdb-2026-07-08
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/wny6w014agkr1pw07ysb88g75p5vc790-exploitdb-2026-07-08
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- exploitdb

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- exploitdb

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- exploitdb
