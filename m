From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] synapse-admin-etkecc: 0.11.1-etke47 -> 0.11.1-etke48
Date: Thu, 02 Oct 2025 18:59:19 +0000
Message-ID: <448053.c3362562184@nixpkgs.nixlore.dev>
In-Reply-To: <448053@nixpkgs.nixlore.dev>
References: <448053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448053#issuecomment-3362562184
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448053`
Commit: [`6d17b758be6b8484302f6e1d87a1cedd56f8abc5`](https://github.com/NixOS/nixpkgs/commit/6d17b758be6b8484302f6e1d87a1cedd56f8abc5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6d17b758be6b8484302f6e1d87a1cedd56f8abc5..pull/448053/head))
Merge: [`fdc875116615900985ef5b1848e1e357409af130`](https://github.com/NixOS/nixpkgs/commit/fdc875116615900985ef5b1848e1e357409af130)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18202529373

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448053-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yz4kdjma2jbfjfmvhiz18s5avlk8xkdg-synapse-admin-etkecc-0.11.1-etke48
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448053-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7rag7c48hinswwljkmvsj48nxrcygk16-synapse-admin-etkecc-0.11.1-etke48
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-448053-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nxxn6dpq1cmslmhzzx9l4kqdg65wmalx-synapse-admin-etkecc-0.11.1-etke48
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-448053-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s0whqw0kg6f4q51xa66p324acm6yliag-synapse-admin-etkecc-0.11.1-etke48
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
