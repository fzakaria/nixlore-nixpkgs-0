From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-ipsec-mb: 2.0.1 -> 2.0.2
Date: Fri, 30 Oct 2026 17:56:03 +0000
Message-ID: <513366.c6529774082@nixpkgs.nixlore.dev>
In-Reply-To: <513366@nixpkgs.nixlore.dev>
References: <513366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513366#issuecomment-6529774082
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 513366 --eval local`
Commit: [`38da185e01caab2beecafb29de8a6e9c8086f2f8`](https://github.com/NixOS/nixpkgs/commit/38da185e01caab2beecafb29de8a6e9c8086f2f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38da185e01caab2beecafb29de8a6e9c8086f2f8..pull/513366/head))
Merge: [`d118ed4422162c02f16ee505dd106fe894f60559`](https://github.com/NixOS/nixpkgs/commit/d118ed4422162c02f16ee505dd106fe894f60559)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41095841970/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bcb2j4x4cwjpsk396fv6p71yvbdbdfn7-intel-ipsec-mb-2.0.2 \
  /nix/store/n5jvixcbrypwsm1l4szvxs746jgjqamn-spdk-26.01 \
  /nix/store/yxkjraqag8hggsgx6dmg2wrq2nhqjz5r-pktgen-26.03.0 \
  /nix/store/l79h61hx30lb198xc0qz76vh8bfanybb-dpdk-26.03-doc \
  /nix/store/1jfx4fc8zhpwahjbc9q3kq8xaq8656v0-odp-dpdk-1.51.0.0_DPDK_24.11 \
  /nix/store/rbg6hxz4azyiqlhl2f6r6c5y6s8z7xs3-dpdk-26.03
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- openvswitch-dpdk
- vpp

  :white_check_mark: 5 packages built:

- intel-ipsec-mb
- dpdk (linuxKernel.packages.linux_6_12.dpdk, linuxKernel.packages.linux_6_18.dpdk, linuxKernel.packages.linux_6_6.dpdk, linuxKernel.packages.linux_7_2.dpdk, linuxKernel.packages.linux_7_3.dpdk, linuxKernel.packages.linux_xanmod.dpdk, linuxKernel.packages.linux_xanmod_latest.dpdk, linuxKernel.packages.linux_xanmod_stable.dpdk, linuxKernel.packages.linux_zen.dpdk, linuxPackages.dpdk, linuxPackages_latest.dpdk, linuxPackages_xanmod.dpdk, linuxPackages_xanmod_latest.dpdk, linuxPackages_xanmod_stable.dpdk, linuxPackages_zen.dpdk, linuxKernel.packages.linux_6_1.dpdk)
- pktgen (linuxPackages.pktgen)
- odp-dpdk (linuxPackages.odp-dpdk, linuxKernel.packages.linux_6_1.odp-dpdk)
- spdk

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
