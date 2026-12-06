From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynndescent: 0.7.0 -> 0.8.0
Date: Sun, 06 Dec 2026 19:21:22 +0000
Message-ID: <598315.c7463311847@nixpkgs.nixlore.dev>
In-Reply-To: <598315@nixpkgs.nixlore.dev>
References: <598315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598315#issuecomment-7463311847
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 598315`
Commit: [`28476299943bb637a3e33af5b0ce377efabae2ca`](https://github.com/NixOS/nixpkgs/commit/28476299943bb637a3e33af5b0ce377efabae2ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/28476299943bb637a3e33af5b0ce377efabae2ca..pull/598315/head))
Merge: [`377c803ca7561925349c9bf6a2bb0dd5cd8f8709`](https://github.com/NixOS/nixpkgs/commit/377c803ca7561925349c9bf6a2bb0dd5cd8f8709)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47686635828/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ckqrxp2f8f2xzjsx4c1mpm4qvn4xal0j-python3.13-scanpy-1.13.0 \
  /nix/store/fxfxgcqxccj6p1m0ng329xn8nxz0z0cq-python3.14-scikit-tda-1.1.1 \
  /nix/store/zrda2qwr2yjn40ccm9058scfm3n1hypc-python3.14-pynndescent-0.8.0-dist \
  /nix/store/y2k0gna2jddsbbcl427yb9s0rqi49c6p-python3.13-pynndescent-0.8.0-dist \
  /nix/store/11w74jnbymi051ww5yfhlk4lrq9ixh7q-python3.13-scikit-tda-1.1.1-dist \
  /nix/store/zn2gl2h9sacw62f606fkfpcrspqnq2qj-python3.14-scikit-tda-1.1.1-dist \
  /nix/store/iiqraja1ab4d740jyz0fqxxn38qlxhdd-python3.13-umap-learn-0.6.0 \
  /nix/store/mq7a2qjm8jy63djshbvq7k2nd53vs6kn-python3.13-scikit-tda-1.1.1 \
  /nix/store/mavjic55f9c5x7d9plkigrhrlb71is8j-python3.14-umap-learn-0.6.0 \
  /nix/store/6qdbhb8bf6267kfmaw3vvf702jy1g8jw-python3.14-umap-learn-0.6.0-dist \
  /nix/store/6zlb9223ljhfgyda8ipix97q667vrgqj-python3.14-pynndescent-0.8.0 \
  /nix/store/k7hsm6i50yxrm3yfxgf0knwxwal0dqz2-python3.13-umap-learn-0.6.0-dist \
  /nix/store/drrfyysd3aicvb6njznmk28fy2pg3bis-python3.14-scanpy-1.13.0-dist \
  /nix/store/fhp0sw92pyl45474jlkl7lp87n4zsnva-python3.14-scanpy-1.13.0 \
  /nix/store/v3scxfz980lyb3zyjx76fqy5g3s2rn3v-python3.13-scanpy-1.13.0-dist \
  /nix/store/0ic3ac3kcza7xri0q9kihcrphqy20008-python3.13-pynndescent-0.8.0
```
---
### `aarch64-linux`

  :x: 3 packages failed to build:

- python313Packages.fast-hdbscan
- python314Packages.fast-hdbscan
- sigwood

  :white_check_mark: 8 packages built:

- python313Packages.pynndescent
- python313Packages.umap-learn
- python313Packages.scanpy
- python314Packages.pynndescent
- python314Packages.scanpy
- python314Packages.umap-learn
- python313Packages.scikit-tda
- python314Packages.scikit-tda
