From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-node{,-unstable}: 1.10.2 -> 1.10.3
Date: Mon, 14 Sep 2026 15:12:58 +0000
Message-ID: <561298.c5666204372@nixpkgs.nixlore.dev>
In-Reply-To: <561298@nixpkgs.nixlore.dev>
References: <561298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561298#issuecomment-5666204372
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 561298 --tests`
Commit: [`90d65d40033a7e87a16469d726e0bb6cc213dc01`](https://github.com/NixOS/nixpkgs/commit/90d65d40033a7e87a16469d726e0bb6cc213dc01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90d65d40033a7e87a16469d726e0bb6cc213dc01..pull/561298/head))
Merge: [`927d597f87a65fcf1d79d0dece4b5295ef2d2a6f`](https://github.com/NixOS/nixpkgs/commit/927d597f87a65fcf1d79d0dece4b5295ef2d2a6f)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/34860451449/attempts/1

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
---
### `x86_64-linux`
:white_check_mark: 3 tests built:

- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
:white_check_mark: 6 packages built:

- radicle-ci-broker
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-desktop
- radicle-tui
