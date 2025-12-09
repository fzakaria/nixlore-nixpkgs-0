From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigsum: 0.12.0 -> 0.13.1
Date: Tue, 09 Dec 2025 17:59:07 +0000
Message-ID: <469360.c3633544604@nixpkgs.nixlore.dev>
In-Reply-To: <469360@nixpkgs.nixlore.dev>
References: <469360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469360#issuecomment-3633544604
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469360`
Commit: [`2c5b5edc8e480fff6343d5e7bde5069d36600fbc`](https://github.com/NixOS/nixpkgs/commit/2c5b5edc8e480fff6343d5e7bde5069d36600fbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c5b5edc8e480fff6343d5e7bde5069d36600fbc..pull/469360/head))
Merge: [`c329b26d288f8283c3a954610926300fd1435b14`](https://github.com/NixOS/nixpkgs/commit/c329b26d288f8283c3a954610926300fd1435b14)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20073170659

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469360-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mbskfzxkl6jsanmhl94lx4xdxzqqhbgl-sigsum-0.13.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469360-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y1vgy0c25ngn9gilhzy7y03ssgv817hf-sigsum-0.13.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469360-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3nxhjzbd9dppb2p54drqps5pzf7bac06-sigsum-0.13.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469360-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3120dfdyhal3l91wb1p177bm7mdp01fi-sigsum-0.13.1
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sigsum

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sigsum
