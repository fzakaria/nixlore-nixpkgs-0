From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niimblue: fix hash
Date: Fri, 05 Jun 2026 15:51:08 +0000
Message-ID: <528476.c4633241371@nixpkgs.nixlore.dev>
In-Reply-To: <528476@nixpkgs.nixlore.dev>
References: <528476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528476#issuecomment-4633241371
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528476`
Commit: [`cd10996ffb0a6b55f8f5b8deb6d7c3d3d20673e0`](https://github.com/NixOS/nixpkgs/commit/cd10996ffb0a6b55f8f5b8deb6d7c3d3d20673e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd10996ffb0a6b55f8f5b8deb6d7c3d3d20673e0..pull/528476/head))
Merge: [`607977803db74b99d102173ee990e47384334346`](https://github.com/NixOS/nixpkgs/commit/607977803db74b99d102173ee990e47384334346)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27024793235

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528476-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yji5r4kd1r9l1wb6vnwlf7kp1vgjk9k1-niimblue-0-unstable-2026-05-04
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528476-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/8rlpl4s6hj4v7x1rm6g0qmbhpwnwmam1-niimblue-0-unstable-2026-05-04
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528476-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jv70d1q0zlqlvds7r9yjl2sjfcdrs2a7-niimblue-0-unstable-2026-05-04
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528476-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/p37gy2a7jk0rcfg29gi5xy0wydakijsr-niimblue-0-unstable-2026-05-04
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- niimblue

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- niimblue

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- niimblue

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- niimblue
