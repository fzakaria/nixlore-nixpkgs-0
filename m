From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gforth: 0.7.9_20260513 -> 0.7.9_20260610
Date: Sun, 14 Jun 2026 09:18:01 +0000
Message-ID: <531571.c4701307138@nixpkgs.nixlore.dev>
In-Reply-To: <531571@nixpkgs.nixlore.dev>
References: <531571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531571#issuecomment-4701307138
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531571`
Commit: [`4444f922fef2145aee2e8a8ec224eca01fba1b44`](https://github.com/NixOS/nixpkgs/commit/4444f922fef2145aee2e8a8ec224eca01fba1b44) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4444f922fef2145aee2e8a8ec224eca01fba1b44..pull/531571/head))
Merge: [`f72885c1646ea77a57d0d08fea43aa4cd2881607`](https://github.com/NixOS/nixpkgs/commit/f72885c1646ea77a57d0d08fea43aa4cd2881607)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27494279216/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9fcirpfgy5kxvsi390ricby305dxvkyx-gbforth-unstable-2025-10-08 \
  /nix/store/ycsaybbfy8w1431xbah69q4jsx2520yx-gforth-0.7.9_20260610
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qps6g76wdk8gxkcz9mcy4hggjpg4vnlz-gforth-0.7.9_20260610 \
  /nix/store/gqsvibspvw1nv9r7756qhys6bl04xzsr-gbforth-unstable-2025-10-08
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- gbforth
- gforth

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- gbforth
- gforth

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
