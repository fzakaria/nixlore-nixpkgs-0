From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ketesa: 1.2.1 -> 1.3.0
Date: Fri, 19 Jun 2026 19:28:37 +0000
Message-ID: <533394.c4754209373@nixpkgs.nixlore.dev>
In-Reply-To: <533394@nixpkgs.nixlore.dev>
References: <533394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533394#issuecomment-4754209373
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`83c0556`](https://github.com/Defelo/nixpkgs-review-gha/commit/83c0556b160af2e6bf3e739a04d067c9e65f510c))

Command: `nixpkgs-review pr 533394`
Commit: [`d29ed273226d7f70ba66989fe0a10cb6fdc3df8b`](https://github.com/NixOS/nixpkgs/commit/d29ed273226d7f70ba66989fe0a10cb6fdc3df8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d29ed273226d7f70ba66989fe0a10cb6fdc3df8b..pull/533394/head))
Merge: [`54c3111de13a709b1aab167fe58b7167ff2fd971`](https://github.com/NixOS/nixpkgs/commit/54c3111de13a709b1aab167fe58b7167ff2fd971)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27844406689/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4257yyjsz6x8vjsbj7m6fbzxjqjbxgw2-ketesa-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bfna1qj6hqwqbc1shg7q3fxk6kvdfwlq-ketesa-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gd5hs4675g62310w4hgxy5r1pk0yd35v-ketesa-1.3.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ketesa

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ketesa

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ketesa
