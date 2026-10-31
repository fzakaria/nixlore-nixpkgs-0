From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncnn: 20250503 -> 20261020
Date: Sat, 31 Oct 2026 15:32:50 +0000
Message-ID: <443347.c6545447307@nixpkgs.nixlore.dev>
In-Reply-To: <443347@nixpkgs.nixlore.dev>
References: <443347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443347#issuecomment-6545447307
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 443347`
Commit: [`bba26efd9eb07a1f9f34a3a8ead287fb47a0a469`](https://github.com/NixOS/nixpkgs/commit/bba26efd9eb07a1f9f34a3a8ead287fb47a0a469) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bba26efd9eb07a1f9f34a3a8ead287fb47a0a469..pull/443347/head))
Merge: [`6775d8d04a6cd65a7746c6514fc44b1ea4962387`](https://github.com/NixOS/nixpkgs/commit/6775d8d04a6cd65a7746c6514fc44b1ea4962387)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41214181361/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qrg8rn10baz9qg7145ffvjh4fsyyg09b-upscayl-ncnn-20240601-103425 \
  /nix/store/gf3sdm9qzn4mzln1srilssa1m50yfh5m-ncnn-20261020 \
  /nix/store/sd6ngp1wmz08ynqlsklbwzfrjbmvhx7p-realcugan-ncnn-vulkan-20220728 \
  /nix/store/42a9dagd7qsldm07m736m9s7axgm1zl0-upscaler-1.6.5 \
  /nix/store/vq4z7h504a1xhcpzi8xjpbwfs0nnhn5x-Real-ESRGAN-ncnn-vulkan-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3al0xkyhfk15j1c4gbs5amxczfgm7mrn-upscaler-1.6.5 \
  /nix/store/kgy3m3w140dxh4xqwmkql93zas74v365-realcugan-ncnn-vulkan-20220728 \
  /nix/store/v5fizsw8wkadkgydbnf05zhwwhi5wchp-Real-ESRGAN-ncnn-vulkan-0.2.0 \
  /nix/store/gwcx43nfdb2g2lg2sk52rq3r4g9hpz2y-upscayl-ncnn-20240601-103425 \
  /nix/store/b07ca6y956nkq9zknzxg1i9m4cq61icp-ncnn-20261020
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lb0rhiwc798ccdkgk85rgqnvsqjpkcal-Real-ESRGAN-ncnn-vulkan-0.2.0 \
  /nix/store/r2lpm6hspchspf90vz7p630r2qpf0ywx-upscayl-ncnn-20240601-103425 \
  /nix/store/asmf6df6xsz9ihh5cn8zm21jfimi2sjv-realcugan-ncnn-vulkan-20220728 \
  /nix/store/0fjarqhpqs3swai7pslrlx3rqb1vcbqj-ncnn-20261020
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- video2x

  :white_check_mark: 5 packages built:

- ncnn
- realcugan-ncnn-vulkan
- upscayl-ncnn
- realesrgan-ncnn-vulkan
- upscaler

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- ncnn
- realcugan-ncnn-vulkan
- realesrgan-ncnn-vulkan
- upscayl-ncnn
- upscaler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- ncnn
- realcugan-ncnn-vulkan
- realesrgan-ncnn-vulkan
- upscayl-ncnn
