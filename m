From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proto: enable structuredAttrs
Date: Sat, 07 Nov 2026 18:15:26 +0000
Message-ID: <584511.c6711192679@nixpkgs.nixlore.dev>
In-Reply-To: <584511@nixpkgs.nixlore.dev>
References: <584511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584511#issuecomment-6711192679
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 584511`
Commit: [`719fecd1a50eb5c8b747a1f358fb5185ee4464bc`](https://github.com/NixOS/nixpkgs/commit/719fecd1a50eb5c8b747a1f358fb5185ee4464bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/719fecd1a50eb5c8b747a1f358fb5185ee4464bc..pull/584511/head))
Merge: [`aaf2e24b8f0b5ec85a7d4503a7f6d76e44c1f365`](https://github.com/NixOS/nixpkgs/commit/aaf2e24b8f0b5ec85a7d4503a7f6d76e44c1f365)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/42398704701/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/4sn5a9xrzy8sp0iaphrz3q8rf98a5b1c-proto-0.63.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/hmap8h611v8irb1j16511ba769jfrrcz-proto-0.63.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/a3p59a6zzb7gjsvznj705hs0m0q690av-proto-0.63.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- proto

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- proto

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- proto
