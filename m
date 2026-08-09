From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.26.2 -> 1.27.0
Date: Sun, 09 Aug 2026 11:41:08 +0000
Message-ID: <550577.c5231328057@nixpkgs.nixlore.dev>
In-Reply-To: <550577@nixpkgs.nixlore.dev>
References: <550577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550577#issuecomment-5231328057
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dbaa56f`](https://github.com/Defelo/nixpkgs-review-gha/commit/dbaa56fa0dbcda75a707627de7585c08e329f9c9))

Command: `nixpkgs-review pr 550577 -a anubis.tests`
Commit: [`6f608acf7d572117d9afe79a9a795b64e5315364`](https://github.com/NixOS/nixpkgs/commit/6f608acf7d572117d9afe79a9a795b64e5315364) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f608acf7d572117d9afe79a9a795b64e5315364..pull/550577/head))
Merge: [`9873daad2539677823a87fd02b0bbd167384d06b`](https://github.com/NixOS/nixpkgs/commit/9873daad2539677823a87fd02b0bbd167384d06b)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/31308902438/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jfg6kimqpwbvh76r8f28l3zjm3acjgsf-vm-test-run-anubis \
  /nix/store/l6z0qpfj6apr9dmjfd94r29y7h56is2l-anubis-1.27.0 \
  /nix/store/ghb2babg91wr1gc0dnxxsax447qpzzm7-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b0bcbm6p3ski7hlx48qk61hcil5n9cqy-config-nix-unit \
  /nix/store/ha6dz669764mhn892k3lhhvsxj2rcdpi-anubis-1.27.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bp5rv2kdjlsaga37fi0b401ygyv3a9jp-anubis-1.27.0
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- anubis
- anubis.tests.anubis
- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- anubis
- tests.config-nix-unit
:grey_question: 1 package not supported on this runner:

- anubis.tests.anubis

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- tests.config-nix-unit
:white_check_mark: 1 package built:

- anubis
:grey_question: 1 package not supported on this runner:

- anubis.tests.anubis
