From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.aws-neuronx: 2.31.7.0 -> 2.31.8.0
Date: Mon, 30 Nov 2026 08:48:42 +0000
Message-ID: <595454.c7273373309@nixpkgs.nixlore.dev>
In-Reply-To: <595454@nixpkgs.nixlore.dev>
References: <595454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595454#issuecomment-7273373309
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595454`
Commit: [`3dcf66ca77d5f0b67d419d136ee8ec6d3800934d`](https://github.com/NixOS/nixpkgs/commit/3dcf66ca77d5f0b67d419d136ee8ec6d3800934d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3dcf66ca77d5f0b67d419d136ee8ec6d3800934d..pull/595454/head))
Merge: [`9e8fefdc656616e11a289d6df0daf78394e643ec`](https://github.com/NixOS/nixpkgs/commit/9e8fefdc656616e11a289d6df0daf78394e643ec)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46384177803/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lbhcx1zrdllgxmk71sh2amlbg5mq1nfl-aws-neuronx-2.31.8.0-6.12.119 \
  /nix/store/bdgi05n3cxsiwzf83dd38zdbqc47jqkm-aws-neuronx-2.31.8.0-6.6.163 \
  /nix/store/czz7bswhj053gzgr2si89mwmay5jpjl9-aws-neuronx-2.31.8.0-7.3.6 \
  /nix/store/whn0r4kdvwxr56ql17x2f2j6bhny56ps-aws-neuronx-2.31.8.0-6.1.193 \
  /nix/store/wv56r6qz8w5w29bpga1wa6kbcf495w3v-aws-neuronx-2.31.8.0-6.18.65 \
  /nix/store/d3jlj2n95qmpvknn4bv97xads7x6wdlr-aws-neuronx-2.31.8.0-7.3.6 \
  /nix/store/sggznsbw4ls9pmkkhql0c1a6bs80pslj-aws-neuronx-2.31.8.0-7.3.6 \
  /nix/store/7xx3hz8p64lyipc0jclh7s2qqmljkamx-aws-neuronx-2.31.8.0-6.18.65
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mp1738w1vq7illxkn9402admgr4x14r7-aws-neuronx-2.31.8.0-7.3.6 \
  /nix/store/zfnxcbyp3ryh4i4frv7yfbcc7pvz5rf8-aws-neuronx-2.31.8.0-6.18.65 \
  /nix/store/h5bi9008kx1kr41dk0zyhysllvqpswqw-aws-neuronx-2.31.8.0-6.1.193 \
  /nix/store/0gqs0ngvvy0dqzf3cq1c1da992ixwq50-aws-neuronx-2.31.8.0-6.6.163 \
  /nix/store/jq6wjgc4rlar1mp0kd66lybmif7n0xs2-aws-neuronx-2.31.8.0-6.12.119
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- linuxKernel.packages.linux_6_12.aws-neuronx
- linuxPackages.aws-neuronx (linuxKernel.packages.linux_6_18.aws-neuronx)
- linuxKernel.packages.linux_6_6.aws-neuronx
- linuxKernel.packages.linux_6_1.aws-neuronx
- linuxPackages_latest.aws-neuronx (linuxKernel.packages.linux_7_3.aws-neuronx)
- linuxPackages_xanmod.aws-neuronx (linuxKernel.packages.linux_xanmod.aws-neuronx)
- linuxPackages_xanmod_latest.aws-neuronx (linuxKernel.packages.linux_xanmod_latest.aws-neuronx, linuxPackages_xanmod_stable.aws-neuronx)
- linuxPackages_zen.aws-neuronx (linuxKernel.packages.linux_zen.aws-neuronx)

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- linuxKernel.packages.linux_6_12.aws-neuronx
- linuxKernel.packages.linux_6_1.aws-neuronx
- linuxPackages.aws-neuronx (linuxKernel.packages.linux_6_18.aws-neuronx)
- linuxKernel.packages.linux_6_6.aws-neuronx
- linuxPackages_latest.aws-neuronx (linuxKernel.packages.linux_7_3.aws-neuronx)
