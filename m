From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] proksi: 0.6.0 -> 0.6.1
Date: Sun, 20 Jul 2025 08:50:25 +0000
Message-ID: <426853.c3094365468@nixpkgs.nixlore.dev>
In-Reply-To: <426853@nixpkgs.nixlore.dev>
References: <426853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426853#issuecomment-3094365468
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426853`
Commit: [`fea70b21d1fb9c8fb6bc84c5e0d1e28b4e27ecc5`](https://github.com/NixOS/nixpkgs/commit/fea70b21d1fb9c8fb6bc84c5e0d1e28b4e27ecc5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fea70b21d1fb9c8fb6bc84c5e0d1e28b4e27ecc5..pull/426853/head))
Merge: [`f41e1720874aaea3f3e126eeca7a4d98cf87d9de`](https://github.com/NixOS/nixpkgs/commit/f41e1720874aaea3f3e126eeca7a4d98cf87d9de)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16397901951

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426853-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1ssy6s6q3w0dhczhyvbdsw1y0swk9a9x-proksi-0.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426853-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rfq6dpz9avqwb4vsqjdbi7ji7mzl95hg-proksi-0.6.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426853-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6kr1dkcbhdb5092w6i6zps5myr41cmn5-proksi-0.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- proksi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- proksi

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- proksi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- proksi
