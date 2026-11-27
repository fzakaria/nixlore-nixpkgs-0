From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koboldcpp-rocm: 1.124 -> 1.125.1
Date: Fri, 27 Nov 2026 08:28:30 +0000
Message-ID: <587982.c7213576010@nixpkgs.nixlore.dev>
In-Reply-To: <587982@nixpkgs.nixlore.dev>
References: <587982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587982#issuecomment-7213576010
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 587982`
Commit: [`05820b8897d839e8c296117502d02d0be85a6ba0`](https://github.com/NixOS/nixpkgs/commit/05820b8897d839e8c296117502d02d0be85a6ba0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05820b8897d839e8c296117502d02d0be85a6ba0..pull/587982/head))
Merge: [`f900804213b3f92313e1d29d9b7d14df6a9a7541`](https://github.com/NixOS/nixpkgs/commit/f900804213b3f92313e1d29d9b7d14df6a9a7541)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45949877134/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nn7q1szs7d20vnkpz83z2k2xijpmj5rv-koboldcpp-1.125.1 \
  /nix/store/h2b6ygwsvdc8nimwrpmf0bwxqsyj0w5x-koboldcpp-1.125.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vipz5xlp3jyvqd4pd9l695wfpa2gm8lr-koboldcpp-1.125.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zik7kmgh44zvqnzpwv3d5gr7rp8b2csf-koboldcpp-1.125.1 \
  /nix/store/lq6pix8rz9m26ybkrz34w6ky2q0s7nw5-koboldcpp-1.125.1 \
  /nix/store/5h50q8vjlji967xp9axcs0fviinl6ryp-koboldcpp-1.125.1
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- koboldcpp-cuda
- koboldcpp-vulkan

  :white_check_mark: 2 packages built:

- koboldcpp
- koboldcpp-rocm

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- koboldcpp-cuda
- koboldcpp-vulkan

  :white_check_mark: 1 package built:

- koboldcpp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- koboldcpp
- koboldcpp-metal
- koboldcpp-vulkan
