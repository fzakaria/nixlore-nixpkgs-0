From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.17.0-rc.1 -> 0.17.0-rc.2
Date: Wed, 17 Sep 2025 01:34:44 +0000
Message-ID: <443623.c3300877199@nixpkgs.nixlore.dev>
In-Reply-To: <443623@nixpkgs.nixlore.dev>
References: <443623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443623#issuecomment-3300877199
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443623 -a uiua-unstable.tests`
Commit: [`e75e797a700c08aeccfb5f40eeda4be66bce8bcc`](https://github.com/NixOS/nixpkgs/commit/e75e797a700c08aeccfb5f40eeda4be66bce8bcc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e75e797a700c08aeccfb5f40eeda4be66bce8bcc..pull/443623/head))
Merge: [`7b827b5914207e73248152ad336f6293fc826b22`](https://github.com/NixOS/nixpkgs/commit/7b827b5914207e73248152ad336f6293fc826b22)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17783416810

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443623-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nsbys304lpmrl0znhxxlqg3p77l9w058-uiua-0.17.0-rc.2 \
  /nix/store/g1q4dk4qvxvcqfya89r8ipnr4nfwsw88-uiua-test-run
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443623-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yyy7ni5jl56rlqzvvx9mr15sjjrs9yrh-uiua-0.17.0-rc.2 \
  /nix/store/hh5pk0ssqmwpmnjjhmcmd76lxkj33rn9-uiua-test-run
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443623-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sfdm5hp4i2hhjn55fbbk6sgv8ahqzv9z-uiua-0.17.0-rc.2 \
  /nix/store/v421bp0qd8qhx4vwvfh5a6rac803614i-uiua-test-run
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443623-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k3xxnm0vvs9g0k1b2bhskz9csydcz8sp-uiua-0.17.0-rc.2 \
  /nix/store/h6yqn21wgcywa5yk224iz5pkfvds64lw-uiua-test-run
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- uiua-unstable
- uiua-unstable.tests.run

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- uiua-unstable
- uiua-unstable.tests.run

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- uiua-unstable
- uiua-unstable.tests.run

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- uiua-unstable
- uiua-unstable.tests.run
