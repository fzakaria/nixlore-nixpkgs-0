From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch-unwrapped: 2.64.2 -> 2.65.1; fastfetch: disable nixpkgs-update
Date: Fri, 26 Jun 2026 14:29:36 +0000
Message-ID: <535694.c4810509653@nixpkgs.nixlore.dev>
In-Reply-To: <535694@nixpkgs.nixlore.dev>
References: <535694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535694#issuecomment-4810509653
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`89b1b28`](https://github.com/Defelo/nixpkgs-review-gha/commit/89b1b282b31de0dd9308f49b104cc70b30d0a4de))

Command: `nixpkgs-review pr 535694`
Commit: [`ed7dbc164939775d2771fdc1accb4865d3772384`](https://github.com/NixOS/nixpkgs/commit/ed7dbc164939775d2771fdc1accb4865d3772384) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed7dbc164939775d2771fdc1accb4865d3772384..pull/535694/head))
Merge: [`e6df943183a647cdc9dc78529027fc949ce9ccc3`](https://github.com/NixOS/nixpkgs/commit/e6df943183a647cdc9dc78529027fc949ce9ccc3)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28244218406/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6mr44kc836vhwkqycafhbfaxldsv7g7m-fastfetch-2.65.1 \
  /nix/store/lz7da4rribbmxg9474nbp5brv6v59i21-fastfetch-unwrapped-2.65.1-man \
  /nix/store/f7yklq5g6sk8q75jn8j30h7lxynlhh0w-fetch-2.1.0 \
  /nix/store/lz7da4rribbmxg9474nbp5brv6v59i21-fastfetch-unwrapped-2.65.1-man \
  /nix/store/xqwnkynff9qffdq5kiaxzzj6w5mil57f-fastfetch-unwrapped-2.65.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fl2bv7gkknvaay6why6biyp2s2b7bn1f-fastfetch-unwrapped-2.65.1-man \
  /nix/store/xcm8fq33sgfdjvvnzb566v97w30xdkyf-fastfetch-2.65.1 \
  /nix/store/14mfa87vig8wnl00kdx14rqxif6xfkzk-fastfetch-unwrapped-2.65.1 \
  /nix/store/59hbv4r3pdfp62nln73cdmrz5f9rw797-fetch-2.1.0 \
  /nix/store/fl2bv7gkknvaay6why6biyp2s2b7bn1f-fastfetch-unwrapped-2.65.1-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q0rrcdnkjcs60qzfv3jsw96rr422c2az-fastfetch-unwrapped-2.65.1-man \
  /nix/store/q0rrcdnkjcs60qzfv3jsw96rr422c2az-fastfetch-unwrapped-2.65.1-man \
  /nix/store/kya08cga1429m6l6y9wxdnif86y3g1vj-fastfetch-2.65.1 \
  /nix/store/aij3r48wqz5jif66jw01ly8xhy6ssv2m-fastfetch-unwrapped-2.65.1
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- fastfetch
- fastfetch-unwrapped
- fetch

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- fastfetch
- fastfetch-unwrapped
- fetch

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- fastfetch
- fastfetch-unwrapped
