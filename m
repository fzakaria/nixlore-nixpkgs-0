From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-node: 1.4.0 -> 1.5.0
Date: Tue, 30 Sep 2025 12:20:21 +0000
Message-ID: <447452.c3351771932@nixpkgs.nixlore.dev>
In-Reply-To: <447452@nixpkgs.nixlore.dev>
References: <447452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447452#issuecomment-3351771932
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447452 -a radicle-node.tests`
Commit: [`8b399523a79f8710fa070a451ec3aaf90af00422`](https://github.com/NixOS/nixpkgs/commit/8b399523a79f8710fa070a451ec3aaf90af00422) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b399523a79f8710fa070a451ec3aaf90af00422..pull/447452/head))
Merge: [`cfb3cbecd8c9be67c7e32f298c6b3f473e849981`](https://github.com/NixOS/nixpkgs/commit/cfb3cbecd8c9be67c7e32f298c6b3f473e849981)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18128336168

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447452-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hkiv2w6g0yyn04kjai17gqh7b7b0xlfh-radicle-desktop-0.8.0 \
  /nix/store/i641cf1khfdd899kspa19m2p68z4dw9b-radicle-job-0.3.0 \
  /nix/store/62sj4c5b2v0m92y2kp8rq4ndlj1n6b2q-radicle-node-1.5.0 \
  /nix/store/9xcykm607w8r2vcj4r6fjfwqxh9bgy9i-radicle-node-1.5.0-basic-test \
  /nix/store/vxrvii76209cs20wddd74dzckdba6v05-config.json \
  /nix/store/6vw96dn03gkvxxf3mjgc8ax45f0qlxla-config.json \
  /nix/store/acp71ypa5z08ln2mygjbnwy6hv7nzlw3-vm-test-run-radicle \
  /nix/store/8mcp0knrfr3iwdwy11q77x40nknc2w52-radicle-tui-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447452-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lmk8zc9r2ndq66j2bb2c7zzvykss59n4-radicle-desktop-0.8.0 \
  /nix/store/d22ji26nzpcndcqzbsb804hwxb8krqhj-radicle-job-0.3.0 \
  /nix/store/n55ckhaigzfzda9nryhvvbxf6v3nmma7-radicle-node-1.5.0 \
  /nix/store/hc6zwpgrpmxv16r4gsdbq189xxap1v6b-radicle-node-1.5.0-basic-test \
  /nix/store/j21k1wnp5dlgwmbhcfd7cq2k1i0595za-config.json \
  /nix/store/y3i1cly81sivq5ngvph5nhsgvv1a54m9-config.json \
  /nix/store/qi278q360qsb6syfvrcxi3p5a0n5rgrk-radicle-tui-0.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447452-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c497cibfqy3k2wcj529iqsqannw05jv8-radicle-job-0.3.0 \
  /nix/store/vxkz7sh4r3vw7nclrg4mj0axsdgwvcmj-radicle-node-1.5.0 \
  /nix/store/8946qpr04ylhh2bvcf8r9l9xc58xv5pw-radicle-node-1.5.0-basic-test \
  /nix/store/xs8l53ff5abmyz80yy78bqw45kx5221b-config.json \
  /nix/store/3zqviwkfhafrs7ybxghmd0w3sryx2rjp-radicle-tui-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447452-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kcabkxjsgkigfk7priwhsggg1a1ab4ri-radicle-job-0.3.0 \
  /nix/store/5dwappidd42wsyv9sf2hdzbk9k8phipf-radicle-node-1.5.0 \
  /nix/store/yizgr92af5d3vjcjp14yrlqh6l7aw69i-radicle-node-1.5.0-basic-test \
  /nix/store/rkglxv4gvrf46kxsnhhah8krsi68bjhx-config.json \
  /nix/store/91qv30v2d7ddr4r1q8gl2k94wkdl01s3-radicle-tui-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- radicle-desktop
- radicle-job
- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-node.tests.nixos-build.checkConfig-success
- radicle-node.tests.nixos-run
- radicle-tui

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- radicle-desktop
- radicle-job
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

  :white_check_mark: 5 packages built:

- radicle-job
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

  :white_check_mark: 5 packages built:

- radicle-job
- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run
