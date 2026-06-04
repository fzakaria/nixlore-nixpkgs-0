From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glance: 0.8.4 -> 0.8.5
Date: Thu, 04 Jun 2026 19:18:39 +0000
Message-ID: <528058.c4625357075@nixpkgs.nixlore.dev>
In-Reply-To: <528058@nixpkgs.nixlore.dev>
References: <528058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528058#issuecomment-4625357075
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bb9e03d`](https://github.com/Defelo/nixpkgs-review-gha/commit/bb9e03d0744498771e5d5b31986f2b1b03be306d))

Command: `nixpkgs-review pr 528058 -a glance.tests`
Commit: [`397879d8317454fb6eadd37ace34b07a7e074787`](https://github.com/NixOS/nixpkgs/commit/397879d8317454fb6eadd37ace34b07a7e074787) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/397879d8317454fb6eadd37ace34b07a7e074787..pull/528058/head))
Merge: [`95b94262aa4536de621ba69c659a278fd98338c2`](https://github.com/NixOS/nixpkgs/commit/95b94262aa4536de621ba69c659a278fd98338c2)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26973715667

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hzgp7xly12pzlmfdvnk93c51sfazjq6x-vm-test-run-glance \
  /nix/store/ign38qrd9c6cawpz0m81ayhhxqniqr3n-glance-0.8.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jr0qq91w5564fk02gz3w9pv8396p6n7n-glance-0.8.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dzknw2liv0fic9g8k3v7wxqi1acyi8f2-glance-0.8.5
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- glance
- glance.tests.service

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
