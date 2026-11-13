From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycrdt-websocket: 0.16.8 -> 0.16.9
Date: Fri, 13 Nov 2026 07:27:52 +0000
Message-ID: <587440.c6846922360@nixpkgs.nixlore.dev>
In-Reply-To: <587440@nixpkgs.nixlore.dev>
References: <587440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587440#issuecomment-6846922360
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587440`
Commit: [`3d4b7b277e7f5e8275721a2d4fffacbad9b08830`](https://github.com/NixOS/nixpkgs/commit/3d4b7b277e7f5e8275721a2d4fffacbad9b08830) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d4b7b277e7f5e8275721a2d4fffacbad9b08830..pull/587440/head))
Merge: [`0c0e6fedb98fc633ebf44096d46534491073ef19`](https://github.com/NixOS/nixpkgs/commit/0c0e6fedb98fc633ebf44096d46534491073ef19)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43384876465/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y08vmzq5v16pbh0zmhqaansvrpl7gj0f-python3.14-jupyter-collaboration-5.0.4-dist \
  /nix/store/3r80yyyhf4j6grha23ip07myg0bj1b5d-python3.13-pycrdt-websocket-0.16.9 \
  /nix/store/s0x9p77b4fyq3awdbgf0c4xrsz3l9avf-python3.14-jupyter-collaboration-5.0.4 \
  /nix/store/36iab8fgd596j6g0jps8mpznbr032cic-python3.14-pycrdt-websocket-0.16.9 \
  /nix/store/66bmixhw8gipqlydhdcjnyfjlyf0gsgx-python3.14-pycrdt-websocket-0.16.9-dist \
  /nix/store/0jvpcvyis17r3js2xkvryf6cyr89kqnm-python3.13-jupyter-collaboration-5.0.4 \
  /nix/store/bssjv1kbabjkn44k5r2sz0zlnn65zicp-python3.14-jupyter-server-ydoc-3.0.4 \
  /nix/store/31xf83d2x076krn9hyqyfqs1jjmmqf3m-python3.13-jupyter-collaboration-5.0.4-dist \
  /nix/store/lgz61djbzqmbbcvp7y1p6mbznlnf54pg-python3.13-jupyter-server-ydoc-3.0.4-dist \
  /nix/store/1344k2jcgi5ldxdq9pflzg2p9lf5m9mw-python3.14-jupyter-server-ydoc-3.0.4-dist \
  /nix/store/8y25q59npv6z4d2jkf7papmh627jwz05-python3.13-jupyter-server-ydoc-3.0.4 \
  /nix/store/7vi0ncpa233jmx7schsak62sgl6ry8gs-python3.13-pycrdt-websocket-0.16.9-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a91p60vdxw8kxvhlf44qv9xqj504f0h8-python3.14-pycrdt-websocket-0.16.9 \
  /nix/store/p2rp0ilyrgfj1mn9g43wph6gb255n8c6-python3.14-pycrdt-websocket-0.16.9-dist \
  /nix/store/3b1hb4jxig5fbr83pizsg125fzngyzhw-python3.13-jupyter-collaboration-5.0.4 \
  /nix/store/hdnk6dxid2jqd6nm567v5g3dx8fb6j25-python3.14-jupyter-collaboration-5.0.4 \
  /nix/store/imh87ymw3m7853mjkbbp5g7w5zhqis1y-python3.13-pycrdt-websocket-0.16.9 \
  /nix/store/5jjl1mny6zbxsgqp9r0qri7nmcq48vbl-python3.13-jupyter-server-ydoc-3.0.4 \
  /nix/store/fxa7y6jdc6nx90q0sj58j797vv46cd07-python3.14-jupyter-collaboration-5.0.4-dist \
  /nix/store/fhrwfwbbcx79945jjhqa8sxpjv841nv0-python3.13-jupyter-collaboration-5.0.4-dist \
  /nix/store/zskv3j6g68fdr6knaqgrw4sd61mlpw7d-python3.13-jupyter-server-ydoc-3.0.4-dist \
  /nix/store/grs4g45h5i9dszg5ar9njddf8j6abs2i-python3.14-jupyter-server-ydoc-3.0.4 \
  /nix/store/0y8nwm682903d3sh943yrkhckrlww4pr-python3.14-jupyter-server-ydoc-3.0.4-dist \
  /nix/store/7ifk6cbvvfbz8nzz3sbfln0cm144p8vq-python3.13-pycrdt-websocket-0.16.9-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xffaab8svd9ys0dz1vv9mp77fz1lia0z-python3.14-pycrdt-websocket-0.16.9-dist \
  /nix/store/r753n4mvgfswgj7q3r2jjwrq88297iiy-python3.14-jupyter-collaboration-5.0.4 \
  /nix/store/vxn7giwxjr39px63b84rdynfs3awzja5-python3.14-jupyter-collaboration-5.0.4-dist \
  /nix/store/x3cpjf4bjcb6p4lwcjh839b2b42ahvzb-python3.14-jupyter-server-ydoc-3.0.4 \
  /nix/store/mmaf6fc5bs5p3hlw8g6pdkq3jvgjpv08-python3.13-pycrdt-websocket-0.16.9-dist \
  /nix/store/6mhf04cs5wcr3lac9bi0c09p62wr1p68-python3.13-jupyter-collaboration-5.0.4 \
  /nix/store/4dgnhbz8hcw462n70hfdhwalp3dkm1i1-python3.14-jupyter-server-ydoc-3.0.4-dist \
  /nix/store/nf6p2bwny0vg10zfg9ffa6908ahxpxxh-python3.14-pycrdt-websocket-0.16.9 \
  /nix/store/vbqc06g9alxfmawld5v6id9rga3cfvfr-python3.13-jupyter-collaboration-5.0.4-dist \
  /nix/store/h37r0d1cccjzl5nyj0r5gl5s39lw8k3h-python3.13-jupyter-server-ydoc-3.0.4 \
  /nix/store/xyabrai3qhcw6ggcwd6ck990hsgbxvrl-python3.13-pycrdt-websocket-0.16.9 \
  /nix/store/7ibm4jsal3yy70xlhgp70mx8jqdl4v3y-python3.13-jupyter-server-ydoc-3.0.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.pycrdt-websocket
- python313Packages.jupyter-server-ydoc
- python314Packages.jupyter-server-ydoc
- python314Packages.pycrdt-websocket
- python313Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.pycrdt-websocket
- python313Packages.jupyter-server-ydoc
- python314Packages.jupyter-server-ydoc
- python314Packages.pycrdt-websocket
- python314Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.jupyter-collaboration
- python313Packages.jupyter-server-ydoc
- python313Packages.pycrdt-websocket
- python314Packages.jupyter-collaboration
- python314Packages.jupyter-server-ydoc
- python314Packages.pycrdt-websocket
