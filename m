From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strictdoc: 0.10.1 -> 0.18.1
Date: Mon, 02 Mar 2026 22:16:23 +0000
Message-ID: <495782.c3987238089@nixpkgs.nixlore.dev>
In-Reply-To: <495782@nixpkgs.nixlore.dev>
References: <495782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495782#issuecomment-3987238089
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495782`
Commit: [`feed1c9e586f96f308980a8ff93692507f1c8a54`](https://github.com/NixOS/nixpkgs/commit/feed1c9e586f96f308980a8ff93692507f1c8a54) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/feed1c9e586f96f308980a8ff93692507f1c8a54..pull/495782/head))
Merge: [`ede3047e6f7b417b925e461ff5ae8f5e74fa2179`](https://github.com/NixOS/nixpkgs/commit/ede3047e6f7b417b925e461ff5ae8f5e74fa2179)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22597990247

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495782-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9jz595sb9zcrjqjx53vzsp42lwpai5ky-python3.13-html2pdf4doc-0.0.31 \
  /nix/store/sxj18p11w77ra69amj3fq2g7b6zcm25p-python3.13-html2pdf4doc-0.0.31-dist \
  /nix/store/c3fhs0l04s0krq6nbc43rcm4q5932b7z-python3.14-html2pdf4doc-0.0.31 \
  /nix/store/y2va1kmdr0h0nqr5hj19fl0w5agy3rjs-python3.14-html2pdf4doc-0.0.31-dist \
  /nix/store/yv6zv184ymwx6fpycxzz2wwq5ffgxz9a-strictdoc-0.18.1 \
  /nix/store/dhk9n2gy0iqg88g75mzjfdrbbsgw06wk-strictdoc-0.18.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495782-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5r7jzqvzfnjpryzm8s5klrjyql4g8zfi-python3.13-html2pdf4doc-0.0.31 \
  /nix/store/vky37rb59z2692prmmq12gay4z26kivi-python3.13-html2pdf4doc-0.0.31-dist \
  /nix/store/i4ffx9i8wzlz10hsikxny90vvkgxwicp-python3.14-html2pdf4doc-0.0.31 \
  /nix/store/s2xixv250xrc4789ylcxmxyxq3sjavy9-python3.14-html2pdf4doc-0.0.31-dist \
  /nix/store/y9afnp4s8id46x1jc0p7ic2sc0vmkw96-strictdoc-0.18.1 \
  /nix/store/g9nwhnsgawlkldaypy2ifmyf1q8v1q3d-strictdoc-0.18.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.html2pdf4doc
- python313Packages.html2pdf4doc.dist
- python314Packages.html2pdf4doc
- python314Packages.html2pdf4doc.dist
- strictdoc
- strictdoc.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.html2pdf4doc
- python313Packages.html2pdf4doc.dist
- python314Packages.html2pdf4doc
- python314Packages.html2pdf4doc.dist
- strictdoc
- strictdoc.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
