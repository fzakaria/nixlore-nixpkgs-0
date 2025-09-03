From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-node: 1.3.0 -> 1.4.0
Date: Wed, 03 Sep 2025 13:48:17 +0000
Message-ID: <439851.c3249337732@nixpkgs.nixlore.dev>
In-Reply-To: <439851@nixpkgs.nixlore.dev>
References: <439851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439851#issuecomment-3249337732
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439851 -a radicle-node.tests`
Commit: [`f507e80eb2cb5c06ea9a511a780e2a4393c723d0`](https://github.com/NixOS/nixpkgs/commit/f507e80eb2cb5c06ea9a511a780e2a4393c723d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f507e80eb2cb5c06ea9a511a780e2a4393c723d0..pull/439851/head))
Merge: [`3effcd62353e1e9801c4d87c1901040ad9e1352e`](https://github.com/NixOS/nixpkgs/commit/3effcd62353e1e9801c4d87c1901040ad9e1352e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17434416263

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439851-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h5vsmiriwf2iqs9sv41fd1ydyyj4dmaj-radicle-node-1.4.0 \
  /nix/store/assv7p9gf93bs13fkm9l804f9cr99rid-radicle-node-1.4.0-basic-test \
  /nix/store/5b5bylqmbyih6dhkqqvvacxcn1xalfac-config.json \
  /nix/store/0a27h4vn9qksc5md8bi05ixzsyhr9vwn-config.json \
  /nix/store/k7bkciyq7sz44jnfz1c2s2zgc2c90lbh-vm-test-run-radicle \
  /nix/store/2aniaikqav11i2127nxab3776w85fq02-radicle-tui-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439851-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bf4qn94j4nygnjm7zwsb0wmywwrrv5x8-radicle-node-1.4.0 \
  /nix/store/yy63pf3z5di6rb61vgfpimdpqjig5pxg-radicle-node-1.4.0-basic-test \
  /nix/store/cdr03a2xpfg1y3as7li0qkgb2f1kih5v-config.json \
  /nix/store/bdfcl2fq4a7gyaqk0kd2z4k9fyvkgxs0-config.json \
  /nix/store/3y5dydwy9rb29zwikhwrw3iw1922vr8s-radicle-tui-0.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439851-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7bp2c1k0bhlcikqz4fza39qv6f4v1wgl-radicle-node-1.4.0 \
  /nix/store/n9h1qn4g6w89swb9arnprf2r1hvhijd9-radicle-node-1.4.0-basic-test \
  /nix/store/i9mhag2a18r5qbjxnzhbm6hzjkv9lrav-config.json \
  /nix/store/nc9z1rs8v22cwa4fh2wji78ly8l1dddg-radicle-tui-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439851-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/82p27yw62dv3n2jircfkkhs5vqdm97ws-radicle-node-1.4.0 \
  /nix/store/x5wd10hbjmxcf4679g4m87ndfvwrnh5f-radicle-node-1.4.0-basic-test \
  /nix/store/5nvapzsxm3ildak85z19j3lh73k5wawz-config.json \
  /nix/store/cgc5zmwf19xq4nlqkv1laxk32idccja1-radicle-tui-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-node.tests.nixos-build.checkConfig-success
- radicle-node.tests.nixos-run
- radicle-tui

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-node.tests.nixos-build.checkConfig-success
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package still failing to build (also failed on master):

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

  :x: 1 package still failing to build (also failed on master):

- radicle-node.tests.nixos-build.checkConfig-success

  :white_check_mark: 4 packages built:

- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run
