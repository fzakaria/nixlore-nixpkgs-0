From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: 4.1.1 -> 4.3
Date: Sun, 22 Nov 2026 20:47:54 +0000
Message-ID: <585080.c7085553240@nixpkgs.nixlore.dev>
In-Reply-To: <585080@nixpkgs.nixlore.dev>
References: <585080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585080#issuecomment-7085553240
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 585080`
Commit: [`d13e0b9a730a279bdc55f69cd7cfef2c5097d088`](https://github.com/NixOS/nixpkgs/commit/d13e0b9a730a279bdc55f69cd7cfef2c5097d088) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d13e0b9a730a279bdc55f69cd7cfef2c5097d088..pull/585080/head))
Merge: [`b4b2de518f4f2c82d6498c40f68af056bcffd7b2`](https://github.com/NixOS/nixpkgs/commit/b4b2de518f4f2c82d6498c40f68af056bcffd7b2)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45066892976/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/awakxrx24hln837lfwvvkx3xbd0cv4zd-hercules-ci-agent-0.10.10 \
  /nix/store/ri9fz2y32fyyr01bg9cjykk9m24qfyd1-apx-2.4.5 \
  /nix/store/nw23pc7blh3yjh4d5nc9wc18ggcr5jqr-ansible-navigator-26.11.0 \
  /nix/store/1sb3zapn2cmzh8ss1zxm32lc9pb7rr44-ansible-navigator-26.11.0-dist \
  /nix/store/795y8lr6k520hgv1brdaz2vac40g3xkg-podman-desktop-1.30.5 \
  /nix/store/rpc32wl87dgyb7fqxr4fdcqj99f1br5h-podman-6.1.4 \
  /nix/store/d52l1pqvhi1fr7s9ps200k30x0pzmbld-out-of-tree-2.1.1 \
  /nix/store/254q3v7mkzw9nkxp8k1xb8qw3zfndxfi-cri-o-1.37.3-man \
  /nix/store/gy7f5dlxddihq2nf3xilm8pa47lns70a-python3.14-ansible-builder-3.2.0 \
  /nix/store/ijlknl5hhbz80g1plf60447dn7mcwnyp-crun-1.31 \
  /nix/store/pgdxpbpyisrh5j9z07814dciwylm8fhd-sh4d0wup-0.11.1 \
  /nix/store/wdbqqa03is0iasiarsmx4mx2jqzqg3yb-buildah-wrapper-1.46.1 \
  /nix/store/sm7q50a0dnrfcmlr2phxshz1vxkq7c5z-python3.14-ansible-builder-3.2.0-dist \
  /nix/store/3r95c82v1n5r46r9rjln8rrh5jhz4z5v-cri-o-wrapper-1.37.3 \
  /nix/store/hlfal53vilvrd7d6g7wv4193v6hqyn80-buildah-1.46.1-man \
  /nix/store/sc70pc6q3r7gfpfgq93an3rvr04vf40p-python3.13-ansible-builder-3.2.0 \
  /nix/store/m283cdxq5wa3vls2sm606czbv4x74sbl-criu-4.3 \
  /nix/store/yv8xq8vyq4bj1xshqjl113wz4d375n6c-hercules-ci-cli-0.3.10 \
  /nix/store/4y07r79vp8vwj7a4bsazxp7nfxh0an3d-criu-4.3-man \
  /nix/store/z02rrv7wfa78ql6y6431rdjcb1fyx6hv-podman-6.1.4-man \
  /nix/store/r0g830yd99fbjij845n7g9mpdqzhghxl-apx-gui-1.1.0 \
  /nix/store/zk9q25ddccgysj559llvngxv9x7i12lc-python3.14-ansible-builder-3.2.0-dist \
  /nix/store/hxmwnpc315z8y0g3n318ss0ydh0iz7k9-criu-4.3-dev \
  /nix/store/hw84aqrh22my52bj28mklr9z3m66zyl4-python3.13-ansible-builder-3.2.0-dist \
  /nix/store/pwcgl545yaacnbgyb3hsi558vzfqm4kj-ramalama-0.26.0-dist \
  /nix/store/1ik6s381b9p024xrgl4dl1sgf37gjjqn-python3.14-ansible-builder-3.2.0 \
  /nix/store/wcyrd7hzqhsysx6qmbagw04kldrgaqz1-ramalama-0.26.0 \
  /nix/store/g3lm5x60839y0ssnm0acw5r3yrkfk6bx-krunvm-0.2.6
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- glances
- snouty

  :white_check_mark: 18 packages built:

- apx
- ansible-builder
- buildah
- cri-o
- criu
- crun
- ansible-navigator
- apx-gui
- krunvm
- hercules-ci-agent
- podman
- hci
- out-of-tree
- python314Packages.ansible-builder
- ramalama
- sh4d0wup
- python313Packages.ansible-builder
- podman-desktop
