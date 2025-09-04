From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] radicle-node: 1.3.0 -> 1.4.0
Date: Thu, 04 Sep 2025 12:52:21 +0000
Message-ID: <440138.c3253559686@nixpkgs.nixlore.dev>
In-Reply-To: <440138@nixpkgs.nixlore.dev>
References: <440138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440138#issuecomment-3253559686
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440138 -a radicle-node.tests`
Commit: [`b347e419d935df0c66b88eaf6bacb084929d4350`](https://github.com/NixOS/nixpkgs/commit/b347e419d935df0c66b88eaf6bacb084929d4350) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b347e419d935df0c66b88eaf6bacb084929d4350..pull/440138/head))
Merge: [`4cf65aecae61d7dbbe55286fdc0182e6f5d78bd0`](https://github.com/NixOS/nixpkgs/commit/4cf65aecae61d7dbbe55286fdc0182e6f5d78bd0)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17463688070

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440138-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dxw4ad9ia8vrc5ynwpr7p4lawdb4nkn1-radicle-node-1.4.0 \
  /nix/store/vmp512q2hms513ckvi3b6qnr6id1d9nz-radicle-node-1.4.0-basic-test \
  /nix/store/8fi11v6rlq03n88c70yp807a8fhda539-config.json \
  /nix/store/zabl9ci55zr5qr25jcy3ws1p7dxg64hr-config.json \
  /nix/store/dcj006j7hysr4w4zwkj8q0fkagb56x23-vm-test-run-radicle \
  /nix/store/4lpxwc6gc4c14cwb301lspfnnzxa3bwx-radicle-tui-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440138-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fq2q4yhwhnfvmsf6cni1303r9160sxfv-radicle-node-1.4.0 \
  /nix/store/fa0gyfa7cjvl98bd3mm3lmwwjsf05q3l-radicle-node-1.4.0-basic-test \
  /nix/store/7jwsnazpvngahpraykplan9h14ly0xb1-config.json \
  /nix/store/3fcay897330ppc54vni4gq9ykp3w8fg0-config.json \
  /nix/store/fj1g6l4hklf8c7dfrx3bp88g2hcl6fsd-radicle-tui-0.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-440138-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yy725f8cgd9nf7msm9xw2lyl6vfpgwmb-radicle-node-1.4.0 \
  /nix/store/dsfg7ay5zs2y2sv7d5n24llw25s7llwj-radicle-node-1.4.0-basic-test \
  /nix/store/hpygvcgbvfaps3xz0419cw48z2cpjp1d-config.json \
  /nix/store/ha8qxjy12bajyf883yjka060qcnksz0x-radicle-tui-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-440138-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gyfwhipnrqwf1xpbha6zjnblpc6xjmjx-radicle-node-1.4.0 \
  /nix/store/zmpxm357z428aljlpdnf3l5s2r7d2j6s-radicle-node-1.4.0-basic-test \
  /nix/store/l4anm8y8004vxqrahdag5pw3lbqbl4lm-config.json \
  /nix/store/7kxcsa9svnnqgcj1i47y89xb0hw0xqp5-radicle-tui-0.6.0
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
