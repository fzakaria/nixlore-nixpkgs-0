From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anchor: 1.2.1 -> 1.2.2
Date: Fri, 30 Oct 2026 07:08:33 +0000
Message-ID: <580192.c6517079573@nixpkgs.nixlore.dev>
In-Reply-To: <580192@nixpkgs.nixlore.dev>
References: <580192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580192#issuecomment-6517079573
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580192`
Commit: [`3e0bfc8f7937f1568ed6b59870245a141e49ce8c`](https://github.com/NixOS/nixpkgs/commit/3e0bfc8f7937f1568ed6b59870245a141e49ce8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e0bfc8f7937f1568ed6b59870245a141e49ce8c..pull/580192/head))
Merge: [`e66d787cdc6e0caa7354b923914e45a6304ee36d`](https://github.com/NixOS/nixpkgs/commit/e66d787cdc6e0caa7354b923914e45a6304ee36d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41016724758/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s87rx72lxdg3vb4nx8a4qgxp05v5qdbd-anchor-1.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/68iqqwmr3glk0iqcna7yxkv9f0y6zr82-anchor-1.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dgwwfidsady8mqp3izy84zinm4skmyp7-anchor-1.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- anchor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anchor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anchor
