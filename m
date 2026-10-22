From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.comet-ml: 3.58.6 -> 3.58.8
Date: Thu, 22 Oct 2026 07:59:19 +0000
Message-ID: <568644.c6335787644@nixpkgs.nixlore.dev>
In-Reply-To: <568644@nixpkgs.nixlore.dev>
References: <568644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568644#issuecomment-6335787644
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568644`
Commit: [`91294f077668e85704d36d1b92f83fc2c58d2fa3`](https://github.com/NixOS/nixpkgs/commit/91294f077668e85704d36d1b92f83fc2c58d2fa3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91294f077668e85704d36d1b92f83fc2c58d2fa3..pull/568644/head))
Merge: [`6698535bd5a12d8b570d61a5e74f37b815dc829d`](https://github.com/NixOS/nixpkgs/commit/6698535bd5a12d8b570d61a5e74f37b815dc829d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39644052502/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d3v6n1mvxkfigdkr9h4x5xf19vfcab41-python3.14-cometx-3.6.11-dist \
  /nix/store/6l5xwnvhipghb63nhk73ywycs389m7j9-python3.14-cometx-3.6.11 \
  /nix/store/x42zsa0c72n3a8zia2c2rqi0spfigdgf-python3.13-comet-ml-3.58.8 \
  /nix/store/569wiq3cs69kginij9nvlyqmgxzpgw5j-python3.13-cometx-3.6.11-dist \
  /nix/store/w7bzx1k58faz2cxmyfz5pval5l4c8apr-python3.14-comet-ml-3.58.8 \
  /nix/store/aai9bqwsdk9nqy4qvlgfw7kk0kywsvg0-python3.14-comet-ml-3.58.8-dist \
  /nix/store/svdfmf4nlha3j7y06awy10ca5xcvirp8-python3.13-comet-ml-3.58.8-dist \
  /nix/store/garj41f5avzvcvc5br5vrsm5z51s5sii-python3.13-cometx-3.6.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3qqm6fg723nd8iiwyii5i76z142n1cc9-python3.14-cometx-3.6.11-dist \
  /nix/store/bf60phmkyzc0ggh5hgb641fg30x4zwgk-python3.13-cometx-3.6.11 \
  /nix/store/0z3r6k400gqz8wz8xfs0lllycdhbgrfw-python3.14-comet-ml-3.58.8-dist \
  /nix/store/27xx6qylld2ywkrk6dzjbplnxmfwx832-python3.13-comet-ml-3.58.8 \
  /nix/store/bx4bs2sjg7rga5qc2sny4xcjmyik6w84-python3.14-comet-ml-3.58.8 \
  /nix/store/5l7vj4r1d3wg4ggdjw2bpbxyxxnhjvnx-python3.13-comet-ml-3.58.8-dist \
  /nix/store/irdljgavyyzi1xjm0npmr83j3fcn47x2-python3.14-cometx-3.6.11 \
  /nix/store/7zam9yj88mm5a5gid1vwfvgx7nkkny38-python3.13-cometx-3.6.11-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iss8sfy26zm6hl4d6g1qh7aswrxgcqh3-python3.13-comet-ml-3.58.8 \
  /nix/store/s1drcg5xajsswg3dabsjfq8dpcbwx9gx-python3.13-cometx-3.6.11-dist \
  /nix/store/64z956nhixfm9cri62fp2h0vzvrs81zc-python3.14-cometx-3.6.11 \
  /nix/store/9y9lbkyrjjpc0dnbwi638cp1dscfricn-python3.14-cometx-3.6.11-dist \
  /nix/store/89hx78j15yz3ypyfrba4kwpqzh7svgqd-python3.13-cometx-3.6.11 \
  /nix/store/46nh9wx1rnl59m9n1mxmr4vw2mxzb05a-python3.13-comet-ml-3.58.8-dist \
  /nix/store/kjmdd60ycjbn3jv5mkpa213yi1xwzm5m-python3.14-comet-ml-3.58.8-dist \
  /nix/store/bid872s9h0s46rgawyfnylpnq1yl0l5m-python3.14-comet-ml-3.58.8
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.comet-ml
- python313Packages.comet-ml
- python314Packages.cometx
- python313Packages.cometx

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.comet-ml
- python314Packages.comet-ml
- python314Packages.cometx
- python313Packages.cometx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.comet-ml
- python313Packages.cometx
- python314Packages.comet-ml
- python314Packages.cometx
