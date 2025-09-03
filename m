From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.17.0-dev.2 -> 0.17.0-rc.1
Date: Wed, 03 Sep 2025 21:25:25 +0000
Message-ID: <439972.c3250861609@nixpkgs.nixlore.dev>
In-Reply-To: <439972@nixpkgs.nixlore.dev>
References: <439972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439972#issuecomment-3250861609
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439972 -a uiua-unstable.tests`
Commit: [`468b74ed2c8bc61349b5635a753347993fad8cbc`](https://github.com/NixOS/nixpkgs/commit/468b74ed2c8bc61349b5635a753347993fad8cbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/468b74ed2c8bc61349b5635a753347993fad8cbc..pull/439972/head))
Merge: [`83f345193efcfe3436d86acec5c3aa638b8732c8`](https://github.com/NixOS/nixpkgs/commit/83f345193efcfe3436d86acec5c3aa638b8732c8)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17445876121

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439972-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nxr1knj66abrpgx681g4kf2hv8a5iwyb-uiua-0.17.0-rc.1 \
  /nix/store/rxhg2agmdd68kpkjqyzyqggkc510icl5-uiua-test-run
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439972-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3p258284vqmi1j585pwqzz4g5c65byhs-uiua-0.17.0-rc.1 \
  /nix/store/4rl3dgkcaa96afznxwqhxz5k5092b24z-uiua-test-run
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439972-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/01slpg48j1qp3l360k8wilfm592qy7zy-uiua-0.17.0-rc.1 \
  /nix/store/9k8xals24s7phgayar89gvizf551vbxh-uiua-test-run
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439972-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vqdr8ir6kfyb00dlzr46cklz8f8vnc0y-uiua-0.17.0-rc.1 \
  /nix/store/znbn4vqmc8wfdihd3r4a26xrai0s4ksi-uiua-test-run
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
