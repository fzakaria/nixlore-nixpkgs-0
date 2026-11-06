From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.findpython: 0.8.0 -> 0.9.0
Date: Fri, 06 Nov 2026 03:32:44 +0000
Message-ID: <582946.c6676135962@nixpkgs.nixlore.dev>
In-Reply-To: <582946@nixpkgs.nixlore.dev>
References: <582946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582946#issuecomment-6676135962
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582946`
Commit: [`3c8ff299167207bada5e58b96846ded962d9e81a`](https://github.com/NixOS/nixpkgs/commit/3c8ff299167207bada5e58b96846ded962d9e81a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c8ff299167207bada5e58b96846ded962d9e81a..pull/582946/head))
Merge: [`9bb0a6d660621d7f5b5844937f0a202f629388f7`](https://github.com/NixOS/nixpkgs/commit/9bb0a6d660621d7f5b5844937f0a202f629388f7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42156670939/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zsjj18cn8lzhsaw01swhqcslfr81m2rf-python3.14-findpython-0.9.0 \
  /nix/store/msxhz1x0cvmbx5d114fd9frjjzq7c35y-python3.14-findpython-0.9.0-dist \
  /nix/store/561l1zpr2myiarw7d37xnv3ndbp48q6m-python3.13-findpython-0.9.0 \
  /nix/store/ikcq3nfyy23wvpv63816vwwzz3xirrsy-pdm-2.27.0-dist \
  /nix/store/b808khcy450g8m3lr38f4nk2g44232b7-python3.13-findpython-0.9.0-dist \
  /nix/store/fpcsfv0g3d9z4appgypbj8vzz36j09jz-pdm-2.27.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/is11gq97lvjr21r38axdscm2j8qnmpjp-python3.13-findpython-0.9.0-dist \
  /nix/store/116y5m5hij3kj69my04xmr38gd29ah3n-python3.13-findpython-0.9.0 \
  /nix/store/cgc2kpj9g8fafyqvkkm7v55z95xlw8m6-pdm-2.27.0-dist \
  /nix/store/ddw3w5kfifh2l901krkmsxvs3mmlqzdf-pdm-2.27.0 \
  /nix/store/bfavqack4a49rj1h1drxipxm90d5fdjn-python3.14-findpython-0.9.0 \
  /nix/store/ks1dgn835kfcrsryc017qgcnxn3am6gc-python3.14-findpython-0.9.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ax7582k5ikhbnsa4fq08bda2l77s4kbp-pdm-2.27.0-dist \
  /nix/store/5q8lgfvz1vi48rjlbf23q8xlby2finkh-python3.14-findpython-0.9.0 \
  /nix/store/6f4gid4ss7d0massz300qrw7a7j5nd0m-python3.13-findpython-0.9.0-dist \
  /nix/store/gh1f967rsbmvvwfrcf076zv4zq0bwq5x-python3.13-findpython-0.9.0 \
  /nix/store/907jy7i68sssqgrn1sbi05wrj8wysvd9-python3.14-findpython-0.9.0-dist \
  /nix/store/km04l3smc2byipgsnjshh6pfpmxkj055-pdm-2.27.0
```
---
### `x86_64-linux`

  :x: 6 packages failed to build:

- poetry
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poeblix
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-shell

  :white_check_mark: 3 packages built:

- python314Packages.findpython
- pdm
- python313Packages.findpython

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- poetryPlugins.poeblix
- poetryPlugins.poetry-plugin-export
- poetry
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-up

  :white_check_mark: 3 packages built:

- python314Packages.findpython
- python313Packages.findpython
- pdm

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- poetry
- poetryPlugins.poeblix
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up

  :white_check_mark: 3 packages built:

- pdm
- python313Packages.findpython
- python314Packages.findpython
