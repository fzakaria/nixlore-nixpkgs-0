From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] zipline: 4.6.1 -> 4.6.2
Date: Thu, 04 Jun 2026 18:25:25 +0000
Message-ID: <528038.c4624986597@nixpkgs.nixlore.dev>
In-Reply-To: <528038@nixpkgs.nixlore.dev>
References: <528038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528038#issuecomment-4624986597
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bb9e03d`](https://github.com/Defelo/nixpkgs-review-gha/commit/bb9e03d0744498771e5d5b31986f2b1b03be306d))

Command: `nixpkgs-review pr 528038 -a zipline.tests`
Commit: [`c69b0187b17ef0b5d95770d3c8a056ab0e3c816b`](https://github.com/NixOS/nixpkgs/commit/c69b0187b17ef0b5d95770d3c8a056ab0e3c816b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c69b0187b17ef0b5d95770d3c8a056ab0e3c816b..pull/528038/head))
Merge: [`9d800151bbb282120d0465414fcf63ea6b149f33`](https://github.com/NixOS/nixpkgs/commit/9d800151bbb282120d0465414fcf63ea6b149f33)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26971112197

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y6q6bq35jbm3saiic7yllbphr1s5q9jr-vm-test-run-zipline \
  /nix/store/rk9y2m2732af25i1p6z33bayghahmd3a-zipline-4.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b1z0d50jfzf95gx7igwjgfybc2pr5sj8-zipline-4.6.2
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- zipline
- zipline.tests.zipline

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- zipline
:grey_question: 1 package not supported on this runner:

- zipline.tests.zipline

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
