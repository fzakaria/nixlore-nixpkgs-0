From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] sing-box: 1.14.6 -> 1.14.7
Date: Wed, 02 Dec 2026 04:34:32 +0000
Message-ID: <596412.c7335045840@nixpkgs.nixlore.dev>
In-Reply-To: <596412@nixpkgs.nixlore.dev>
References: <596412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596412#issuecomment-7335045840
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596412`
Commit: [`2881c1d112d55d3affeb80f0ada34257b185ec89`](https://github.com/NixOS/nixpkgs/commit/2881c1d112d55d3affeb80f0ada34257b185ec89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2881c1d112d55d3affeb80f0ada34257b185ec89..pull/596412/head))
Merge: [`f0e3bff605e43521ab6779703b30fd780813b506`](https://github.com/NixOS/nixpkgs/commit/f0e3bff605e43521ab6779703b30fd780813b506)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46809518892/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/p600ls81iikkv429qxp5d7clfjsyl3qw-sing-box-1.14.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/dh9ny98skq2p0x7lz9jyvllsm0h1mv02-sing-box-1.14.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/iaqz4g5yy8m4rgjb08a79iwfw7waz14w-sing-box-1.14.7
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- sing-box

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sing-box

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sing-box
