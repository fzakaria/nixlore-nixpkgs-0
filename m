From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.05] anubis: 1.19.1 -> 1.21.0
Date: Sat, 19 Jul 2025 13:37:22 +0000
Message-ID: <426666.c3092356381@nixpkgs.nixlore.dev>
In-Reply-To: <426666@nixpkgs.nixlore.dev>
References: <426666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426666#issuecomment-3092356381
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426666`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16389179512

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426666-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fnlcm46x7xsmdm74zh452gc76kssb503-anubis-1.21.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426666-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/91m8514bsnps4v3qm9a6ida08idkw41d-anubis-1.21.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426666-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kx9476imrbrsnf14l6vp7izaqqsvf18k-anubis-1.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- anubis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anubis

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis
