From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] radicle-artifact: 0.23.3 -> 0.24.0
Date: Mon, 07 Dec 2026 18:43:26 +0000
Message-ID: <598864.c7492439465@nixpkgs.nixlore.dev>
In-Reply-To: <598864@nixpkgs.nixlore.dev>
References: <598864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598864#issuecomment-7492439465
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4a3b94c`](https://github.com/Defelo/nixpkgs-review-gha/commit/4a3b94c280cebb0175f6d7e61f71aafdeeb2e95f))

Command: `nixpkgs-review pr 598864 --tests`
Commit: [`f0227516cb8d5a2ea3b70b628753655e2d7dfac4`](https://github.com/NixOS/nixpkgs/commit/f0227516cb8d5a2ea3b70b628753655e2d7dfac4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0227516cb8d5a2ea3b70b628753655e2d7dfac4..pull/598864/head))
Merge: [`0701a3f9c1847ef0fc5a7b206cc014a673359431`](https://github.com/NixOS/nixpkgs/commit/0701a3f9c1847ef0fc5a7b206cc014a673359431)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/47888993891/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9djdfvb0h05qfbz6b1s2rn4mrpv69ssv-radicle-artifact-0.24.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8vgpapkhk25s9pqv2jdzb4j5rjjmf8da-radicle-artifact-0.24.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0dz0p27l5wcy1diwjfvlnnzdvs9ic4mh-radicle-artifact-0.24.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-artifact
