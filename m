From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.17.3 -> 0.18.0-dev.2
Date: Sun, 26 Oct 2025 22:55:45 +0000
Message-ID: <456017.c3448988151@nixpkgs.nixlore.dev>
In-Reply-To: <456017@nixpkgs.nixlore.dev>
References: <456017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456017#issuecomment-3448988151
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456017 -a uiua-unstable.tests`
Commit: [`49ce005c9808e04137d6240dff853bdfd4127ac7`](https://github.com/NixOS/nixpkgs/commit/49ce005c9808e04137d6240dff853bdfd4127ac7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/49ce005c9808e04137d6240dff853bdfd4127ac7..pull/456017/head))
Merge: [`9aca3e021f1b0f8323d262b7ad678a2a2add5f3e`](https://github.com/NixOS/nixpkgs/commit/9aca3e021f1b0f8323d262b7ad678a2a2add5f3e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18824670540

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456017-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bnqphwnyc6lbcm0sqwvh62yl54lq405x-uiua-0.18.0-dev.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456017-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p40qsy6ppsa7n6rgd7j29w2mna5mv72h-uiua-0.18.0-dev.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456017-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z2bysrad3svf3if6bbv04m1yx0n9vlnc-uiua-0.18.0-dev.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456017-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p57wd8nf6zyy7c6lbk2692ljf83dj872-uiua-0.18.0-dev.1
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- uiua-unstable.tests.run

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-linux`

  :x: 1 package failed to build:

- uiua-unstable.tests.run

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- uiua-unstable.tests.run

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- uiua-unstable.tests.run

  :white_check_mark: 1 package built:

- uiua-unstable
