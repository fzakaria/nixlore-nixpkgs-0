From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml-test: 1.6.0 -> 2.0.0
Date: Sun, 21 Dec 2025 12:30:13 +0000
Message-ID: <472942.c3678753943@nixpkgs.nixlore.dev>
In-Reply-To: <472942@nixpkgs.nixlore.dev>
References: <472942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472942#issuecomment-3678753943
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472942 -a taplo.tests`
Commit: [`b2f12148bcad5cc86c0414ca2a31e9bc74cb19a3`](https://github.com/NixOS/nixpkgs/commit/b2f12148bcad5cc86c0414ca2a31e9bc74cb19a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2f12148bcad5cc86c0414ca2a31e9bc74cb19a3..pull/472942/head))
Merge: [`68747f508838274363f7ae9b6ca24053cef42a0c`](https://github.com/NixOS/nixpkgs/commit/68747f508838274363f7ae9b6ca24053cef42a0c)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20409770066

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472942-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/257fdj4ss7209j0x34z3124lcg4fidmg-taplo-toml-test \
  /nix/store/pqn6zz45x6srgfkbrf78lblh8h8ssz16-toml-test-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472942-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/634z5q81s41rpg5br7ki5xlik2zx0nyh-taplo-toml-test \
  /nix/store/32dg6dcq8x9680yyrmxcii53xzgm9inq-toml-test-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472942-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bma7vss0nqi7dpdyvckncf99bgaa30yf-taplo-toml-test \
  /nix/store/cpmkk3wzwibmlpwqf6bc22h97hmkwyh0-toml-test-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- taplo.tests.toml-test
- toml-test

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- taplo.tests.toml-test
- toml-test

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- taplo.tests.toml-test
- toml-test
