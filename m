From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] zipline: 4.6.1 -> 4.6.2
Date: Thu, 04 Jun 2026 17:40:47 +0000
Message-ID: <528040.c4624689131@nixpkgs.nixlore.dev>
In-Reply-To: <528040@nixpkgs.nixlore.dev>
References: <528040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528040#issuecomment-4624689131
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b07a2d0`](https://github.com/Defelo/nixpkgs-review-gha/commit/b07a2d052477873fbd4204d79ea50825fc500018))

Command: `nixpkgs-review pr 528040 -a zipline.tests`
Commit: [`c61baa7a41c43a51d24f1d53d0ea0c1b2b1f320f`](https://github.com/NixOS/nixpkgs/commit/c61baa7a41c43a51d24f1d53d0ea0c1b2b1f320f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c61baa7a41c43a51d24f1d53d0ea0c1b2b1f320f..pull/528040/head))
Merge: [`34ece63af477e93dc9f3fb9d8bf54920b5289ac8`](https://github.com/NixOS/nixpkgs/commit/34ece63af477e93dc9f3fb9d8bf54920b5289ac8)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26968814812

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/08kilsr2qlm0wr6dpv8mviarzdsly8ra-vm-test-run-zipline \
  /nix/store/rbsa2vscz8cxmw0q1fgjwjjsic554x26-zipline-4.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7hr30x8pvakcfylxzj91972yfy6kgc9l-zipline-4.6.2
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
