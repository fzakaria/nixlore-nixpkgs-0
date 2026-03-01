From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] radicle-node-unstable: init at 1.7.0-rc.1
Date: Sun, 01 Mar 2026 17:11:11 +0000
Message-ID: <495548.c3980539576@nixpkgs.nixlore.dev>
In-Reply-To: <495548@nixpkgs.nixlore.dev>
References: <495548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495548#issuecomment-3980539576
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495548 -a radicle-node-unstable.tests`
Commit: [`752585ef32b5a45223bfcd698c54408004389e83`](https://github.com/NixOS/nixpkgs/commit/752585ef32b5a45223bfcd698c54408004389e83) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/752585ef32b5a45223bfcd698c54408004389e83..pull/495548/head))
Merge: [`fad911edc3637a5935907b1d1e3cca3547df956d`](https://github.com/NixOS/nixpkgs/commit/fad911edc3637a5935907b1d1e3cca3547df956d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22547966577

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495548-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r3hsdincfwwvzrx0jj3zb1cr8pdhrrfl-radicle-node-1.7.0-rc.1 \
  /nix/store/3igax310f9q5hm7gisny260ab7a096bw-radicle-node-basic-test \
  /nix/store/za4iy8lcrj96mnahry3h7qmq753bdvm3-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495548-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y8mkc561q0mlssp0yj9l8sirmp7l4mcl-radicle-node-1.7.0-rc.1 \
  /nix/store/vj3sji4xh37rj2hcalx723ifaa0565cq-radicle-node-basic-test
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-495548-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rhvyhnp00sc78srqwpv0haz95csl4dkp-radicle-node-1.7.0-rc.1 \
  /nix/store/rv93a0n5yj01r1dgzq49skh5s4lp9lbf-radicle-node-basic-test
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic
- radicle-node-unstable.tests.nixos-run

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic

  :grey_question: 1 package not supported by the current system:

- radicle-node-unstable.tests.nixos-run

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic

  :grey_question: 1 package not supported by the current system:

- radicle-node-unstable.tests.nixos-run
