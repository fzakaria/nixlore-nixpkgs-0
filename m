From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: 2.1.3-20115 -> 2.2.1-20628
Date: Sun, 07 Jun 2026 22:12:42 +0000
Message-ID: <527982.c4644256654@nixpkgs.nixlore.dev>
In-Reply-To: <527982@nixpkgs.nixlore.dev>
References: <527982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527982#issuecomment-4644256654
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fd9c4a7`](https://github.com/Defelo/nixpkgs-review-gha/commit/fd9c4a7116347888b1ca8beea3cc79dc01045f75))

Command: `nixpkgs-review pr 527982`
Commit: [`1a80d9fbfd4d89be4e05646288ea28861937537f`](https://github.com/NixOS/nixpkgs/commit/1a80d9fbfd4d89be4e05646288ea28861937537f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a80d9fbfd4d89be4e05646288ea28861937537f..pull/527982/head))
Merge: [`496fb2159383e892c1193f3ac59e787f95e233c4`](https://github.com/NixOS/nixpkgs/commit/496fb2159383e892c1193f3ac59e787f95e233c4)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27106256884

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3q0rvsy200szkw3gvfv5bfpgf0q4qfcd-orbstack-2.2.1-20628
```
---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- orbstack
