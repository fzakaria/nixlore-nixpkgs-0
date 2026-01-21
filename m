From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] radicle-node: 1.6.0 -> 1.6.1
Date: Wed, 21 Jan 2026 18:59:32 +0000
Message-ID: <482358.c3780650700@nixpkgs.nixlore.dev>
In-Reply-To: <482358@nixpkgs.nixlore.dev>
References: <482358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482358#issuecomment-3780650700
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482358 -a radicle-node.tests`
Commit: [`307b847e825975761f07c4fa7913161e55abd578`](https://github.com/NixOS/nixpkgs/commit/307b847e825975761f07c4fa7913161e55abd578) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/307b847e825975761f07c4fa7913161e55abd578..pull/482358/head))
Merge: [`5ad0fe6df348b7ed581a2544fcd16b99a25f9764`](https://github.com/NixOS/nixpkgs/commit/5ad0fe6df348b7ed581a2544fcd16b99a25f9764)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21219325175

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482358-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0zajacn7idy0iy62bp1zg430mqqr0icz-radicle-ci-broker-0.25.0 \
  /nix/store/hm2fygyzvzm9dvga96qswf1zcm59iv93-radicle-desktop-0.8.0 \
  /nix/store/kcc1pipbs2yrcjgmc1jibvyv76cdj8q6-radicle-job-0.4.0 \
  /nix/store/cr03ld4s63rrxdxfwb350wwbc16xgbxl-radicle-native-ci-0.12.0 \
  /nix/store/czbmw4z0pirsk8i8x33rj5p415sr6mdd-radicle-node-1.6.1 \
  /nix/store/6am3y23069p2wd8xfwc44ifnzqz9wcm5-radicle-node-basic-test \
  /nix/store/lfxc0366frxyd40sa165kiwl8iqjbs9h-vm-test-run-radicle \
  /nix/store/bpq1z0s0gs31yhk5q8dagpmhhamcq0a8-radicle-tui-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482358-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0d0m03gygcm0ci6g4m5r00qjyhhm1r8d-radicle-ci-broker-0.25.0 \
  /nix/store/gvjp9pg57s551ik42x6gj830vci2jid8-radicle-desktop-0.8.0 \
  /nix/store/4zgkzga2az4lsgvfrm6j2ggl4p8vwdlq-radicle-job-0.4.0 \
  /nix/store/6j51lbn3ybnrkjzapjgvlrh7jhjaaf3b-radicle-native-ci-0.12.0 \
  /nix/store/qp5m536zndi0xh13i52a5r5416n8r65a-radicle-node-1.6.1 \
  /nix/store/jvlbbi5csi5iq48ffkxxws7a5kiq4i6w-radicle-node-basic-test \
  /nix/store/f0c0mvwhh368xwgcszm7wah7gzsr7msv-radicle-tui-0.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482358-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/119plj2g15hab5a6mwdqyw12hm0x1qms-radicle-ci-broker-0.25.0 \
  /nix/store/b3bl5ghagfdw60kah759p7dlvqcbykvs-radicle-job-0.4.0 \
  /nix/store/qhy07cvj1h0mll8fz5c14vkfmc3q5l26-radicle-native-ci-0.12.0 \
  /nix/store/br4ki8cw5fvg42wm88y3w2bn3b93a0s0-radicle-node-1.6.1 \
  /nix/store/5hz301vlk2y6d8xmxnr7ijhmvns000r1-radicle-node-basic-test \
  /nix/store/7a6yrnb7as4zbm6rchjw5dblxz5vkyhx-radicle-tui-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482358-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yqa7fylzq82rx1m4ln16gjw6vxzna64m-radicle-ci-broker-0.25.0 \
  /nix/store/aaaiaphilckwq758clki2bjkxjq9ll5m-radicle-job-0.4.0 \
  /nix/store/zz0929qf7bmzxgz34n2ayv6a0xzyjclj-radicle-native-ci-0.12.0 \
  /nix/store/2hgkhj378p2nw4s3k7p5kc67cflxc9ql-radicle-node-1.6.1 \
  /nix/store/10bvqfqq5jpgb60djpz00f2p0m5nw5lv-radicle-node-basic-test \
  /nix/store/m6gkva801bcjca388f7yyk8nhjh8njgp-radicle-tui-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-run
- radicle-tui

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node
- radicle-node.tests.basic
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- radicle-ci-broker
- radicle-job
- radicle-native-ci
- radicle-node
- radicle-node.tests.basic
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- radicle-ci-broker
- radicle-job
- radicle-native-ci
- radicle-node
- radicle-node.tests.basic
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run
