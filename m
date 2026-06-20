From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpclient: 2.5.4 -> 2.6.0
Date: Sat, 20 Jun 2026 16:30:46 +0000
Message-ID: <533637.c4759026968@nixpkgs.nixlore.dev>
In-Reply-To: <533637@nixpkgs.nixlore.dev>
References: <533637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533637#issuecomment-4759026968
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533637`
Commit: [`fb3c87ea096a6d2d37cd3759f7f25942e830422b`](https://github.com/NixOS/nixpkgs/commit/fb3c87ea096a6d2d37cd3759f7f25942e830422b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb3c87ea096a6d2d37cd3759f7f25942e830422b..pull/533637/head))
Merge: [`bbb6de8224a4a376e511fd09c7023c7e560cd67b`](https://github.com/NixOS/nixpkgs/commit/bbb6de8224a4a376e511fd09c7023c7e560cd67b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27876690323/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bzsxbjmbx8i5qf2qxqhs7awp3vqr9iyw-gpauth-2.6.0 \
  /nix/store/2gs2wz4ph2214wmswy5wa8kgf62jpv3g-gpclient-2.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/35ph204d5c57gf74gh8sfm4qv8h0jw0w-gpauth-2.6.0 \
  /nix/store/lmra3fhyxlyv8z4ys55q8wx316bk12hs-gpclient-2.6.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- gpauth
- gpclient

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- gpauth
- gpclient

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- gpauth
:x: 1 package still failing to build (also failed on master):

- gpclient

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- gpauth
- gpclient
