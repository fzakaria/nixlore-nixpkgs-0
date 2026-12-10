From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-vault: 1.3.11 -> 1.4.0
Date: Thu, 10 Dec 2026 11:31:34 +0000
Message-ID: <600194.c7584537579@nixpkgs.nixlore.dev>
In-Reply-To: <600194@nixpkgs.nixlore.dev>
References: <600194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600194#issuecomment-7584537579
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600194`
Commit: [`fb8f63cae2b11792c86feb658cfd9e49e8a06179`](https://github.com/NixOS/nixpkgs/commit/fb8f63cae2b11792c86feb658cfd9e49e8a06179) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb8f63cae2b11792c86feb658cfd9e49e8a06179..pull/600194/head))
Merge: [`bc51a2a97148ee5f987f90e3db874dcee7ee014e`](https://github.com/NixOS/nixpkgs/commit/bc51a2a97148ee5f987f90e3db874dcee7ee014e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48495061665/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5jag04q1ga0m36vzxqxqf5nfmb6g2ar8-ssh-vault-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q1jxhqbz4krhjrs1p4y384zav72107al-ssh-vault-1.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ssh-vault

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ssh-vault

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ssh-vault
