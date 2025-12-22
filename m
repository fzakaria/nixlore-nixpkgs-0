From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rigour: 1.5.0 -> 1.6.0
Date: Mon, 22 Dec 2025 21:13:00 +0000
Message-ID: <473173.c3684194963@nixpkgs.nixlore.dev>
In-Reply-To: <473173@nixpkgs.nixlore.dev>
References: <473173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473173#issuecomment-3684194963
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473173`
Commit: [`a1af73de95f439a64fe0e9cc6be15074b50a245a`](https://github.com/NixOS/nixpkgs/commit/a1af73de95f439a64fe0e9cc6be15074b50a245a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1af73de95f439a64fe0e9cc6be15074b50a245a..pull/473173/head))
Merge: [`f939b3bd64a7cf61d09f7c821f69e44674c49600`](https://github.com/NixOS/nixpkgs/commit/f939b3bd64a7cf61d09f7c821f69e44674c49600)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20443904201

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473173-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wjpskrzq43yq8kj17b1pmbykbdz1p4wx-python3.12-rigour-1.6.0 \
  /nix/store/1c1mj4pd1mrc219hbw7dzaa0p5rgyn8j-python3.12-rigour-1.6.0-dist \
  /nix/store/yjhaw23r6ixk38rf94rn56b5n4p6sicw-python3.13-rigour-1.6.0 \
  /nix/store/5d99mcap33gmdmha1z052jg8wrgymcfw-python3.13-rigour-1.6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473173-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6018zbghyqdfv94bl05ysvwlw34w71p3-python3.12-rigour-1.6.0 \
  /nix/store/mqxh9v1zq4vacd3bcnwcjirhl7qq8fyf-python3.12-rigour-1.6.0-dist \
  /nix/store/64xin2rr1c73q3k9vincrxgm8260dgis-python3.13-rigour-1.6.0 \
  /nix/store/9ng1wczaanbinca67nfs27g022w6xa9s-python3.13-rigour-1.6.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473173-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3waxyy4na0mll9hqchnf5ksh4zjh83xc-python3.12-rigour-1.6.0 \
  /nix/store/skbzargfjmdfifxmlhjyxl0j4kn70cfs-python3.12-rigour-1.6.0-dist \
  /nix/store/ypmh7h3nkri48mmkxhf1armk352gjl3k-python3.13-rigour-1.6.0 \
  /nix/store/1lsrw911qhhj7cjs3shj1ws1mvx2vigd-python3.13-rigour-1.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473173-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ibadfadkz7h7yg6z0kjy5ycf2b5fjs3i-python3.12-rigour-1.6.0 \
  /nix/store/hhlzyjgmnp1hzh5zz89n1ph327d5fxq7-python3.12-rigour-1.6.0-dist \
  /nix/store/adgn79faf8qj7dmr6d42cscxg7v8i48n-python3.13-rigour-1.6.0 \
  /nix/store/km958xhimldqg78h8chnc99i944mdzyq-python3.13-rigour-1.6.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.rigour
- python312Packages.rigour.dist
- python313Packages.rigour
- python313Packages.rigour.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.rigour
- python312Packages.rigour.dist
- python313Packages.rigour
- python313Packages.rigour.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.rigour
- python312Packages.rigour.dist
- python313Packages.rigour
- python313Packages.rigour.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.rigour
- python312Packages.rigour.dist
- python313Packages.rigour
- python313Packages.rigour.dist
