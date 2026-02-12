From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.formulae: 0.6.1 -> 0.6.2
Date: Thu, 12 Feb 2026 00:08:14 +0000
Message-ID: <488250.c3887910107@nixpkgs.nixlore.dev>
In-Reply-To: <488250@nixpkgs.nixlore.dev>
References: <488250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488250#issuecomment-3887910107
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488250`
Commit: [`87804d9c475e46b134e7e7c2104af73b27c3cac3`](https://github.com/NixOS/nixpkgs/commit/87804d9c475e46b134e7e7c2104af73b27c3cac3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87804d9c475e46b134e7e7c2104af73b27c3cac3..pull/488250/head))
Merge: [`da05f3e31d89638c7df32dbd9d6a21999f526774`](https://github.com/NixOS/nixpkgs/commit/da05f3e31d89638c7df32dbd9d6a21999f526774)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21927810443

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488250-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yb6bmc3q7lq045jkb4gcq6i2p3f2v4q5-python3.13-bambi-0.17.2 \
  /nix/store/cz3lj38jw8vap1198z38bzqg2v40bqsz-python3.13-bambi-0.17.2-dist \
  /nix/store/s4hbhrkpwyz8yyc77d5slnwrd209w8bf-python3.13-formulae-0.6.2 \
  /nix/store/izfzs8zd9kxgf8nd65g3ygfm0hak93s4-python3.13-formulae-0.6.2-dist \
  /nix/store/sm9hqn2n6i4ncjh0lidmmdxiivr7h1hm-python3.14-formulae-0.6.2 \
  /nix/store/fhg0lprdfb120nv5zrcq6dfjxg7rzjsb-python3.14-formulae-0.6.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488250-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rjkfq5l6pgk7r4a81i0w6zz5s2q6y6ak-python3.13-bambi-0.17.2 \
  /nix/store/li9cnwiny1mhigfrsgrq50mmvsvxyzjp-python3.13-bambi-0.17.2-dist \
  /nix/store/sk98innzkcjy21pzpxfhr8v2vb0vg7jd-python3.13-formulae-0.6.2 \
  /nix/store/80kqqsc3kagr94j3ng19csjmgncpj97v-python3.13-formulae-0.6.2-dist \
  /nix/store/30mj8ff5m0g48h5m8qpwc56lxs838lga-python3.14-formulae-0.6.2 \
  /nix/store/kqwlq47mkk38rddwwjpchgk5b3hlqlzx-python3.14-formulae-0.6.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488250-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p67y9wby2lkv48a9iva1ywdvdnqvjlx4-python3.13-formulae-0.6.2 \
  /nix/store/ww43sgpxp5wv2jvfv5gwl1xdn4mss7ry-python3.13-formulae-0.6.2-dist \
  /nix/store/wpxgs51zyanvs5kjx77c508qzm37rnrn-python3.14-formulae-0.6.2 \
  /nix/store/8qpq5dxb6kclnrjsvrp3b9x8hrlp4ww9-python3.14-formulae-0.6.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488250-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pxvvjqn994ibm86nazysimmqlnzmfyal-python3.13-formulae-0.6.2 \
  /nix/store/yvav5aw1d534p4x0zhk03czydj132mv4-python3.13-formulae-0.6.2-dist \
  /nix/store/lh3ir4ijn0sklbya09bgqgfxdwghrnw9-python3.14-formulae-0.6.2 \
  /nix/store/9dir1n470bvgvckjzzlfgdjsw6axw37r-python3.14-formulae-0.6.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.formulae
- python313Packages.formulae.dist
- python314Packages.formulae
- python314Packages.formulae.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.formulae
- python313Packages.formulae.dist
- python314Packages.formulae
- python314Packages.formulae.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.formulae
- python313Packages.formulae.dist
- python314Packages.formulae
- python314Packages.formulae.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.formulae
- python313Packages.formulae.dist
- python314Packages.formulae
- python314Packages.formulae.dist
