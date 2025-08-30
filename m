From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniserve: fix uploads
Date: Sat, 30 Aug 2025 19:24:40 +0000
Message-ID: <438584.c3239495825@nixpkgs.nixlore.dev>
In-Reply-To: <438584@nixpkgs.nixlore.dev>
References: <438584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438584#issuecomment-3239495825
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438584`
Commit: [`844b154b6e2f08dd54d582f773a14fda5e22f9e9`](https://github.com/NixOS/nixpkgs/commit/844b154b6e2f08dd54d582f773a14fda5e22f9e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/844b154b6e2f08dd54d582f773a14fda5e22f9e9..pull/438584/head))
Merge: [`466ea177609c7fa057c2f63b6e285372fd374f95`](https://github.com/NixOS/nixpkgs/commit/466ea177609c7fa057c2f63b6e285372fd374f95)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17347332173

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-438584-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8qxlrgr81xp9c3mjm36a9f8flaca17pw-miniserve-0.31.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-438584-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8p1dqp2pb4k2vzh9x0b4q279wmghxkdh-miniserve-0.31.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-438584-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bid2lvy0c76ihr3i40vbsga1b7ydyr2m-miniserve-0.31.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miniserve

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miniserve

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- miniserve

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- miniserve
