From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: 19613 -> 19678
Date: Mon, 09 Nov 2026 20:19:45 +0000
Message-ID: <585670.c6750452643@nixpkgs.nixlore.dev>
In-Reply-To: <585670@nixpkgs.nixlore.dev>
References: <585670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585670#issuecomment-6750452643
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 585670`
Commit: [`cae99504749bf5f3beb53a287a1cb57e4130afdd`](https://github.com/NixOS/nixpkgs/commit/cae99504749bf5f3beb53a287a1cb57e4130afdd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cae99504749bf5f3beb53a287a1cb57e4130afdd..pull/585670/head))
Merge: [`767d43a184413f8034ce20a399c89f7758cd20b8`](https://github.com/NixOS/nixpkgs/commit/767d43a184413f8034ce20a399c89f7758cd20b8)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/42690324234/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/2n1sb2aw4jiwsz17y7xq5b5mj0rklxzc-josm-19678
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/3n1hz0n7hya4hvfs88412bg86yj7f4ws-josm-19678
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/b30igykrmska5xks3wax4iix76rlwrq1-josm-19678
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- josm

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- josm

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- josm
