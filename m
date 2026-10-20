From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stable-diffusion-cpp: master-874-656a135 -> master-951-f89d9b1
Date: Tue, 20 Oct 2026 21:17:53 +0000
Message-ID: <572462.c6301690754@nixpkgs.nixlore.dev>
In-Reply-To: <572462@nixpkgs.nixlore.dev>
References: <572462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572462#issuecomment-6301690754
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572462`
Commit: [`4c35c26843800c01522a5e2d9435734f3ac30d81`](https://github.com/NixOS/nixpkgs/commit/4c35c26843800c01522a5e2d9435734f3ac30d81) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c35c26843800c01522a5e2d9435734f3ac30d81..pull/572462/head))
Merge: [`8bfcd9ed857430650b453fa0d9e8ddfa1ff6bdc9`](https://github.com/NixOS/nixpkgs/commit/8bfcd9ed857430650b453fa0d9e8ddfa1ff6bdc9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39460214789/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vkxfyv47j60py10xpiqrymv6v5j9fnsl-stable-diffusion-cpp-master-951-f89d9b1 \
  /nix/store/q6d4lddn5v0l5nqdnmjjm49cl6892gh3-stable-diffusion-cpp-master-951-f89d9b1-dev \
  /nix/store/6c4jc7vcpbj6pj9s5p24ascczirpg7ny-stable-diffusion-cpp-master-951-f89d9b1 \
  /nix/store/3vsb19lca5h5wy3qwii4zgb2gk20fnp8-stable-diffusion-cpp-master-951-f89d9b1-dev \
  /nix/store/q0nzqrazzpyv0apbf8s115xl91c8l8aw-stable-diffusion-cpp-master-951-f89d9b1 \
  /nix/store/qcijxfvp2hn18i3zpi7wfgi9bv7f9jqy-stable-diffusion-cpp-master-951-f89d9b1-dev \
  /nix/store/68pfdicwgqnx1dzsjmbv0ia35w1dn7bg-stable-diffusion-cpp-master-951-f89d9b1 \
  /nix/store/v1li2arsjb7fdc53pcdja5zrz7wsf02g-stable-diffusion-cpp-master-951-f89d9b1-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/laza2a7r1m7hz1mda6mslqnm1n1c4fgw-stable-diffusion-cpp-master-951-f89d9b1 \
  /nix/store/lfzi77wwyrx152j0knl6g2v2wfz5kj1s-stable-diffusion-cpp-master-951-f89d9b1 \
  /nix/store/j8ixhljss3aml9lfznxsy69326j2sfb0-stable-diffusion-cpp-master-951-f89d9b1-dev \
  /nix/store/iyxc0xhcppfs0q604v2ffw6gzj8ccm0a-stable-diffusion-cpp-master-951-f89d9b1-dev \
  /nix/store/ny10hzzqicqxadlrazi553j5zw85kckz-stable-diffusion-cpp-master-951-f89d9b1-dev \
  /nix/store/cnlgbas91k2i8y5ap01v2mysyifs7ckl-stable-diffusion-cpp-master-951-f89d9b1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x74vfysg5syzmq1vkyg1fq87f84gfn7v-stable-diffusion-cpp-master-951-f89d9b1 \
  /nix/store/y3dzy04839d4ig7ggg7makrd154rbbnq-stable-diffusion-cpp-master-951-f89d9b1-dev \
  /nix/store/5mamlv51dr8yc60azjp7r2my53jcq183-stable-diffusion-cpp-master-951-f89d9b1 \
  /nix/store/8w5f292i5jb1pby4cgilwkw23am7yjdm-stable-diffusion-cpp-master-951-f89d9b1-dev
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

- stable-diffusion-cpp-cuda
- stable-diffusion-cpp
- stable-diffusion-cpp-vulkan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- stable-diffusion-cpp
- stable-diffusion-cpp-vulkan
