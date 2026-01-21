From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-node: 1.6.0 -> 1.6.1
Date: Wed, 21 Jan 2026 16:09:39 +0000
Message-ID: <482302.c3779238729@nixpkgs.nixlore.dev>
In-Reply-To: <482302@nixpkgs.nixlore.dev>
References: <482302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482302#issuecomment-3779238729
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482302 -a radicle-node.tests`
Commit: [`fe9b00a608cbe0dca5f18ab146eeb4ea826a69f0`](https://github.com/NixOS/nixpkgs/commit/fe9b00a608cbe0dca5f18ab146eeb4ea826a69f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe9b00a608cbe0dca5f18ab146eeb4ea826a69f0..pull/482302/head))
Merge: [`7345c08cc78975aac5caa1d593955f9ed3ca219d`](https://github.com/NixOS/nixpkgs/commit/7345c08cc78975aac5caa1d593955f9ed3ca219d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21213762153

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482302-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1fk4307wrk7km6n83arw4r5i1w91djc8-radicle-ci-broker-0.25.0 \
  /nix/store/f4d0zf8zh30v03y0g6b4dab359jzap3w-radicle-desktop-0.8.0 \
  /nix/store/xfq7w39ygbaagh0pz01yrwgx7x533wwq-radicle-job-0.4.0 \
  /nix/store/1hn8abyq0v8wghwvyd1kd2b9s0l8zkdn-radicle-native-ci-0.12.0 \
  /nix/store/dg2a4zw49sw22csd6rl1iv9llfl13ln1-radicle-node-1.6.1 \
  /nix/store/q2kb2x16vgb6w1mv42yxif842m6h7f8q-radicle-node-basic-test \
  /nix/store/d5bzns29hjimij58iff8mw4sk0878kzb-vm-test-run-radicle \
  /nix/store/kk9qr3vpahirrh0mr15ch97xfxpfiphz-radicle-tui-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482302-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j91gz1x5h4wfhqdqjrjcp0jza04v5hv6-radicle-ci-broker-0.25.0 \
  /nix/store/v17v6l1jlsmgg7rm7wal7syn33cdnfby-radicle-desktop-0.8.0 \
  /nix/store/bf401qnljxrpyswryqar7ih38w6w6av8-radicle-job-0.4.0 \
  /nix/store/mrm8jllb2hk7i1plj48k8xzl7qmppawx-radicle-native-ci-0.12.0 \
  /nix/store/9fi7armzli8sfbhba0bghjvqaa2rrvpx-radicle-node-1.6.1 \
  /nix/store/fnkf9v020kz3fwmhahynfcl4fmfwmr2i-radicle-node-basic-test \
  /nix/store/i5a5wnwaqhwfrpl74yf57l3skzyvyhl8-radicle-tui-0.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482302-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qsl7g3rmncna38vbc9xk8d92dwqfpc5g-radicle-ci-broker-0.25.0 \
  /nix/store/bks3mfppaxsm8m71hkv43zrvcikdpf2k-radicle-job-0.4.0 \
  /nix/store/6f6cfv68yh4hyircx321qhhz3pafz113-radicle-native-ci-0.12.0 \
  /nix/store/51kyqq5mx51q8p2nmdr84z1bld17kmiv-radicle-node-1.6.1 \
  /nix/store/nvqxcp5svzmj47wp6l44gfyy9ayfrvmx-radicle-node-basic-test \
  /nix/store/34va49ak2hs4karvq9p9r1rn2v1x11sh-radicle-tui-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482302-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xab6pgxjifb4kf2kx89g147l7dvarkxr-radicle-ci-broker-0.25.0 \
  /nix/store/3p4h8xn8dyf4086dd17p00rkglv09825-radicle-job-0.4.0 \
  /nix/store/gvs4qavd3v2j9hdrchnicw0rzp0klr2k-radicle-native-ci-0.12.0 \
  /nix/store/fy2ln5widwv75nsjckf91fgjda40m7p8-radicle-node-1.6.1 \
  /nix/store/0y9b23y879km97wwsvs5wix0a2xa0i05-radicle-node-basic-test \
  /nix/store/zj4fcss74f0ig8dayslppnl57zzl0rq9-radicle-tui-0.6.0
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
