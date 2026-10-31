From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymodes: 2.21.1 -> 3.3.0
Date: Sat, 31 Oct 2026 07:28:54 +0000
Message-ID: <510729.c6540621812@nixpkgs.nixlore.dev>
In-Reply-To: <510729@nixpkgs.nixlore.dev>
References: <510729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510729#issuecomment-6540621812
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 510729 --eval local`
Commit: [`c4b348fb2f1f53a8c33248d7b5aae0f9a01044da`](https://github.com/NixOS/nixpkgs/commit/c4b348fb2f1f53a8c33248d7b5aae0f9a01044da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4b348fb2f1f53a8c33248d7b5aae0f9a01044da..pull/510729/head))
Merge: [`65c83272d39b504f8a5047dd32f05812f7256a90`](https://github.com/NixOS/nixpkgs/commit/65c83272d39b504f8a5047dd32f05812f7256a90)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41179547289/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vgx58cnqf5bz746ny94j86nz3jk0mmxv-python3.14-pymodes-3.3.0 \
  /nix/store/3kpjdq5i18ygpmnsrj2pdgd0n2mdi194-python3.13-pymodes-3.3.0-dist \
  /nix/store/nfw7l2aakv8rp2xydancja5my8qsxn0f-python3.14-pymodes-3.3.0-dist \
  /nix/store/im83j8d3dm70qmfs49ljcbgkj7xidmqh-python3.13-pymodes-3.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w7ylfr8xvrzhzmqnz8kc99l9fqq9a7sv-python3.14-pymodes-3.3.0-dist \
  /nix/store/wy62brdrw2yf704966099x122xln5h7d-python3.13-pymodes-3.3.0 \
  /nix/store/n9qyb46rndl6c1mpslh0d3lw43y2mg4c-python3.13-pymodes-3.3.0-dist \
  /nix/store/rzfd6lnaw58mrnvv5iwwm371sgsd9jcp-python3.14-pymodes-3.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r02v8qm8bms04iwkkz410dwlwlx84d90-python3.14-pymodes-3.3.0-dist \
  /nix/store/fww0gv8p2q2lp5bn0w1jv9fpi8qax48l-python3.13-pymodes-3.3.0 \
  /nix/store/nlb4hk8dfrdi43p69vbc06bwwjqywf2c-python3.14-pymodes-3.3.0 \
  /nix/store/5lj6sgklhfskmdhnrnld0blqkxba3l5j-python3.13-pymodes-3.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pymodes
- python313Packages.pymodes

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pymodes
- python313Packages.pymodes

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pymodes
- python314Packages.pymodes
