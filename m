From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigsum: 0.14.1 -> 1.0.0
Date: Fri, 30 Oct 2026 11:38:30 +0000
Message-ID: <580942.c6521718893@nixpkgs.nixlore.dev>
In-Reply-To: <580942@nixpkgs.nixlore.dev>
References: <580942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580942#issuecomment-6521718893
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6212f83`](https://github.com/Defelo/nixpkgs-review-gha/commit/6212f835e1fb85f049f2002315356c5bc33fc756))

Command: `nixpkgs-review pr 580942 --tests`
Commit: [`544b00d26c8328a02de2cc97b635e1de2d5edf0a`](https://github.com/NixOS/nixpkgs/commit/544b00d26c8328a02de2cc97b635e1de2d5edf0a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/544b00d26c8328a02de2cc97b635e1de2d5edf0a..pull/580942/head))
Merge: [`3b4cdd01bb79e56836bbb4d4731dcb938bb8441a`](https://github.com/NixOS/nixpkgs/commit/3b4cdd01bb79e56836bbb4d4731dcb938bb8441a)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/41048628364/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mysqc15lncb0sz541vm7cs7gp8lwqvm5-sigsum-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6xinmxvfan8ak42n5gzif2ia7z6phwww-sigsum-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ns31qpd7blx0zvyybyxh83agj59bj1wk-sigsum-1.0.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- sigsum

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sigsum

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sigsum
