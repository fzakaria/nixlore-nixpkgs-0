From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olivetin: 2025.10.30 -> 2025.11.06
Date: Thu, 06 Nov 2025 17:01:01 +0000
Message-ID: <459200.c3498373666@nixpkgs.nixlore.dev>
In-Reply-To: <459200@nixpkgs.nixlore.dev>
References: <459200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459200#issuecomment-3498373666
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459200 -a olivetin.tests`
Commit: [`3df17d1cc1963d7f0588fb4f27c80fc31d54a8dc`](https://github.com/NixOS/nixpkgs/commit/3df17d1cc1963d7f0588fb4f27c80fc31d54a8dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3df17d1cc1963d7f0588fb4f27c80fc31d54a8dc..pull/459200/head))
Merge: [`14534b14373417a6c4c2af13e3ab7a9b32de1e7b`](https://github.com/NixOS/nixpkgs/commit/14534b14373417a6c4c2af13e3ab7a9b32de1e7b)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19142905685

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459200-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sncjjrdhxi4hq6s9c03bgmj2k66mb9d1-olivetin-2025.11.06 \
  /nix/store/ndmigwh72dsdqz4yvbg7hqqnrr9q77ik-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459200-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sslrpppxn4f45r2r5jyxc3vx16hyc0al-olivetin-2025.11.06
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459200-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jrj0dfl1p0yiiv913lf6q5m8wcmp397g-olivetin-2025.11.06
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459200-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1qxxlww7b8x4fnw3dshxw10v7ahp20y1-olivetin-2025.11.06
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- olivetin
- olivetin.tests.olivetin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin
