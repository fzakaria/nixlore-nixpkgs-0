From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-desktop: 0.11.0 -> 0.12.0
Date: Tue, 09 Jun 2026 15:01:57 +0000
Message-ID: <529967.c4661099463@nixpkgs.nixlore.dev>
In-Reply-To: <529967@nixpkgs.nixlore.dev>
References: <529967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529967#issuecomment-4661099463
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c0eee72`](https://github.com/Defelo/nixpkgs-review-gha/commit/c0eee721f8fe0d42d8c4b6b2c358ade168f0c250))

Command: `nixpkgs-review pr 529967`
Commit: [`7a813a41db73f481a2f63851effa5204c579028f`](https://github.com/NixOS/nixpkgs/commit/7a813a41db73f481a2f63851effa5204c579028f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a813a41db73f481a2f63851effa5204c579028f..pull/529967/head))
Merge: [`ba6664220449cdf39734b61cb384a0c51ffdd980`](https://github.com/NixOS/nixpkgs/commit/ba6664220449cdf39734b61cb384a0c51ffdd980)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27213381713

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mai2kmw6cf1shpgy25pswyjwyf55rhzb-radicle-desktop-0.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/blqg26b75cffiy9rb9m5l2x1dnhd5ijb-radicle-desktop-0.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n7jbv7jwj31sp4srpvy2kd9iyiln9llp-radicle-desktop-0.12.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- radicle-desktop

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-desktop
