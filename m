From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] radicle-node: 1.4.0 -> 1.5.0
Date: Tue, 30 Sep 2025 14:01:49 +0000
Message-ID: <447476.c3352338605@nixpkgs.nixlore.dev>
In-Reply-To: <447476@nixpkgs.nixlore.dev>
References: <447476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447476#issuecomment-3352338605
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447476 -a radicle-node.tests`
Commit: [`a10354e6ce422f7506de8600272b3513ba544cde`](https://github.com/NixOS/nixpkgs/commit/a10354e6ce422f7506de8600272b3513ba544cde) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a10354e6ce422f7506de8600272b3513ba544cde..pull/447476/head))
Merge: [`defe423e744bb628b11e2764a9ea0aa5085720e8`](https://github.com/NixOS/nixpkgs/commit/defe423e744bb628b11e2764a9ea0aa5085720e8)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18130928642

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447476-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rrq62xa3gzjrwzaqj21dpsk345fayd9k-radicle-desktop-0.8.0 \
  /nix/store/bva4aj09b8mh4pb5g0f26swr7aww3vxs-radicle-node-1.5.0 \
  /nix/store/j1apbkakpdcrky4pwl3vl966z83khljr-radicle-node-1.5.0-basic-test \
  /nix/store/mqjjlbprb7js6ax4gldcv2rwljqhhyar-config.json \
  /nix/store/kd6x6iv88j2nssy451zw4wkpzx1rykay-config.json \
  /nix/store/2r79aahwmf47m6jkjx7iyr85sp56zimh-vm-test-run-radicle \
  /nix/store/ydqnac95lbqlzn59a7xvfb1i23gmx0mc-radicle-tui-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447476-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fpl71kwpi6761jkj7wlp6fh7xh23drvy-radicle-desktop-0.8.0 \
  /nix/store/6j4mn6axmb2qanhrnr509wahyq4kpd7d-radicle-node-1.5.0 \
  /nix/store/a301a13vhgkqijpmmcfrpmjyx4icwgr5-radicle-node-1.5.0-basic-test \
  /nix/store/aa90p8adh64ly25m6r4fqs8psx83w74p-config.json \
  /nix/store/r2h8aycnrcgbv1qibybnfgg0mgb4f73i-config.json \
  /nix/store/h4rsffbpippkkl190ik6w3xnm3nragbj-radicle-tui-0.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447476-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/skxgchx29gfyiyn2wl9kybrr4myxqk7m-radicle-node-1.5.0 \
  /nix/store/syy8bq34ilcjyv9indk51awamnc200hi-radicle-node-1.5.0-basic-test \
  /nix/store/qfbi54404dryx4ms75xkhisj9kf2wgzn-config.json \
  /nix/store/k16dij2r4x19dxrzb4zyqw7db89xlx0l-radicle-tui-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447476-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w88wznwbfqvd9p8hrziig8zjinrs15q9-radicle-node-1.5.0 \
  /nix/store/islyjkw01rys7skwrly5gizrsqi6swkn-radicle-node-1.5.0-basic-test \
  /nix/store/d8wmpm8fksg7pgmkzh32v2hla51w7cs0-config.json \
  /nix/store/9sr7mm7rm8d1i7084x61n5xxwij3kyg5-radicle-tui-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- radicle-desktop
- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-node.tests.nixos-build.checkConfig-success
- radicle-node.tests.nixos-run
- radicle-tui

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- radicle-desktop
- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-node.tests.nixos-build.checkConfig-success
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package still failing to build (also failed on release-25.05):

- radicle-node.tests.nixos-build.checkConfig-success

  :white_check_mark: 4 packages built:

- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package still failing to build (also failed on release-25.05):

- radicle-node.tests.nixos-build.checkConfig-success

  :white_check_mark: 4 packages built:

- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run
