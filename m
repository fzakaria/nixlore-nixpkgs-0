From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdist: migration to pyproject
Date: Fri, 15 May 2026 02:15:37 +0000
Message-ID: <519575.c4456303919@nixpkgs.nixlore.dev>
In-Reply-To: <519575@nixpkgs.nixlore.dev>
References: <519575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519575#issuecomment-4456303919
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519575`
Commit: [`3a08376444407e4bef0b119606119d8a3379b3e5`](https://github.com/NixOS/nixpkgs/commit/3a08376444407e4bef0b119606119d8a3379b3e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a08376444407e4bef0b119606119d8a3379b3e5..pull/519575/head))
Merge: [`a30dfae283febe436320b3edfd15790d1733f578`](https://github.com/NixOS/nixpkgs/commit/a30dfae283febe436320b3edfd15790d1733f578)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25896368466

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519575-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7kbvz1a1b1dxj1x28kpb37pl53rnxhzx-cdist-7.0.0 \
  /nix/store/1ds0zxgh5pddnbgwcbn9bdj6dsp8gmp3-cdist-7.0.0-dist \
  /nix/store/qka2nq65hdfa6m4rffibpmvxdjrrpz53-cdist-7.0.0-doc \
  /nix/store/3mnk9ibvnj19wksm2hksdcm3ifl9xggh-cdist-7.0.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519575-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kzxs194jj3rn0b1bw3c5cgfzylfgw9wl-cdist-7.0.0 \
  /nix/store/aw9sr6w3cykzk118vn58i890as9c2ad7-cdist-7.0.0-dist \
  /nix/store/qrjcpjbg4c22bgp5nf37rdiy048z286l-cdist-7.0.0-doc \
  /nix/store/iv8lmxxw9pn0x1n3204v2xlx6qxd1yvk-cdist-7.0.0-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519575-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wisfgfcqywn3zw4f6ybszq2sfwn17nkp-cdist-7.0.0 \
  /nix/store/54x142kvrvrmcgrqavxnfcba970mais9-cdist-7.0.0-dist \
  /nix/store/k9gzkx9q8rrpp1fp95yb9lpgc8abls9i-cdist-7.0.0-doc \
  /nix/store/0ym996ds6i6qinzsk5bm3y1ybcspk8z5-cdist-7.0.0-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519575-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dnfzwqgrq2rj1q1aa27jpdw150kb0423-cdist-7.0.0 \
  /nix/store/hg49031j60ypmp7s2zv2zhf5bikv4m46-cdist-7.0.0-dist \
  /nix/store/kf04bpg221ic6bk80j5d0cxzslfka486-cdist-7.0.0-doc \
  /nix/store/mjzb7pkc3lzffyg6djl2zk4pdsp1xja4-cdist-7.0.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cdist
- cdist.dist
- cdist.doc
- cdist.man

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- cdist
- cdist.dist
- cdist.doc
- cdist.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- cdist
- cdist.dist
- cdist.doc
- cdist.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- cdist
- cdist.dist
- cdist.doc
- cdist.man
