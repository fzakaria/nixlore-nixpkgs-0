From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] glance: 0.8.7 -> 0.8.8
Date: Sat, 14 Nov 2026 15:55:37 +0000
Message-ID: <588245.c6880164555@nixpkgs.nixlore.dev>
In-Reply-To: <588245@nixpkgs.nixlore.dev>
References: <588245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588245#issuecomment-6880164555
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4164f19`](https://github.com/Defelo/nixpkgs-review-gha/commit/4164f19c8eda754657862f3788664852acfe7404))

Command: `nixpkgs-review pr 588245 --tests`
Commit: [`ddcdce8874fc425f702afd0ea9fe2b141cc82937`](https://github.com/NixOS/nixpkgs/commit/ddcdce8874fc425f702afd0ea9fe2b141cc82937) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ddcdce8874fc425f702afd0ea9fe2b141cc82937..pull/588245/head))
Merge: [`84f3a52619a9db9b55a2a96f882cbd4180ace060`](https://github.com/NixOS/nixpkgs/commit/84f3a52619a9db9b55a2a96f882cbd4180ace060)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/43612038662/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sbxjaci1jadhnhw7v1c0jby6cvg6il3l-glance-0.8.8 \
  /nix/store/knlfjwvzil34ys6j7q66avcax0462k52-vm-test-run-glance
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qlcmpqrcnqhgv43sizda7hjln31hmwgx-glance-0.8.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wqxm934854k4g7qq44sxva2x7zys7b30-glance-0.8.8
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
