From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-node{,-unstable}: 1.10.2 -> 1.10.3
Date: Tue, 08 Sep 2026 16:19:30 +0000
Message-ID: <561298.c5588347271@nixpkgs.nixlore.dev>
In-Reply-To: <561298@nixpkgs.nixlore.dev>
References: <561298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561298#issuecomment-5588347271
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`1acf00f`](https://github.com/Defelo/nixpkgs-review-gha/commit/1acf00fad45157765695c7fbdeb5f7151ae42b92))

Command: `nixpkgs-review pr 561298 -a radicle-node.tests -a radicle-node-unstable.tests`
Commit: [`90d65d40033a7e87a16469d726e0bb6cc213dc01`](https://github.com/NixOS/nixpkgs/commit/90d65d40033a7e87a16469d726e0bb6cc213dc01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90d65d40033a7e87a16469d726e0bb6cc213dc01..pull/561298/head))
Merge: [`4d73eeb41a87fee62550494206732acfb3d39030`](https://github.com/NixOS/nixpkgs/commit/4d73eeb41a87fee62550494206732acfb3d39030)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/34241715684/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gyvzd7qfzm6jipvvykf6rl3l867xbpgb-vm-test-run-radicle \
  /nix/store/mrjnl7mpj4qq8lqk068rd81km2wq4066-radicle-node-basic-test \
  /nix/store/gx1ni5l6kmbyhzfcrlll70g7rn2lcxbd-radicle-ci-broker-0.32.1 \
  /nix/store/0hx1cf9mw5251gympckl12ya65c77c7a-radicle-desktop-0.15.0 \
  /nix/store/xb0rl07scdfsl30ij7fjc6j5mfzirbkp-radicle-node-1.10.3 \
  /nix/store/9fis8g2j5a5hhzy59gqaxwy3w847jidp-radicle-tui-0.7.0 \
  /nix/store/q3cilrklxl5wld1f365c6sylfm45syv5-radicle-native-ci-0.14.0 \
  /nix/store/1bjy8ykmiag7wr6c6sj6vx3k45rv4d9b-radicle-job-0.6.0 \
  /nix/store/80mp0q55zlh8j9z9913kkpfhiiz2hgq7-vm-test-run-radicle-ci-broker
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i7iw66fhmnylsyq7s5lva8b17smxhwnd-radicle-desktop-0.15.0 \
  /nix/store/xzdxg9jfh0xyi0a2lsaqyqhl7nkdgwhx-radicle-ci-broker-0.32.1 \
  /nix/store/zszkhz8ld92ipi22b81mxmymgcbrp608-radicle-tui-0.7.0 \
  /nix/store/ibhnc37d5dnaayf0cxgkpi1j900spjny-radicle-node-1.10.3 \
  /nix/store/5mx1g4h8fvz02lhixzgfc8zxfyy95bwi-radicle-native-ci-0.14.0 \
  /nix/store/j7s30p0q1pwywahf76zrsichn17s1shq-radicle-node-basic-test \
  /nix/store/wa5k6lvaymdqvvliziiadw2n881ix9dg-radicle-job-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cvhwlq1lr1gffafmiji776x35vjbmin6-radicle-ci-broker-0.32.1 \
  /nix/store/vjl7c22rzqqmx05mrrr7bdbar0f5493y-radicle-native-ci-0.14.0 \
  /nix/store/z7smy62khj8d4h0708jgv9cg2cvp7v9g-radicle-node-1.10.3 \
  /nix/store/2q8a9mgwy7sl0a2zpi32hca17lnav8as-radicle-job-0.6.0 \
  /nix/store/aimai21xyx6ylarlp5amym3wi4yqi3v7-radicle-tui-0.7.0 \
  /nix/store/n9mwfmpjcw9swrrmyfzw70ld0dlj1191-radicle-node-basic-test \
  /nix/store/32qxkjkjslfiqmjysf7rc7ajynivd2zl-radicle-desktop-0.15.0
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
