From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vesktop: 1.6.5-unstable-2026-07-16 -> 1.7.2
Date: Tue, 01 Dec 2026 22:55:00 +0000
Message-ID: <596317.c7328499950@nixpkgs.nixlore.dev>
In-Reply-To: <596317@nixpkgs.nixlore.dev>
References: <596317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596317#issuecomment-7328499950
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596317`
Commit: [`8b2b4096cf6c1df0923b41e868e069aea4f1ed2c`](https://github.com/NixOS/nixpkgs/commit/8b2b4096cf6c1df0923b41e868e069aea4f1ed2c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b2b4096cf6c1df0923b41e868e069aea4f1ed2c..pull/596317/head))
Merge: [`6977ffa27164ed428d5a4b60bc515a6024b0852a`](https://github.com/NixOS/nixpkgs/commit/6977ffa27164ed428d5a4b60bc515a6024b0852a)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/46763578396/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/jwvyn9azdkf5y9jjhh0c5gkqjl3bx12x-vesktop-1.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/7072ng0qxamjq532l4pdmx2sxs9n1cpf-vesktop-1.7.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/iardk2r775nyp94p9r3iw711bmy1jfgc-vesktop-1.7.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- vesktop

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- vesktop

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vesktop
