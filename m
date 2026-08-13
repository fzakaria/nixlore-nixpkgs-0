From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] radicle-node{,-unstable}: 1.10.0 -> 1.10.1
Date: Thu, 13 Aug 2026 01:03:06 +0000
Message-ID: <552066.c5274658606@nixpkgs.nixlore.dev>
In-Reply-To: <552066@nixpkgs.nixlore.dev>
References: <552066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552066#issuecomment-5274658606
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`137d82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/137d82d448d414471076136a1b023117b7330f17))

Command: `nixpkgs-review pr 552066 -a radicle-node.tests -a radicle-node-unstable.tests`
Commit: [`e09f7bebe03e48de096006f6e793f37e2905425f`](https://github.com/NixOS/nixpkgs/commit/e09f7bebe03e48de096006f6e793f37e2905425f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e09f7bebe03e48de096006f6e793f37e2905425f..pull/552066/head))
Merge: [`af32d12f6a208c3c7c6316dc721ad9c7d148574d`](https://github.com/NixOS/nixpkgs/commit/af32d12f6a208c3c7c6316dc721ad9c7d148574d)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/31652025097/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w5dm4kp8rjfnphi3ajp53j428903j4md-radicle-ci-broker-0.31.0 \
  /nix/store/83d5kj4jkbyqg4viadp5zlzmk5h63hia-radicle-node-basic-test \
  /nix/store/fl08zx1qfrdy69g6idbx7lns5j9wrxn2-radicle-tui-0.7.0 \
  /nix/store/10sbks5n3my46mpv79skslfpd3lqiyvg-vm-test-run-radicle-ci-broker \
  /nix/store/8qvfja28pqjr12j78ibh83zb2wi77dbx-radicle-job-0.6.0 \
  /nix/store/i815zs0gghx3mvmdmwwf24gvc67qbss8-radicle-native-ci-0.14.0 \
  /nix/store/xbic712yi6kh1dzr6sa47d2rhld26g59-radicle-desktop-0.14.0 \
  /nix/store/paqgxadla9p3q6z8b9zx4c2c35i5dq4h-vm-test-run-radicle \
  /nix/store/qrcms4xp1b7mza51wv2j7ks1f2s9amqb-radicle-node-1.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/175r7l5y1jdw8mszplpnw980cncrpwby-radicle-node-basic-test \
  /nix/store/rx8ckpaxfrr82rz0ja9ws9xaknmfqgq8-radicle-job-0.6.0 \
  /nix/store/kpl0khr1hddi4rvsjgv4sxls79ck4ax5-radicle-node-1.10.1 \
  /nix/store/jly5y93mjhprkjbm1ws1mmz4p2hk98m8-radicle-native-ci-0.14.0 \
  /nix/store/590f8mh83pv3pcy6ihr2969smlzh0xxk-radicle-desktop-0.14.0 \
  /nix/store/ifcfqh14yvjwsv5vw24dqm64b4hws1rs-radicle-tui-0.7.0 \
  /nix/store/59vy733r6752cvyxb444q2b2iyp612yf-radicle-ci-broker-0.31.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zyd9985p5nvcmpxaljaxx1r254xgyqbh-radicle-ci-broker-0.31.0 \
  /nix/store/4k86iid8dzy36v6x57047ps4jmk8nmac-radicle-native-ci-0.14.0 \
  /nix/store/xiy1hj53ibh8xc1l432lynfrj6cqjrjg-radicle-node-1.10.1 \
  /nix/store/0vmphkahil244g2d7d18agwpicn8kwsh-radicle-job-0.6.0 \
  /nix/store/r8g6j41724x062w7b0cvkkgiz0p2d1rs-radicle-tui-0.7.0 \
  /nix/store/zwk3pdgd1awg2bv702dswjk1ma7rffvn-radicle-node-basic-test \
  /nix/store/zy19bfd57m63873q6n6zdi35dr1g5mzw-radicle-desktop-0.14.0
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
