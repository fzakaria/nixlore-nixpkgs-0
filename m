From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.23.0 -> 1.23.1
Date: Sat, 08 Nov 2025 12:25:58 +0000
Message-ID: <459686.c3506500506@nixpkgs.nixlore.dev>
In-Reply-To: <459686@nixpkgs.nixlore.dev>
References: <459686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459686#issuecomment-3506500506
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459686 -a anubis.tests`
Commit: [`c2e7678ab108656915490899a847ea35f47dfaae`](https://github.com/NixOS/nixpkgs/commit/c2e7678ab108656915490899a847ea35f47dfaae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2e7678ab108656915490899a847ea35f47dfaae..pull/459686/head))
Merge: [`a524882b61a5dc40f12b928bd9f3f6fe7b4b1323`](https://github.com/NixOS/nixpkgs/commit/a524882b61a5dc40f12b928bd9f3f6fe7b4b1323)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19192803204

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459686-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v7ach7arc4ar9mqciv1m1pfad1ym1d4a-anubis-1.23.1 \
  /nix/store/ckxi361cld88hc7g0hnlgbg4nplqcv9b-vm-test-run-anubis
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459686-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nyxfkhj9pzpdif2vm6hzkkbjs1xc19ak-anubis-1.23.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459686-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n4d3dnr5b7vyih0pr30a32vp5w5adgmy-anubis-1.23.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459686-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i396m3zwfj94xfnrxzrbyg3bsp4nwvgl-anubis-1.23.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- anubis
- anubis.tests.anubis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis
