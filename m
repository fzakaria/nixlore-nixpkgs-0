From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] radicle-ci-broker: 0.31.0 -> 0.32.1
Date: Mon, 07 Sep 2026 19:01:08 +0000
Message-ID: <560984.c5574684429@nixpkgs.nixlore.dev>
In-Reply-To: <560984@nixpkgs.nixlore.dev>
References: <560984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560984#issuecomment-5574684429
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`1acf00f`](https://github.com/Defelo/nixpkgs-review-gha/commit/1acf00fad45157765695c7fbdeb5f7151ae42b92))

Command: `nixpkgs-review pr 560984 -a radicle-ci-broker.tests`
Commit: [`1887ca35248c3488c8b0f51b58422c94bcd1bc2e`](https://github.com/NixOS/nixpkgs/commit/1887ca35248c3488c8b0f51b58422c94bcd1bc2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1887ca35248c3488c8b0f51b58422c94bcd1bc2e..pull/560984/head))
Merge: [`8e64dc5e23969bdc4c1aa99b1918e205d6c3417d`](https://github.com/NixOS/nixpkgs/commit/8e64dc5e23969bdc4c1aa99b1918e205d6c3417d)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/34153012746/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j8p67c0xn0h18clsvm9fbsgcgl49snvl-radicle-ci-broker-0.32.1 \
  /nix/store/wd4ikh4gg4wlsawkjqyhrc5hkhdrmckq-vm-test-run-radicle-ci-broker
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q4pl7xjviwamj5slxihbb3zl48n7b8p8-radicle-ci-broker-0.32.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d4qdzzclbhq3c3hy06410r49rsz4z0kf-radicle-ci-broker-0.32.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-ci-broker.tests.radicle-ci-broker

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-ci-broker
:grey_question: 1 package not supported on this runner:

- radicle-ci-broker.tests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-ci-broker
:grey_question: 1 package not supported on this runner:

- radicle-ci-broker.tests.radicle-ci-broker
