From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radicle-node{,-unstable}: 1.7.0 -> 1.7.1
Date: Thu, 19 Mar 2026 21:04:40 +0000
Message-ID: <501401.c4093281464@nixpkgs.nixlore.dev>
In-Reply-To: <501401@nixpkgs.nixlore.dev>
References: <501401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501401#issuecomment-4093281464
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501401 -a radicle-node.tests -a radicle-node-unstable.tests -a radicle-ci-broker.tests`
Commit: [`659930e389aa89684f350972de06a2b3c32e5aae`](https://github.com/NixOS/nixpkgs/commit/659930e389aa89684f350972de06a2b3c32e5aae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/659930e389aa89684f350972de06a2b3c32e5aae..pull/501401/head))
Merge: [`6303240905eb339898407fe64ab33a84591e756d`](https://github.com/NixOS/nixpkgs/commit/6303240905eb339898407fe64ab33a84591e756d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23313663735

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501401-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gcn31vx80v4x4wg3qiz10yzmkl25zz5i-radicle-ci-broker-0.26.0 \
  /nix/store/yh9fzwkxl974z2dlwxqm6nj2l48a8vzp-vm-test-run-radicle-ci-broker \
  /nix/store/6wvcjfr3dlvjbamsahn65x9l1gwmshj2-radicle-desktop-0.8.0 \
  /nix/store/q0j232mwpq73yi2vrq8xl6faq90m2n6v-radicle-job-0.5.1 \
  /nix/store/l3smwclhylq20zx288v3m72y71v3adaf-radicle-native-ci-0.13.0 \
  /nix/store/q9733xsvvdmh91ybq577gba3hxildszz-radicle-node-1.7.1 \
  /nix/store/4wwdjpwfa3y8k13jinpf4jz1f4xksan2-radicle-node-basic-test \
  /nix/store/4y8izijjskvx2560w5lka8cm2mszkb25-vm-test-run-radicle \
  /nix/store/2y84mns5shrbjhyc93pfn8zxn78nz88r-radicle-tui-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501401-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/szqzdb30ckn6234780la4rdrm5p2rg3c-radicle-ci-broker-0.26.0 \
  /nix/store/mk19s83fm5xx06916xjs5avsj7ag6d6m-radicle-desktop-0.8.0 \
  /nix/store/sawkdq2a3vm80qlxw7wk207yz6ri0zn8-radicle-job-0.5.1 \
  /nix/store/jcjkk7kh4vrc9289p70ag1nx5fhfxns5-radicle-native-ci-0.13.0 \
  /nix/store/8pjacc2qmrcxchxgc1ifnj30hla4b4cy-radicle-node-1.7.1 \
  /nix/store/jkh7w2klgx1lx6wzysk7001lsdfz4cs0-radicle-node-basic-test \
  /nix/store/k8ndsg5dspbih0icms450pvb6ilq3xir-radicle-tui-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501401-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j7xcz6cipmwwb5xwbr5m7x6h4pzxpzmp-radicle-ci-broker-0.26.0 \
  /nix/store/dv8yfq9fch2waqscq3cbqrxs8gz0780z-radicle-desktop-0.8.0 \
  /nix/store/k3h1y6sm1zp7jd3p4npsdq31pc9703rx-radicle-job-0.5.1 \
  /nix/store/w5gpghgkmjc95skslqfrzjxn8k6brfhz-radicle-native-ci-0.13.0 \
  /nix/store/nvs3nd94h8aj8vvghkf5hkjlcr3rfqv2-radicle-node-1.7.1 \
  /nix/store/1ddxjgyf6ci3kplr4khrj20fx8r8b2ym-radicle-node-basic-test \
  /nix/store/5w1xwsd9k2ix5dhk8jspbmxfigizq235-radicle-tui-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- radicle-ci-broker
- radicle-ci-broker.tests.radicle-ci-broker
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

- radicle-ci-broker.tests.radicle-ci-broker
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

  :grey_question: 2 packages not supported by the current system:

- radicle-ci-broker.tests.radicle-ci-broker
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
