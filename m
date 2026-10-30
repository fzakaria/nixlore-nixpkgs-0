From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textual-textarea: 0.18.5 -> 0.19.0
Date: Fri, 30 Oct 2026 07:24:28 +0000
Message-ID: <580256.c6517315959@nixpkgs.nixlore.dev>
In-Reply-To: <580256@nixpkgs.nixlore.dev>
References: <580256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580256#issuecomment-6517315959
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580256`
Commit: [`056e6b38e1697406b458b5dc14a47c60beb06f2a`](https://github.com/NixOS/nixpkgs/commit/056e6b38e1697406b458b5dc14a47c60beb06f2a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/056e6b38e1697406b458b5dc14a47c60beb06f2a..pull/580256/head))
Merge: [`434087146d40d9e25bb2e55c3198202c95f0643c`](https://github.com/NixOS/nixpkgs/commit/434087146d40d9e25bb2e55c3198202c95f0643c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41015566005/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q9gq7kxpvfxvgy7s7dcn01gzdbiqd0by-python3.13-textual-textarea-0.19.0 \
  /nix/store/wdx7b4339rpwyn4p7mj7j9zr9caby71n-python3.13-textual-textarea-0.19.0-dist \
  /nix/store/w3293k9i1dnbicwsqnmybqbzfpfj9fl8-python3.14-textual-textarea-0.19.0-dist \
  /nix/store/5i3iwv74f4r3idx4kanjqxvw5avvx37a-python3.14-textual-textarea-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ca4rbn49m7d30xhcbrrn4p146mdwk4g-python3.13-textual-textarea-0.19.0-dist \
  /nix/store/wjhi1snsdadzgbd2cqd4swad051ghy49-python3.14-textual-textarea-0.19.0-dist \
  /nix/store/95fvik7nidwb93yq2h58hwa3l6njq802-python3.13-textual-textarea-0.19.0 \
  /nix/store/8y62nplj701p48n66lyq3kar78wh365r-python3.14-textual-textarea-0.19.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8k1qz27m1sy0j9f0sbfbj2qcf1dqr7ap-python3.13-textual-textarea-0.19.0-dist \
  /nix/store/iggjkmk0akazivs5rlgmj4fgby5p86hi-python3.14-textual-textarea-0.19.0-dist \
  /nix/store/mdhhfd2w2n6rpgpc7i237r4mx1qx5mmj-python3.13-textual-textarea-0.19.0 \
  /nix/store/n1ymwx0rz1zafxg2n0mq2jvd0z6q8mh3-python3.14-textual-textarea-0.19.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- harlequin

  :white_check_mark: 2 packages built:

- python313Packages.textual-textarea
- python314Packages.textual-textarea

---
### `aarch64-linux`

  :x: 1 package failed to build:

- harlequin

  :white_check_mark: 2 packages built:

- python314Packages.textual-textarea
- python313Packages.textual-textarea

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- harlequin

  :white_check_mark: 2 packages built:

- python313Packages.textual-textarea
- python314Packages.textual-textarea
