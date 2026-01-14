From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-node: 1.5.0 -> 1.6.0, refactor package tests
Date: Wed, 14 Jan 2026 15:21:45 +0000
Message-ID: <480033.c3750068887@nixpkgs.nixlore.dev>
In-Reply-To: <480033@nixpkgs.nixlore.dev>
References: <480033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480033#issuecomment-3750068887
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480033 -a radicle-node.tests`
Commit: [`a798b342dff134f1aed5bb92deaa65df9261c48e`](https://github.com/NixOS/nixpkgs/commit/a798b342dff134f1aed5bb92deaa65df9261c48e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a798b342dff134f1aed5bb92deaa65df9261c48e..pull/480033/head))
Merge: [`1f48b900dc90c57322a7367c6ec8641867024302`](https://github.com/NixOS/nixpkgs/commit/1f48b900dc90c57322a7367c6ec8641867024302)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20998727491

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480033-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h0w70b329w3li3bjn1py7p6na1qwji3n-radicle-ci-broker-0.24.0 \
  /nix/store/paf1ifpyd69s9y01ahak3z8y1jm37z2x-radicle-desktop-0.8.0 \
  /nix/store/k4292gynvhj6vg2kni9ifynrzwm9ymhw-radicle-job-0.4.0 \
  /nix/store/idq0gy0dizqyq4pknv5j5fdqc41h3p21-radicle-native-ci-0.11.1 \
  /nix/store/rlck6v7y3my4fgbqqrwdxhyllf7nf6j6-radicle-node-1.6.0 \
  /nix/store/dzjm2b3dvnx427ba5d62jvl77f2rncys-radicle-node-basic-test \
  /nix/store/hywfx175jnyrhny9y6973lag3n6bivmk-vm-test-run-radicle \
  /nix/store/871g1pxcpmgp3isgnj3l296m78pilcrd-radicle-tui-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480033-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f80p0dbfxs8jj2658p5d4g4496ijdi7v-radicle-ci-broker-0.24.0 \
  /nix/store/93a5sgprwnbzs3fa15g8qh28g5avv3w4-radicle-desktop-0.8.0 \
  /nix/store/g4b12gm29i9jmnwqmhg5v23zl8fracrk-radicle-job-0.4.0 \
  /nix/store/ckdf32lpgcibxkzyqvx83armcknm4s36-radicle-native-ci-0.11.1 \
  /nix/store/431ppphzmwckjvn91akg2qws2b7ln7fx-radicle-node-1.6.0 \
  /nix/store/91gv8pmnzlfyiw41q8wybf728h75zgfw-radicle-node-basic-test \
  /nix/store/mbm87m8kqffzm3xva4xk20wy56xaxj4k-radicle-tui-0.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480033-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mqn7avmn0vr0lwm25yyw53w2jc3ayksq-radicle-ci-broker-0.24.0 \
  /nix/store/39vlc8y42x658iwp3v5qkm1xhg41b22h-radicle-job-0.4.0 \
  /nix/store/ddcsqqa6jgbw09dcl4wdz8kbmakh4n1l-radicle-native-ci-0.11.1 \
  /nix/store/msd7l38k5rp44fam7cskp970n0q0r6yl-radicle-node-1.6.0 \
  /nix/store/xlp5g8kfs4idk72p4k9a8wvl0h41yba9-radicle-node-basic-test \
  /nix/store/s8aihqdyjf6yrjnc0ib0n6gaabbl0z4r-radicle-tui-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480033-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9w68aj9j081wx4jsb84gdswsm6cszv7z-radicle-ci-broker-0.24.0 \
  /nix/store/avxhjyidxin027by9mx2bdwnf0qk8ygg-radicle-job-0.4.0 \
  /nix/store/slf3w2avijjn93qvi5ia3f8s19380l27-radicle-native-ci-0.11.1 \
  /nix/store/lspfhh2667mpigh38r6vwgd4ph1xzb1m-radicle-node-1.6.0 \
  /nix/store/haizqnl3crx1gha8zbpcy6q6xhzi8dnf-radicle-node-basic-test \
  /nix/store/ngl7gj0zsdv0m67fagk6ndy26df4wjmm-radicle-tui-0.6.0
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
