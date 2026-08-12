From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-node{,-unstable}: 1.10.0 -> 1.10.1
Date: Wed, 12 Aug 2026 23:14:35 +0000
Message-ID: <552046.c5273896092@nixpkgs.nixlore.dev>
In-Reply-To: <552046@nixpkgs.nixlore.dev>
References: <552046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552046#issuecomment-5273896092
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`137d82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/137d82d448d414471076136a1b023117b7330f17))

Command: `nixpkgs-review pr 552046 -a radicle-node.tests -a radicle-node-unstable.tests`
Commit: [`b5c455162761ac7b06bf7aace39b7b888f58402f`](https://github.com/NixOS/nixpkgs/commit/b5c455162761ac7b06bf7aace39b7b888f58402f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5c455162761ac7b06bf7aace39b7b888f58402f..pull/552046/head))
Merge: [`e5b218fc221dbf8602b077f5dbcba27af364504f`](https://github.com/NixOS/nixpkgs/commit/e5b218fc221dbf8602b077f5dbcba27af364504f)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/31644745195/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/96my187hl6gxadgyjgp1vxqr4gi9lf4v-radicle-ci-broker-0.31.0 \
  /nix/store/ca6gndx3r8bmicahaya70868lz6l8y7k-radicle-node-basic-test \
  /nix/store/v9p1dh5ad8849agzskv9d3icrj8w6z8d-radicle-tui-0.7.0 \
  /nix/store/0fg78afiv0nnfapkdgp0fix5pg4z0sfv-vm-test-run-radicle-ci-broker \
  /nix/store/ap7565fvmhlx4z60kmvbw1w8ihxifcwj-radicle-job-0.6.0 \
  /nix/store/f7dvr1wyvc584jyd4nfc4nbnwjkqdpcx-radicle-native-ci-0.14.0 \
  /nix/store/jjwz8g1hmaqq4kp1h51vhbah7xfca9bx-radicle-desktop-0.14.0 \
  /nix/store/ln6c6w2ia1bj4fbgm52zc7api9ygvvw0-vm-test-run-radicle \
  /nix/store/v3p6wp8fhjvf2d5759018zqpa3hvijn1-radicle-node-1.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/05v3yd20ya3wy6ka0xbcwwnv1bpwf8y0-radicle-node-basic-test \
  /nix/store/3dqp9w9fkmsg6xssmyc8lh8xbaxrbrl5-radicle-job-0.6.0 \
  /nix/store/cx2ifchs9vl4n90vszxg5x9rxnz76843-radicle-node-1.10.1 \
  /nix/store/w7si8g3qly17fjs2a5j6jnqsqc3032yb-radicle-native-ci-0.14.0 \
  /nix/store/896riwlc41nd5lmjqizv3inj8py44jwz-radicle-desktop-0.14.0 \
  /nix/store/xj60lvnhkagwgwsig3gw2hyakpaxqrrs-radicle-tui-0.7.0 \
  /nix/store/2p5s0m31ms452fy284blprccdn1xkljd-radicle-ci-broker-0.31.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x65m02sdygca479izzz07s2c2b2x7iaf-radicle-ci-broker-0.31.0 \
  /nix/store/hkch3jdg8zh9my48r968cjkmm5qsqprs-radicle-native-ci-0.14.0 \
  /nix/store/z8nhwfdzyfsm56089570gmzp4sdjwlc5-radicle-node-1.10.1 \
  /nix/store/gnsj6hcd4fkk51xrqm52rnqy2xfkyvy4-radicle-job-0.6.0 \
  /nix/store/lr5kr9jdr2512i2sg9mg28v4bcy2ia03-radicle-tui-0.7.0 \
  /nix/store/zy1c8g6m878xrl9lpigyfxw898aqksqn-radicle-node-basic-test \
  /nix/store/m5v9b2rcp08mzbvmffvw3hb2v05f4x7b-radicle-desktop-0.14.0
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
