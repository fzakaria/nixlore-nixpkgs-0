From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitch-dl: 3.3.1 -> 3.3.2
Date: Sat, 15 Aug 2026 04:53:03 +0000
Message-ID: <552879.c5300612733@nixpkgs.nixlore.dev>
In-Reply-To: <552879@nixpkgs.nixlore.dev>
References: <552879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552879#issuecomment-5300612733
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 552879`
Commit: [`c08161c0a3b26aa9e7dad45385eb4a951104b09b`](https://github.com/NixOS/nixpkgs/commit/c08161c0a3b26aa9e7dad45385eb4a951104b09b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c08161c0a3b26aa9e7dad45385eb4a951104b09b..pull/552879/head))
Merge: [`de93405ba2684c64a15090177fbe4e88c37f8d80`](https://github.com/NixOS/nixpkgs/commit/de93405ba2684c64a15090177fbe4e88c37f8d80)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31865383667/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/i7f1vx07l12s6ji77cnp69ki4931m6dm-twitch-dl-3.3.2-dist \
  /nix/store/sy4sbgvz9i9hlw9miyvqvqn8vqjcng6d-twitch-dl-3.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/sz2kr8pv3hs2l5xf3gi1hrb75pqslpy1-twitch-dl-3.3.2 \
  /nix/store/h8yfki3sfr9hh40g00dx1khg6ysmmaz5-twitch-dl-3.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/198wvjkgwgzj875pd5mivf90nrxbsc1h-twitch-dl-3.3.2-dist \
  /nix/store/0bj2anx0rl9c63nhxjwnhp53bhmqnncd-twitch-dl-3.3.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- twitch-dl

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- twitch-dl

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- twitch-dl
