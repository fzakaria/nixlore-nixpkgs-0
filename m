From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] radicle-node{,-unstable}: 1.10.2 -> 1.10.3
Date: Tue, 08 Sep 2026 18:35:28 +0000
Message-ID: <561331.c5590004318@nixpkgs.nixlore.dev>
In-Reply-To: <561331@nixpkgs.nixlore.dev>
References: <561331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561331#issuecomment-5590004318
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`1acf00f`](https://github.com/Defelo/nixpkgs-review-gha/commit/1acf00fad45157765695c7fbdeb5f7151ae42b92))

Command: `nixpkgs-review pr 561331 -a radicle-node.tests -a radicle-node-unstable.tests`
Commit: [`54086010e786bd2e6ce665dbf1fb931964c4b7f2`](https://github.com/NixOS/nixpkgs/commit/54086010e786bd2e6ce665dbf1fb931964c4b7f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54086010e786bd2e6ce665dbf1fb931964c4b7f2..pull/561331/head))
Merge: [`5719bd77c8f6c8a76ca13df5de7abc3cdfe9ecb5`](https://github.com/NixOS/nixpkgs/commit/5719bd77c8f6c8a76ca13df5de7abc3cdfe9ecb5)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/34256942863/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nlqbp82bcpx6pij8vxiy45n0gn7dj4yr-vm-test-run-radicle \
  /nix/store/78nzp14rnszcyq9mif50ayl5gys8wrfr-radicle-node-basic-test \
  /nix/store/gcq6gmmmnvzjn9k37vpixbkpya5li8nw-radicle-ci-broker-0.32.1 \
  /nix/store/6b8cpcdsqna8vms3fr2hwf4msav1p521-radicle-desktop-0.15.0 \
  /nix/store/5m18bznnys8xhfigp6zwidxj25k4z294-radicle-node-1.10.3 \
  /nix/store/n55mrjc7fnv3by1m57n9bh65wbjhcb63-radicle-tui-0.7.0 \
  /nix/store/gaa1ni8bcifgyflpbq7qd4bglnrkzpv5-radicle-native-ci-0.14.0 \
  /nix/store/qhfhbrkiqj8kifcaa90crj9kgl02r0zq-radicle-job-0.6.0 \
  /nix/store/hsz2q26wl6iydhwz0wyhkp1w4hghki9a-vm-test-run-radicle-ci-broker
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xzjbzv9vnmgqwkpq37vd46i3z3a1nzg7-radicle-desktop-0.15.0 \
  /nix/store/qd4bd6wqb8p6iz7xxpmblz05llx170g1-radicle-ci-broker-0.32.1 \
  /nix/store/912zrfq6v6yrb6gpkqnar1rsd023g1ka-radicle-tui-0.7.0 \
  /nix/store/qfxhy2qaqgwl0b2f7ckcjz1ycxd36s7z-radicle-node-1.10.3 \
  /nix/store/bvvys5rz6md21yz2dry3awz9sxbpmb7c-radicle-native-ci-0.14.0 \
  /nix/store/9w0ysr0qgpjj5g859ihy6wgjh9x4v63r-radicle-node-basic-test \
  /nix/store/svxd0kvgnjjb8b4p635bn36wv0bxashp-radicle-job-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fxdkmbsimmmda41rq95z3m912hmih2zi-radicle-ci-broker-0.32.1 \
  /nix/store/c93nsw271wa5n4kvbxn0h8i00jlfklga-radicle-native-ci-0.14.0 \
  /nix/store/0599fmk95ri3x71k7hnbjmic7m4dvi34-radicle-node-1.10.3 \
  /nix/store/236999728vvz4a0hfkccbphsyp1agihg-radicle-job-0.6.0 \
  /nix/store/r5hvchcsgg482zkmfi42zj8ils8hclc7-radicle-tui-0.7.0 \
  /nix/store/9paag35z66ss9wqpjrcqs6nnxw5wbp5a-radicle-node-basic-test \
  /nix/store/a1kal47qf0khkhadny68swszsp01dnm2-radicle-desktop-0.15.0
```
---
### `x86_64-linux`
:white_check_mark: 9 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
- radicle-tui

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui
:grey_question: 2 packages not supported on this runner:

- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 7 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui
:grey_question: 2 packages not supported on this runner:

- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
