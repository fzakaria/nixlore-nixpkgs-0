From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] radicle-{artifact,ci-broker,desktop,httpd,job,native-ci,node}: fix build
Date: Sat, 07 Nov 2026 15:48:10 +0000
Message-ID: <584537.c6709292810@nixpkgs.nixlore.dev>
In-Reply-To: <584537@nixpkgs.nixlore.dev>
References: <584537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584537#issuecomment-6709292810
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ed55270`](https://github.com/Defelo/nixpkgs-review-gha/commit/ed55270fc2cd04c365b0a2c3e50d8be5e7f1ab84))

Command: `nixpkgs-review pr 584537 --tests`
Commit: [`56267d6c2a4a7f6480c28d8efcfe8a802e0784f1`](https://github.com/NixOS/nixpkgs/commit/56267d6c2a4a7f6480c28d8efcfe8a802e0784f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56267d6c2a4a7f6480c28d8efcfe8a802e0784f1..pull/584537/head))
Merge: [`811d3dbda1490df69063401a7d55b31f1f7ef5e0`](https://github.com/NixOS/nixpkgs/commit/811d3dbda1490df69063401a7d55b31f1f7ef5e0)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/42386897238/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gn7xxx7wbg5adqwqhqiy0bbcf029rnxk-radicle-artifact-0.23.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zz3zb5yhhikwd05ddfm9d31qm7ijpw5y-radicle-artifact-0.23.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rh5pp1ryhkrccjk9w5idn5v025k8rva0-radicle-artifact-0.23.3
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
