From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.obspy: 1.5.1 -> 1.5.2
Date: Sun, 22 Nov 2026 08:22:19 +0000
Message-ID: <591625.c7076477036@nixpkgs.nixlore.dev>
In-Reply-To: <591625@nixpkgs.nixlore.dev>
References: <591625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591625#issuecomment-7076477036
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591625`
Commit: [`a03d84b74b24d7fdd332f86cef643a80969d02a1`](https://github.com/NixOS/nixpkgs/commit/a03d84b74b24d7fdd332f86cef643a80969d02a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a03d84b74b24d7fdd332f86cef643a80969d02a1..pull/591625/head))
Merge: [`d267ce3222cffe791886662f909e45b71bc71340`](https://github.com/NixOS/nixpkgs/commit/d267ce3222cffe791886662f909e45b71bc71340)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45000249251/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gbsgf0gxig892rlbhxis039nywaj5hbl-python3.14-obspy-1.5.2 \
  /nix/store/35pzjsziyg09ac3jm5dxyl6csyaxvmaz-python3.14-pyseries-1.0.26 \
  /nix/store/fhg1gsw7b5gwwszp6fscrf23y8ziy2gy-python3.13-pyseries-1.0.26 \
  /nix/store/8krh8nrdf49npvnhnp3asn2ikv42qjy0-python3.13-obspy-1.5.2 \
  /nix/store/7vzmgv4mrwjxla750rlryf31b622pxmr-python3.14-pyseries-1.0.26-dist \
  /nix/store/gknwp6x180q25f46s2j5l5cr2p2kinrn-python3.14-obspy-1.5.2-dist \
  /nix/store/xfznzlqc9q0in8dkhsykvchadkkdqb38-python3.13-obspy-1.5.2-dist \
  /nix/store/fq20naicf3rjzicxix9fh553q3dcsr8k-python3.13-pyseries-1.0.26-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jzzdkzqcdifkg4gnsjk5mjahpzk8ili0-python3.14-obspy-1.5.2-dist \
  /nix/store/rjrzfs4sb4zqahkix7d92xppr2f8lsk6-python3.14-obspy-1.5.2 \
  /nix/store/128pih36p5pqpvsn08p409v9bfzcmd87-python3.14-pyseries-1.0.26-dist \
  /nix/store/fi456ylz7fw4am987h1kz0a9rsd8bnr6-python3.13-pyseries-1.0.26 \
  /nix/store/vih8h8sfk5jq09wwqxph5ml5qhaxav0p-python3.14-pyseries-1.0.26 \
  /nix/store/4mdqb5iza9dqjj5akcjy46k7na6nfrpw-python3.13-obspy-1.5.2 \
  /nix/store/vjcilx94403bnhqfxijjpdp369hyii74-python3.13-obspy-1.5.2-dist \
  /nix/store/mpc2n8s4z1jp6pmy9gifpbxk7ql3ymni-python3.13-pyseries-1.0.26-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yvjx04ngan1qdnlz6xah73cjm3n4yqaz-python3.14-pyseries-1.0.26-dist \
  /nix/store/l2g4r2lc2a27sblgd6qmxlypn51jbfzy-python3.13-pyseries-1.0.26-dist \
  /nix/store/nhm76c9z1kdag9k5dk6yci22dqqmr2cj-python3.14-pyseries-1.0.26 \
  /nix/store/aiarm7wldfcxl26y2x3jh32vrf73i432-python3.14-obspy-1.5.2 \
  /nix/store/bqgzgqi68xgkffr3hd2zdcw4lfg2krv9-python3.13-obspy-1.5.2-dist \
  /nix/store/nlr7vx2i4cfsr0q0wq9h3bvdsxs269rl-python3.13-pyseries-1.0.26 \
  /nix/store/hy6jx0xjkp4kfhi1b8js730lrapmh0j6-python3.13-obspy-1.5.2 \
  /nix/store/x9yh0fgicfw98zqrsiws11hvg3gqy60f-python3.14-obspy-1.5.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.obspy
- python313Packages.pyseries
- python314Packages.obspy
- python314Packages.pyseries

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.obspy
- python313Packages.pyseries
- python314Packages.obspy
- python314Packages.pyseries

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.obspy
- python313Packages.pyseries
- python314Packages.obspy
- python314Packages.pyseries
