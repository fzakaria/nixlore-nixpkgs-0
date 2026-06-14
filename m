From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.twitch-chat: 0-unstable-2025-05-15 -> 0-unstable-2026-06-13
Date: Sun, 14 Jun 2026 13:06:47 +0000
Message-ID: <531652.c4701838996@nixpkgs.nixlore.dev>
In-Reply-To: <531652@nixpkgs.nixlore.dev>
References: <531652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531652#issuecomment-4701838996
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531652`
Commit: [`6a5251ade3c4d0f39ac327d09c2605fadb8c1d42`](https://github.com/NixOS/nixpkgs/commit/6a5251ade3c4d0f39ac327d09c2605fadb8c1d42) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a5251ade3c4d0f39ac327d09c2605fadb8c1d42..pull/531652/head))
Merge: [`92d68489ec45e0b23a32524a545d5766c8af77f5`](https://github.com/NixOS/nixpkgs/commit/92d68489ec45e0b23a32524a545d5766c8af77f5)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27499686886/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/alybd70mybjwcmdf4h7gbiq0q2mk57qd-twitch-chat-0-unstable-2026-06-13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/65pjmmfgs5all1515sfjzw87v5m6vrma-twitch-chat-0-unstable-2026-06-13
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/f01rhmk4zagw3shgswbawpyfp8zfx0k2-twitch-chat-0-unstable-2026-06-13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/wraa4h6p1ln6qx62nckhvwsrli834cmw-twitch-chat-0-unstable-2026-06-13
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mpvScripts.twitch-chat

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mpvScripts.twitch-chat

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mpvScripts.twitch-chat

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mpvScripts.twitch-chat
