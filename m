From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-node-unstable: 1.8.0-rc.2 -> 1.8.0-rc.3
Date: Thu, 26 Mar 2026 11:15:55 +0000
Message-ID: <503706.c4133737896@nixpkgs.nixlore.dev>
In-Reply-To: <503706@nixpkgs.nixlore.dev>
References: <503706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503706#issuecomment-4133737896
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503706 -a radicle-node-unstable.tests`
Commit: [`899939e1a97019df4c9724e556fc565fc79015da`](https://github.com/NixOS/nixpkgs/commit/899939e1a97019df4c9724e556fc565fc79015da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/899939e1a97019df4c9724e556fc565fc79015da..pull/503706/head))
Merge: [`cf75e2d636cecf40e9f2abed9d3c1fbc50f614f6`](https://github.com/NixOS/nixpkgs/commit/cf75e2d636cecf40e9f2abed9d3c1fbc50f614f6)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23590620663

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503706-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2rh065pynzhczr6h1nsk3lqzd5wb6mhb-radicle-node-1.8.0-rc.3 \
  /nix/store/4szf2q0n623yznjqv6sbwdi8nkvnm16s-radicle-node-basic-test \
  /nix/store/3wjih2q56dnj13aarl0b1vf5adgmhgf8-vm-test-run-radicle-ci-broker \
  /nix/store/8nsj5ka6jzyl2ixwj48rqcpg3q5hr20i-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503706-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0nz92437mbr59cvvx1135c8ai3hpdy9b-radicle-node-1.8.0-rc.3 \
  /nix/store/jhb29dm9p8zwdcdwlcf2d23b7h5girsf-radicle-node-basic-test
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503706-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d48j3q02bsjhs1k7i9pv3b5r0bqnjky2-radicle-node-1.8.0-rc.3 \
  /nix/store/shy5c3pdh72bvnb7hy97wry75x2877n8-radicle-node-basic-test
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
