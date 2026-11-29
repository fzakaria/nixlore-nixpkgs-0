From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: refactor update.sh and add musl support
Date: Sun, 29 Nov 2026 09:48:19 +0000
Message-ID: <594330.c7254007179@nixpkgs.nixlore.dev>
In-Reply-To: <594330@nixpkgs.nixlore.dev>
References: <594330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594330#issuecomment-7254007179
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594330`
Commit: [`7825f2b755e47d4c8007f5c276426d878f056342`](https://github.com/NixOS/nixpkgs/commit/7825f2b755e47d4c8007f5c276426d878f056342) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7825f2b755e47d4c8007f5c276426d878f056342..pull/594330/head))
Merge: [`109c3dcd2be46aa0b2995d0e1c8cfb9d11259948`](https://github.com/NixOS/nixpkgs/commit/109c3dcd2be46aa0b2995d0e1c8cfb9d11259948)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46248506497/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/l7fcgmilprnls7azvbjw1kibq807ly2y-antigravity-cli-1.5.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/gasar92y844bw0lqbd9z3x8asrgyza87-antigravity-cli-1.5.20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/dsvphpr34d1nfr6xpypjq9nmi2p6n2xr-antigravity-cli-1.5.20
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- antigravity-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- antigravity-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- antigravity-cli
