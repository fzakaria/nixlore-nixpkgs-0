From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] anubis: 1.24.0 -> 1.25.0
Date: Sun, 22 Feb 2026 20:37:02 +0000
Message-ID: <493122.c3941667003@nixpkgs.nixlore.dev>
In-Reply-To: <493122@nixpkgs.nixlore.dev>
References: <493122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493122#issuecomment-3941667003
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493122 -a anubis.tests`
Commit: [`e89a270d20370e1164ea0883f6c2d1bc3718bbed`](https://github.com/NixOS/nixpkgs/commit/e89a270d20370e1164ea0883f6c2d1bc3718bbed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e89a270d20370e1164ea0883f6c2d1bc3718bbed..pull/493122/head))
Merge: [`7771a12cae126cee6f4fdc98cb3511c45a36b03e`](https://github.com/NixOS/nixpkgs/commit/7771a12cae126cee6f4fdc98cb3511c45a36b03e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22284743971

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493122-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sadr4g1hq1vhv3gbgk7xx6sd04c3frdg-anubis-1.25.0 \
  /nix/store/y64kj7ayik84g73arfg2x4lkv0laj6i2-vm-test-run-anubis
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493122-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/drb4x83g3vx896xhvxshzn2k3rfhc1mr-anubis-1.25.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493122-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/92632gp49779dmn052fkam3z4ibiv3mi-anubis-1.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- anubis
- anubis.tests.anubis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis
