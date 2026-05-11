From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-node-unstable: 1.9.0-rc.1 -> 1.9.0-rc.3
Date: Mon, 11 May 2026 15:54:48 +0000
Message-ID: <517645.c4422356043@nixpkgs.nixlore.dev>
In-Reply-To: <517645@nixpkgs.nixlore.dev>
References: <517645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517645#issuecomment-4422356043
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517645 -a radicle-node-unstable.tests`
Commit: [`103bc7b1789a6ef0509fdb4a3934d78e5d85019a`](https://github.com/NixOS/nixpkgs/commit/103bc7b1789a6ef0509fdb4a3934d78e5d85019a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/103bc7b1789a6ef0509fdb4a3934d78e5d85019a..pull/517645/head))
Merge: [`02416a8ba6276d3716cc76b6de2722d50022d6bb`](https://github.com/NixOS/nixpkgs/commit/02416a8ba6276d3716cc76b6de2722d50022d6bb)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/25671825224

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517645-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h8bxq0crc5n9k73dp17xi5jl98yb2xb8-radicle-node-1.9.0-rc.3 \
  /nix/store/3kxs7xppcmm9jkl79c29bxrqvrzf5pwi-radicle-node-basic-test \
  /nix/store/w4dv32rc81p807y75ksy0nmbqmybh1kd-vm-test-run-radicle-ci-broker \
  /nix/store/yr96wf67j37zh9ah2hfk74lc9avgyy5f-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517645-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hhyzrsi8zq4lraqfj79v5kxxsd7d1k1a-radicle-node-1.9.0-rc.3 \
  /nix/store/fni8dwnswaq8xdzffrym7cfm8iz2wqay-radicle-node-basic-test
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517645-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gi5ys792z6v0yw33fa900a9xqn4j5g0m-radicle-node-1.9.0-rc.3 \
  /nix/store/39vynaa62d943sywdkd03wkdwi7dwqzl-radicle-node-basic-test
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic
- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic

  :grey_question: 2 packages not supported by the current system:

- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic

  :grey_question: 2 packages not supported by the current system:

- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run
