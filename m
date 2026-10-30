From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages-cli: 1.11.2 -> 1.12.1
Date: Fri, 30 Oct 2026 05:56:13 +0000
Message-ID: <580607.c6516077064@nixpkgs.nixlore.dev>
In-Reply-To: <580607@nixpkgs.nixlore.dev>
References: <580607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580607#issuecomment-6516077064
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580607`
Commit: [`0becba0cde01733b240b4612188a51f0ced6b853`](https://github.com/NixOS/nixpkgs/commit/0becba0cde01733b240b4612188a51f0ced6b853) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0becba0cde01733b240b4612188a51f0ced6b853..pull/580607/head))
Merge: [`84085b696af2e68aa7bc76ec3509b480b94078ac`](https://github.com/NixOS/nixpkgs/commit/84085b696af2e68aa7bc76ec3509b480b94078ac)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41008140048/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/515gg9p32vzxs6fywfkv1aivczm40rly-git-pages-cli-1.12.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jgrbnl5lmn2wpkciiq0qx72xf526jz4g-git-pages-cli-1.12.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n3babj8xvh8hhrs8s9zc4inp5x44dzn0-git-pages-cli-1.12.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- git-pages-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- git-pages-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- git-pages-cli
