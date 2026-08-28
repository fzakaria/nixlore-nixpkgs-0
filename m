From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-httpd: 0.27.0 -> 0.28.0; radicle-explorer: 0-unstable-2026-08-12 -> 0-unstable-2026-08-28
Date: Fri, 28 Aug 2026 20:01:09 +0000
Message-ID: <557486.c5457174966@nixpkgs.nixlore.dev>
In-Reply-To: <557486@nixpkgs.nixlore.dev>
References: <557486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557486#issuecomment-5457174966
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`68950db`](https://github.com/Defelo/nixpkgs-review-gha/commit/68950db703497056a47fa6b7fd7e54238638ca3f))

Command: `nixpkgs-review pr 557486 -a radicle-httpd.tests`
Commit: [`86b8cc615e3d11ea24361df93d9551c03a2ad2f2`](https://github.com/NixOS/nixpkgs/commit/86b8cc615e3d11ea24361df93d9551c03a2ad2f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86b8cc615e3d11ea24361df93d9551c03a2ad2f2..pull/557486/head))
Merge: [`f438c2b682a7ac05840ac88e2ef6cea37f57818a`](https://github.com/NixOS/nixpkgs/commit/f438c2b682a7ac05840ac88e2ef6cea37f57818a)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/33205244859/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d77ir8xaq3rxns7s7s0393j4szs09kav-vm-test-run-radicle \
  /nix/store/9zv6mj1k9d8h73908bww8yd68ar8cppk-radicle-explorer-0-unstable-2026-08-28 \
  /nix/store/ckirkks90wl4a75sivgq61h6s86pf77c-radicle-httpd-0.28.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k9292bvynnmqxnyp94asghi0bg3bmvzp-radicle-httpd-0.28.0 \
  /nix/store/gh7lyznm4q1xl04vs12cd9c7yddzj352-radicle-explorer-0-unstable-2026-08-28
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/smsr1l8n55h61al3hjkqvs95gvw0lw3d-radicle-explorer-0-unstable-2026-08-28 \
  /nix/store/fddb884kgxh4yxkpb3q9hxdn961w2rai-radicle-httpd-0.28.0
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- radicle-explorer
- radicle-httpd
- radicle-httpd.tests.radicle

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle
