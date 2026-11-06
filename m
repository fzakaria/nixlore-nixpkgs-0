From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stable-diffusion-cpp-cuda: master-982-0518b34 -> master-1043-3be2378
Date: Fri, 06 Nov 2026 07:28:18 +0000
Message-ID: <582569.c6679643580@nixpkgs.nixlore.dev>
In-Reply-To: <582569@nixpkgs.nixlore.dev>
References: <582569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582569#issuecomment-6679643580
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582569`
Commit: [`ed27923e08e95bc1ccaaa67a0a1aaeeff5de6227`](https://github.com/NixOS/nixpkgs/commit/ed27923e08e95bc1ccaaa67a0a1aaeeff5de6227) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed27923e08e95bc1ccaaa67a0a1aaeeff5de6227..pull/582569/head))
Merge: [`3e3d633c9f15a1cc7b5b21a4090cdbf33855df16`](https://github.com/NixOS/nixpkgs/commit/3e3d633c9f15a1cc7b5b21a4090cdbf33855df16)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42161269615/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xv28jnyf62h226mnd42zmkansrs2g4hr-stable-diffusion-cpp-master-1043-3be2378-dev \
  /nix/store/91xpyn2apnybsfab927vzw158r6b6rdf-stable-diffusion-cpp-master-1043-3be2378-dev \
  /nix/store/mqd7wcbm28a9crd8mfj7awbypdn0bfg3-stable-diffusion-cpp-master-1043-3be2378 \
  /nix/store/a4a153sajsp2fgan2hdakbxsa7d152mj-stable-diffusion-cpp-master-1043-3be2378-dev \
  /nix/store/fzbss75vzvnrv54lz81rrysd3442p0df-stable-diffusion-cpp-master-1043-3be2378 \
  /nix/store/i4wrghy0y0cdh5589r7l177nahlvj1f2-stable-diffusion-cpp-master-1043-3be2378 \
  /nix/store/idn7ym7bm2c44s471zl2cr3z9r491rr5-stable-diffusion-cpp-master-1043-3be2378 \
  /nix/store/bwa4iag4yilj823wx1nh3mlqkrm7427d-stable-diffusion-cpp-master-1043-3be2378-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zhxdfx0qmg0h3jnby42dd8n1nidv50wj-stable-diffusion-cpp-master-1043-3be2378 \
  /nix/store/7jnw8568dfx62pyswh9jcwa5nvna6fgg-stable-diffusion-cpp-master-1043-3be2378-dev \
  /nix/store/q9piiar9pipbzh4fr6j07zk4n790sn57-stable-diffusion-cpp-master-1043-3be2378-dev \
  /nix/store/k5lk7xmx300pvz9l6hwhdhz4jd41byvb-stable-diffusion-cpp-master-1043-3be2378 \
  /nix/store/8y6cyznb1n1r5zxnrl0cv0bg07bygsjx-stable-diffusion-cpp-master-1043-3be2378-dev \
  /nix/store/472sn0ymffzvs4wpjs6n9sh5l9f26g7v-stable-diffusion-cpp-master-1043-3be2378
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nylr1ijcadfshgccv0cm6sg6z49d3yjv-stable-diffusion-cpp-master-1043-3be2378 \
  /nix/store/iwyqggzxqz3zf7rlc984hs9bc2rld8m5-stable-diffusion-cpp-master-1043-3be2378-dev \
  /nix/store/cza106my6hv8s8fmk2f78xx9hqblg235-stable-diffusion-cpp-master-1043-3be2378 \
  /nix/store/i4i1kpxlgsjznwwkmzh1dxpqj91djwcl-stable-diffusion-cpp-master-1043-3be2378-dev
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- stable-diffusion-cpp
- stable-diffusion-cpp-cuda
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
