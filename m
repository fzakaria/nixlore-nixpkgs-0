From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sonos-websocket: 0.1.3 -> 0.2.0
Date: Sat, 13 Jun 2026 15:07:32 +0000
Message-ID: <531362.c4698895923@nixpkgs.nixlore.dev>
In-Reply-To: <531362@nixpkgs.nixlore.dev>
References: <531362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531362#issuecomment-4698895923
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531362`
Commit: [`fcadc5e1ce96516a8d169068e5a2b2f48c31c9fb`](https://github.com/NixOS/nixpkgs/commit/fcadc5e1ce96516a8d169068e5a2b2f48c31c9fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fcadc5e1ce96516a8d169068e5a2b2f48c31c9fb..pull/531362/head))
Merge: [`844b5f5e14dddfd83ce4cb514c8ee0d638565aee`](https://github.com/NixOS/nixpkgs/commit/844b5f5e14dddfd83ce4cb514c8ee0d638565aee)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27470266076/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/8q9jg68c7vf21667kid3n57pps9aakqc-homeassistant-test-sonos-2026.6.2 \
  /nix/store/2n4181anlgzmq5h32xyq79f3pqk8w8ay-python3.13-sonos-websocket-0.2.0 \
  /nix/store/njps7739sfy9a6mdni3z6xvifcrkm790-python3.14-sonos-websocket-0.2.0-dist \
  /nix/store/qpxscg939bl5f3j5i0x14yzf7krax36y-python3.13-sonos-websocket-0.2.0-dist \
  /nix/store/b0cbc7a6rwywx2fnb5kmsmaxr7dgzl3s-python3.14-sonos-websocket-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/gis4xqkqpj2m8sx16fbkcdf0l29715si-python3.14-sonos-websocket-0.2.0 \
  /nix/store/2j5mrm1ixm29vra9pgsjg876minp1imn-python3.14-sonos-websocket-0.2.0-dist \
  /nix/store/fwginx9zfsmywgzyznicnqcm9i1ffyiv-homeassistant-test-sonos-2026.6.2 \
  /nix/store/z4wxzvfsz7dsxzqianz9fwqx53i5fn2m-python3.13-sonos-websocket-0.2.0-dist \
  /nix/store/jhb2csy826rxjyv9hi9vzgi3ni9yal9a-python3.13-sonos-websocket-0.2.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ldp730r423j0dwvyr1717bwr5zhc734m-python3.14-sonos-websocket-0.2.0-dist \
  /nix/store/k59fimkfwp8mbqzb4bi02m4vpv9yq7ip-python3.14-sonos-websocket-0.2.0 \
  /nix/store/h7l3qwpym10l20i8h3n82cra1pyq9a1w-python3.13-sonos-websocket-0.2.0-dist \
  /nix/store/zqgfdi8i49sj300368rfxmsb7g5j7lp5-python3.13-sonos-websocket-0.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9xdqf5j55mxqk5l483svl926sk9p9gcb-python3.14-sonos-websocket-0.2.0 \
  /nix/store/8dwvmsfx2l54xa992vd2cxjh4kwhnfxn-python3.14-sonos-websocket-0.2.0-dist \
  /nix/store/0fdh2yncx9aw7z688a7w7xy2v3xwd1y3-python3.13-sonos-websocket-0.2.0 \
  /nix/store/3ah8f8vbmzxgs9828373bddrs9dy5x1f-python3.13-sonos-websocket-0.2.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.sonos-websocket
- python314Packages.sonos-websocket
- tests.home-assistant-components.sonos

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python313Packages.sonos-websocket
- python314Packages.sonos-websocket
- tests.home-assistant-components.sonos

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.sonos-websocket
- python314Packages.sonos-websocket

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.sonos-websocket
- python314Packages.sonos-websocket
