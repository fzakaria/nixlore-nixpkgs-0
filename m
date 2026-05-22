From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] radicle-node{,-unstable}: 1.9.0 -> 1.9.1
Date: Fri, 22 May 2026 11:03:29 +0000
Message-ID: <522968.c4518085585@nixpkgs.nixlore.dev>
In-Reply-To: <522968@nixpkgs.nixlore.dev>
References: <522968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522968#issuecomment-4518085585
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522968 -a nixosTests.radicle-ci-broker -a radicle-node.tests -a radicle-node-unstable.tests`
Commit: [`410551ebf2a0d960399ce4add1edb983dd91905a`](https://github.com/NixOS/nixpkgs/commit/410551ebf2a0d960399ce4add1edb983dd91905a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/410551ebf2a0d960399ce4add1edb983dd91905a..pull/522968/head))
Merge: [`8711c5f8fb783ab643af25b73efbde60fca1d652`](https://github.com/NixOS/nixpkgs/commit/8711c5f8fb783ab643af25b73efbde60fca1d652)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26279963580

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522968-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z86b4qa4gxzz1w57almxv5hv0aj2cran-vm-test-run-radicle-ci-broker \
  /nix/store/q7vqc7zkayk837a3ii7iqzim95qmki4v-radicle-ci-broker-0.28.0 \
  /nix/store/09hra3dmjnw59prppx9vkv62cb2g46yy-radicle-desktop-0.10.0 \
  /nix/store/wmznczncb31d1b8rx9g0jf06a1q1n6hf-radicle-job-0.6.0 \
  /nix/store/p7yxqfgvwlgm0mzp41nsdp77yb993vdw-radicle-native-ci-0.14.0 \
  /nix/store/pzplmbsw5i0l1gzni33nxk6dwp50jwkq-radicle-node-1.9.1 \
  /nix/store/mps3rj5qgxfskzczkx5c7bi89mbfz3qh-radicle-node-basic-test \
  /nix/store/42wgwy15mhivwsnqh4n6xg866b42zl5k-vm-test-run-radicle \
  /nix/store/k9dk639ld63vs91dx3lg02ysby9i3pdg-radicle-tui-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522968-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lf6alwbk7y9fcg2baa5m00923qay26fi-radicle-ci-broker-0.28.0 \
  /nix/store/cinn3fwcykcmra0qylmwclqq444v5qck-radicle-desktop-0.10.0 \
  /nix/store/4zvsqh3yvbgnwqphz1224vdsy1dvwq1w-radicle-job-0.6.0 \
  /nix/store/3qm741rx96psagk50lfzi2c52j0n2i4y-radicle-native-ci-0.14.0 \
  /nix/store/5lqd50c88zgpnj1f3f5h37h3ajr7l53f-radicle-node-1.9.1 \
  /nix/store/vxb91vn64db3a1m3ahqzrkcw9nhnihva-radicle-node-basic-test \
  /nix/store/927p3iw032rkyq3rk9vpirpd16nfnl2a-radicle-tui-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522968-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vkb5g03m01hpfq7sagb45v750w2zgwr1-radicle-ci-broker-0.28.0 \
  /nix/store/4fq6pd8pzpas235vdch05sx2qd20jpvl-radicle-job-0.6.0 \
  /nix/store/sgja2z333rqxsk546isa7ds3w92jnwgd-radicle-native-ci-0.14.0 \
  /nix/store/ysbkyyz2zmdb09c2ka638biz1d2n2x8q-radicle-node-1.9.1 \
  /nix/store/l22mk4r5bph1yvsf11vzhq4r8livz8sr-radicle-node-basic-test \
  /nix/store/rmj8glx50bgf0rz25wmyljir1krx65ng-radicle-tui-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker (radicle-node-unstable.tests.ci-broker, radicle-node.tests.ci-broker)

  :white_check_mark: 8 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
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

  :grey_question: 2 packages not supported by the current system:

- nixosTests.radicle-ci-broker (radicle-node-unstable.tests.ci-broker, radicle-node.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- radicle-ci-broker
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui

  :grey_question: 3 packages not supported by the current system:

- nixosTests.radicle-ci-broker
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
