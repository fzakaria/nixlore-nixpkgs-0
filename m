From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] glance: 0.8.5 -> 0.8.7
Date: Sat, 17 Oct 2026 14:41:32 +0000
Message-ID: <575285.c6235220698@nixpkgs.nixlore.dev>
In-Reply-To: <575285@nixpkgs.nixlore.dev>
References: <575285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575285#issuecomment-6235220698
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9d6f106`](https://github.com/Defelo/nixpkgs-review-gha/commit/9d6f106d4d71055be36c9a54bcb9e326e632a931))

Command: `nixpkgs-review pr 575285 --tests`
Commit: [`90dd8eab3c2736e4599286ba4de230c108b4259a`](https://github.com/NixOS/nixpkgs/commit/90dd8eab3c2736e4599286ba4de230c108b4259a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90dd8eab3c2736e4599286ba4de230c108b4259a..pull/575285/head))
Merge: [`4ba09de589da61cb7f5890ace626755aa77258a5`](https://github.com/NixOS/nixpkgs/commit/4ba09de589da61cb7f5890ace626755aa77258a5)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/39041256956/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s7xmldz2l0qy46kphsljyf6849dmzqx0-vm-test-run-glance \
  /nix/store/nrpm8zxv038jjbgv9aqjyjwlzc7xm9gm-glance-0.8.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vgviq9pih69zp8hhl3cjsiaz9clx1ff8-glance-0.8.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h555adqilcw2cadpcs0jy45h911lg9jl-glance-0.8.7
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
