From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] sing-box: 1.14.5 -> 1.14.6
Date: Wed, 02 Dec 2026 03:46:02 +0000
Message-ID: <596398.c7334218561@nixpkgs.nixlore.dev>
In-Reply-To: <596398@nixpkgs.nixlore.dev>
References: <596398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596398#issuecomment-7334218561
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596398`
Commit: [`fb405abe8c513eed2f3a3d85c78150f2d2790d35`](https://github.com/NixOS/nixpkgs/commit/fb405abe8c513eed2f3a3d85c78150f2d2790d35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb405abe8c513eed2f3a3d85c78150f2d2790d35..pull/596398/head))
Merge: [`d037235e34dd70d95d3c11e3fa7882947deb5a45`](https://github.com/NixOS/nixpkgs/commit/d037235e34dd70d95d3c11e3fa7882947deb5a45)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46803786283/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/8df4llyxgj8vjn52c5rminz1pgv8v6an-sing-box-1.14.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/kvswpkqnxbvk0wwwpqkla8a096pclsq2-sing-box-1.14.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/nl71ra0zh62lmysz73q7is6h1w6mh3ra-sing-box-1.14.6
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
