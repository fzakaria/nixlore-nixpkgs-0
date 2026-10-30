From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy-pkuseg: 1.0.1 -> 1.0.2
Date: Fri, 30 Oct 2026 08:33:40 +0000
Message-ID: <579832.c6518576506@nixpkgs.nixlore.dev>
In-Reply-To: <579832@nixpkgs.nixlore.dev>
References: <579832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579832#issuecomment-6518576506
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579832`
Commit: [`e565102d8f40207ebd5159447745320ca95edffc`](https://github.com/NixOS/nixpkgs/commit/e565102d8f40207ebd5159447745320ca95edffc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e565102d8f40207ebd5159447745320ca95edffc..pull/579832/head))
Merge: [`4a2fa2a046679c23c6c6f0f136b541542f455d1b`](https://github.com/NixOS/nixpkgs/commit/4a2fa2a046679c23c6c6f0f136b541542f455d1b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41025181423/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/037x9938kgs3qb5n463mkfcdwniwjc3s-python3.13-spacy-pkuseg-1.0.2-dist \
  /nix/store/f0mmbqh8k398vjxx1p30k44q2zcm1qii-python3.14-spacy-pkuseg-1.0.2 \
  /nix/store/hx9w58jn14f9g5p2l880qb1jv4sd2jgr-python3.13-spacy-pkuseg-1.0.2 \
  /nix/store/hfszpbxyaqzjfp9c2406xqw5ls4w8axw-python3.14-spacy-pkuseg-1.0.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6jr6ylmscnangsyjwmhc8116vsj6yj5d-python3.13-spacy-pkuseg-1.0.2-dist \
  /nix/store/ps4375zg5p4j9xlw5bvih3p8yq04gp34-python3.13-spacy-pkuseg-1.0.2 \
  /nix/store/bkll1h69kfg6pzvwfcyj7zwjhh76y88z-python3.14-spacy-pkuseg-1.0.2-dist \
  /nix/store/4d9p48pk1nni7rxi1y751q6cbpk9sq2h-python3.14-spacy-pkuseg-1.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fz8xwgsnad92s2g8qvxqn8h6fx7ggwl5-python3.13-spacy-pkuseg-1.0.2 \
  /nix/store/ha5cq4ijrvp89mwrvcjw0j3m46r77xpd-python3.14-spacy-pkuseg-1.0.2-dist \
  /nix/store/kxfsjlrabhnsshvf336s9nkmh32k9bh1-python3.14-spacy-pkuseg-1.0.2 \
  /nix/store/6yp9p8zg2ha18322mqb4sxn0gbfmbd02-python3.13-spacy-pkuseg-1.0.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.spacy-pkuseg
- python313Packages.spacy-pkuseg

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.spacy-pkuseg
- python313Packages.spacy-pkuseg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.spacy-pkuseg
- python314Packages.spacy-pkuseg
