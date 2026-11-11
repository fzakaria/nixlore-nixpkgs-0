From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.phx-class-registry: 5.2.2 -> 6.0.0
Date: Wed, 11 Nov 2026 13:31:22 +0000
Message-ID: <585355.c6797188077@nixpkgs.nixlore.dev>
In-Reply-To: <585355@nixpkgs.nixlore.dev>
References: <585355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585355#issuecomment-6797188077
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585355`
Commit: [`6117214087603e7f429af4410276289914491dd3`](https://github.com/NixOS/nixpkgs/commit/6117214087603e7f429af4410276289914491dd3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6117214087603e7f429af4410276289914491dd3..pull/585355/head))
Merge: [`fe892103c76a7927a9b47e65fd9e82dcc6a66a69`](https://github.com/NixOS/nixpkgs/commit/fe892103c76a7927a9b47e65fd9e82dcc6a66a69)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43028681649/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zxzm1bc7559m0mw2mr9pa4ab45a5fhhg-python3.14-phx-class-registry-6.0.0-dist \
  /nix/store/x5cxx5pm9nlpqynns7xqmqfy3mg5gjap-python3.13-phx-class-registry-6.0.0 \
  /nix/store/6pw9xsp5f5r9ahadnj4symh87vvdkx45-python3.13-phx-class-registry-6.0.0-dist \
  /nix/store/iwkag9bfb7sfhdnmdxycdlhnc9a245cv-python3.14-phx-class-registry-6.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i635ivzs74z7pjw3lsbxs8c9nhjf26bd-python3.13-phx-class-registry-6.0.0-dist \
  /nix/store/m7nfnv32dw3i0219rd8wqd7vq0zh9qjj-python3.14-phx-class-registry-6.0.0 \
  /nix/store/as21ax9y2iv9ham21nlgidk6mh6ighi4-python3.14-phx-class-registry-6.0.0-dist \
  /nix/store/5423vxffgs66i7685pvrvprl0mzn0h13-python3.13-phx-class-registry-6.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3h869h8rlfs1n0z983vxncna41s9x07x-python3.14-phx-class-registry-6.0.0 \
  /nix/store/vvd7jhasvichkgyf3yz51imw2f9hvdbx-python3.13-phx-class-registry-6.0.0 \
  /nix/store/a7b5pdcwjnyc2vyr83icdfmfl28sikjh-python3.14-phx-class-registry-6.0.0-dist \
  /nix/store/ibr66w4m4zanfwa0q82q968y7fpr3zwq-python3.13-phx-class-registry-6.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.phx-class-registry
- python314Packages.phx-class-registry

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.phx-class-registry
- python313Packages.phx-class-registry

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.phx-class-registry
- python314Packages.phx-class-registry
