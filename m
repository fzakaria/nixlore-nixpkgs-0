From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpclient: 2.5.4 -> 2.6.0
Date: Sat, 20 Jun 2026 17:09:30 +0000
Message-ID: <533637.c4759211962@nixpkgs.nixlore.dev>
In-Reply-To: <533637@nixpkgs.nixlore.dev>
References: <533637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533637#issuecomment-4759211962
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533637`
Commit: [`fb3c87ea096a6d2d37cd3759f7f25942e830422b`](https://github.com/NixOS/nixpkgs/commit/fb3c87ea096a6d2d37cd3759f7f25942e830422b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb3c87ea096a6d2d37cd3759f7f25942e830422b..pull/533637/head))
Merge: [`bbb6de8224a4a376e511fd09c7023c7e560cd67b`](https://github.com/NixOS/nixpkgs/commit/bbb6de8224a4a376e511fd09c7023c7e560cd67b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27877353401/attempts/1

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rx97q7br869v3jr6z7mqq2q35q0wn4az-gpauth-2.6.0 \
  /nix/store/q5jm4zqban1dh52zgsd8l7nrnxk6zp6g-gpclient-2.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/y7s4xvzin52m1wjyjh5hql276hi5a84z-gpauth-2.6.0 \
  /nix/store/y3jp9vli0ghmq4yr1bx00gizd1m3pqm8-gpclient-2.6.0
```
---
### `x86_64-darwin` (sandbox = false)
:white_check_mark: 2 packages built:

- gpauth
- gpclient

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 2 packages built:

- gpauth
- gpclient
