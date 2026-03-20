From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] radicle-node{,-unstable}: 1.7.0 -> 1.7.1
Date: Fri, 20 Mar 2026 00:02:49 +0000
Message-ID: <501449.c4094496024@nixpkgs.nixlore.dev>
In-Reply-To: <501449@nixpkgs.nixlore.dev>
References: <501449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501449#issuecomment-4094496024
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501449 -a nixosTests.radicle-ci-broker -a radicle-node.tests -a radicle-node-unstable.tests`
Commit: [`8c05a19470c9d418fe51d7631b52e0cb3a62fd5e`](https://github.com/NixOS/nixpkgs/commit/8c05a19470c9d418fe51d7631b52e0cb3a62fd5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c05a19470c9d418fe51d7631b52e0cb3a62fd5e..pull/501449/head))
Merge: [`b495dccbfad663471ffa37fb194e495e646712cc`](https://github.com/NixOS/nixpkgs/commit/b495dccbfad663471ffa37fb194e495e646712cc)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23320637336

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501449-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z499y6hnig2frmhfb7wy95z7sw4cqyd5-vm-test-run-radicle-ci-broker \
  /nix/store/y1czvfzfmwp336sq71agmzqmn12a14k6-radicle-ci-broker-0.26.0 \
  /nix/store/r3vi4bkd977ynwpq3qlvf5i57xh3iw7w-radicle-desktop-0.8.0 \
  /nix/store/7x3iandq8gndhd4p4m90mngrw1gjzhhq-radicle-job-0.5.1 \
  /nix/store/2vffyzr56m25r71aki98vvqrz1p56s5y-radicle-native-ci-0.13.0 \
  /nix/store/9s05zkxx36kxvzhmzna1gryaak39s99x-radicle-node-1.7.1 \
  /nix/store/ilhg2fn31xryvgz0bfdmd34bw6p8fbrv-radicle-node-basic-test \
  /nix/store/mdcf08400ry0d5hgw8xrzs6wmcj5vym4-vm-test-run-radicle \
  /nix/store/17l3g7yccs3pyjxb1m71x4ybw8rsf988-radicle-tui-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501449-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qnk84v479kfq4v3a70lgpagxjcq5lldr-radicle-ci-broker-0.26.0 \
  /nix/store/a9s8l5iw5w81ijxsdyb463axlkv6hah8-radicle-desktop-0.8.0 \
  /nix/store/k5r2smlmny9174q3765zi547syc8cvh8-radicle-job-0.5.1 \
  /nix/store/qdl25zibnaqfp2hvanc6hzzpjiwrwsrx-radicle-native-ci-0.13.0 \
  /nix/store/bxi0nx02dhvyib9wa0h005ilx89vxaim-radicle-node-1.7.1 \
  /nix/store/jh0zqgri4yd5pz3skj9yb56hk75grzji-radicle-node-basic-test \
  /nix/store/498zacrr61znf3clm8knr2p16xnsdw0l-radicle-tui-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501449-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c66zsy9lbk6fpnqy80cligvfkbscdkhq-radicle-ci-broker-0.26.0 \
  /nix/store/6823hgkvw2vwmnp9jhd7jslicly9s9rj-radicle-job-0.5.1 \
  /nix/store/a7rdrkwgbsl8yh22rf97f1jnkxn71snw-radicle-native-ci-0.13.0 \
  /nix/store/189n8233473xqziz5niy7bzaij6d98dv-radicle-node-1.7.1 \
  /nix/store/j8d66j9jh1gnnnpr70vi2a2q1i58qlhl-radicle-node-basic-test \
  /nix/store/scr8khxzdqi1n0z141ai0rspdnz9gbjr-radicle-tui-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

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

- nixosTests.radicle-ci-broker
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

  :grey_question: 2 packages not supported by the current system:

- nixosTests.radicle-ci-broker
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
