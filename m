From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glance: 0.8.6 -> 0.8.7
Date: Sat, 17 Oct 2026 14:22:19 +0000
Message-ID: <575278.c6235025730@nixpkgs.nixlore.dev>
In-Reply-To: <575278@nixpkgs.nixlore.dev>
References: <575278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575278#issuecomment-6235025730
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9d6f106`](https://github.com/Defelo/nixpkgs-review-gha/commit/9d6f106d4d71055be36c9a54bcb9e326e632a931))

Command: `nixpkgs-review pr 575278 --tests`
Commit: [`0b99a5b1a5c625e00f6a71d5d9078b2dc436201e`](https://github.com/NixOS/nixpkgs/commit/0b99a5b1a5c625e00f6a71d5d9078b2dc436201e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b99a5b1a5c625e00f6a71d5d9078b2dc436201e..pull/575278/head))
Merge: [`369be1e8741c436cff62e12b447bf52b3f399d7f`](https://github.com/NixOS/nixpkgs/commit/369be1e8741c436cff62e12b447bf52b3f399d7f)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/39039898916/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8jylg1sp3hnxpxy8vxgp63v4nga77pgx-vm-test-run-glance \
  /nix/store/2gll2gl26adgmzx72l5xzz37w3i4l4lq-glance-0.8.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/466h6jiica5linfb9403z74ifs7cfjd0-glance-0.8.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n90kn0rfgdpvady4mikg93v8scjppidy-glance-0.8.7
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- glance.tests.service
:white_check_mark: 1 package built:

- glance

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- glance
:grey_question: 1 package not supported on this runner:

- glance.tests.service

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- glance
:grey_question: 1 package not supported on this runner:

- glance.tests.service
