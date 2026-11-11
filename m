From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages-cli: 1.12.1 -> 1.13.1
Date: Wed, 11 Nov 2026 11:41:14 +0000
Message-ID: <586155.c6794847985@nixpkgs.nixlore.dev>
In-Reply-To: <586155@nixpkgs.nixlore.dev>
References: <586155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586155#issuecomment-6794847985
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586155`
Commit: [`4d47f03d9cd915901091141d06d18af590708ab1`](https://github.com/NixOS/nixpkgs/commit/4d47f03d9cd915901091141d06d18af590708ab1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d47f03d9cd915901091141d06d18af590708ab1..pull/586155/head))
Merge: [`7b301216f8a949f0a072e635e640c140da838c34`](https://github.com/NixOS/nixpkgs/commit/7b301216f8a949f0a072e635e640c140da838c34)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43013339066/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wp4xis9kxjrr04issrscgsfwz25bg9pf-git-pages-cli-1.13.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6idwl12b8p09081jm0rb6ign7f68xnyd-git-pages-cli-1.13.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ldmadx2jkbywh2g8z6glpb5l6fnvx09s-git-pages-cli-1.13.1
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
