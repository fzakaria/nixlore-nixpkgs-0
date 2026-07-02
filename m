From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sharedmem: migrate to pyproject
Date: Thu, 02 Jul 2026 15:00:35 +0000
Message-ID: <537709.c4867167737@nixpkgs.nixlore.dev>
In-Reply-To: <537709@nixpkgs.nixlore.dev>
References: <537709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537709#issuecomment-4867167737
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537709`
Commit: [`231ab5e6475dd010f96768347288e061277b3b92`](https://github.com/NixOS/nixpkgs/commit/231ab5e6475dd010f96768347288e061277b3b92) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/231ab5e6475dd010f96768347288e061277b3b92..pull/537709/head))
Merge: [`74fc5ebb61738e0a6b90ae9c4f5f3619f2117130`](https://github.com/NixOS/nixpkgs/commit/74fc5ebb61738e0a6b90ae9c4f5f3619f2117130)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28599465433/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/95kb0aim1hs3wx85b3iv0c27akb46jkd-python3.14-sharedmem-0.3.8 \
  /nix/store/fbvlz861qfb93v9n87n8jv77nvnyp88w-python3.13-sharedmem-0.3.8 \
  /nix/store/0p9lwrcnnbw790ka9kn4q1v4akz4nadr-python3.13-sharedmem-0.3.8-dist \
  /nix/store/zm27i8gbxkfsjn461c66xxqvwnc9rpsg-python3.14-sharedmem-0.3.8-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/q1inys9sjv0yrblly8s6gai1h8n5aza0-python3.13-sharedmem-0.3.8 \
  /nix/store/x23j7zdiw11ivi2292r0xkdwc8lljiga-python3.14-sharedmem-0.3.8 \
  /nix/store/64h3qnlzv294zj920ifqcm7qmrmz05k8-python3.14-sharedmem-0.3.8-dist \
  /nix/store/gqjbhijfg3bjs37vdhxzk88r38c67bhy-python3.13-sharedmem-0.3.8-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4zzjvsnxivl03010hl04fccc72b12y1j-python3.13-sharedmem-0.3.8 \
  /nix/store/7zyh7s5ps8s3xviys5wsaz9pdk7cngn6-python3.13-sharedmem-0.3.8-dist \
  /nix/store/vibishj76pbcs3pwyn1lmlp7zpx1r4c3-python3.14-sharedmem-0.3.8-dist \
  /nix/store/xvnl48f1icjs79c1f6y5wk556jh4pqzp-python3.14-sharedmem-0.3.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/a0hcx38zyxkx5pbr123jnw3hk3gqpkqr-python3.13-sharedmem-0.3.8 \
  /nix/store/s1lwh2ibiny1k8357d9y5gpz24xb73my-python3.13-sharedmem-0.3.8-dist \
  /nix/store/11r7jygs43cmxsswwarg2y9miwc29m5q-python3.14-sharedmem-0.3.8-dist \
  /nix/store/wnp7shpd56pysz971a7hm0n0vwwyibnm-python3.14-sharedmem-0.3.8
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.sharedmem
- python314Packages.sharedmem

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.sharedmem
- python314Packages.sharedmem

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.sharedmem
- python314Packages.sharedmem

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.sharedmem
- python314Packages.sharedmem
