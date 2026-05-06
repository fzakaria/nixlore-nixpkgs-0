From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] function-runner: 9.0.0 -> 9.1.2
Date: Wed, 06 May 2026 19:32:53 +0000
Message-ID: <517406.c4391312113@nixpkgs.nixlore.dev>
In-Reply-To: <517406@nixpkgs.nixlore.dev>
References: <517406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517406#issuecomment-4391312113
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517406`
Commit: [`56c8aaf0063d541a97f75d8d065bafe481a0c287`](https://github.com/NixOS/nixpkgs/commit/56c8aaf0063d541a97f75d8d065bafe481a0c287) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56c8aaf0063d541a97f75d8d065bafe481a0c287..pull/517406/head))
Merge: [`f9cba9016982b7c13b514a929bae66d0197452ed`](https://github.com/NixOS/nixpkgs/commit/f9cba9016982b7c13b514a929bae66d0197452ed)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25455667694

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517406-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vslnm8xz35g6i03yb46hjfwqvbkc4ajy-function-runner-9.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517406-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/rv67j15n1h6k5z8cpy556pj714jfh26q-function-runner-9.1.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517406-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4q3irzva38xg1a2wp97h5hwcryfqflzv-function-runner-9.1.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517406-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/f0c3i9hrb9fjb5sy0v9hznas6kbn8n4y-function-runner-9.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- function-runner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- function-runner

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- function-runner

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- function-runner
