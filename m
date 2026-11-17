From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stable-diffusion-cpp: master-1043-3be2378 -> master-1104-5dcfa79
Date: Tue, 17 Nov 2026 09:47:09 +0000
Message-ID: <588424.c6944499566@nixpkgs.nixlore.dev>
In-Reply-To: <588424@nixpkgs.nixlore.dev>
References: <588424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588424#issuecomment-6944499566
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588424`
Commit: [`6a91c31ea464e6bb29fd0907a1bd91f26da8f9a7`](https://github.com/NixOS/nixpkgs/commit/6a91c31ea464e6bb29fd0907a1bd91f26da8f9a7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a91c31ea464e6bb29fd0907a1bd91f26da8f9a7..pull/588424/head))
Merge: [`f726100546dba8cb4ff119429c81129c19ace4cc`](https://github.com/NixOS/nixpkgs/commit/f726100546dba8cb4ff119429c81129c19ace4cc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44026777282/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wnv2pnjl40zf78x05hrckrasasmv2yv8-stable-diffusion-cpp-master-1104-5dcfa79-dev \
  /nix/store/b1ardw74svssc5a7mj5safjsv8r8hd13-stable-diffusion-cpp-master-1104-5dcfa79-dev \
  /nix/store/kzpkzlzwcaq69lk1vyzz8av9c0f0w0z6-stable-diffusion-cpp-master-1104-5dcfa79 \
  /nix/store/cghd4fg2dfpnmyrhfnflljvbc75iwxah-stable-diffusion-cpp-master-1104-5dcfa79-dev \
  /nix/store/nnfa87k2wfblyg43wh7p093d1z7jr712-stable-diffusion-cpp-master-1104-5dcfa79 \
  /nix/store/5nx3klswfrhm4ld1wibca4ca57l02bvm-stable-diffusion-cpp-master-1104-5dcfa79 \
  /nix/store/1q00lmz6gp27zpjpkbfmi84i470dfhd6-stable-diffusion-cpp-master-1104-5dcfa79 \
  /nix/store/nkqzraz6vbqzf0jmwr9qbhjmqbyix3fn-stable-diffusion-cpp-master-1104-5dcfa79-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8gjhxig4vs337p4dfpmnzaizdvgwgz6c-stable-diffusion-cpp-master-1104-5dcfa79 \
  /nix/store/sawd76bqlx0g4pba997j775frscgrr1a-stable-diffusion-cpp-master-1104-5dcfa79-dev \
  /nix/store/5dyzpz5shcm6gf5kjg2dv2ghlhr4k2z0-stable-diffusion-cpp-master-1104-5dcfa79-dev \
  /nix/store/14lb27nqx2izkx7a8f1w77bsjdk4mgij-stable-diffusion-cpp-master-1104-5dcfa79 \
  /nix/store/25jv0b1a7hhdrsjbakyf3c9qgagsvm4z-stable-diffusion-cpp-master-1104-5dcfa79 \
  /nix/store/minx5a7xg76qmqil88nzky2dr95sj6z2-stable-diffusion-cpp-master-1104-5dcfa79-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gjy46cy7flng2sxr9a583vb286709nyf-stable-diffusion-cpp-master-1104-5dcfa79 \
  /nix/store/c378mfijzd0li9faknnmla8mxkzy7bly-stable-diffusion-cpp-master-1104-5dcfa79-dev \
  /nix/store/xrpd5ji8qy0s34cyb31rgjl1rpfn877i-stable-diffusion-cpp-master-1104-5dcfa79 \
  /nix/store/iaksr33hwifpgxd0fpifpm1ayvh252cr-stable-diffusion-cpp-master-1104-5dcfa79-dev
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- stable-diffusion-cpp-cuda
- stable-diffusion-cpp
- stable-diffusion-cpp-vulkan
- stable-diffusion-cpp-rocm

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- stable-diffusion-cpp
- stable-diffusion-cpp-cuda
- stable-diffusion-cpp-vulkan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- stable-diffusion-cpp
- stable-diffusion-cpp-vulkan
