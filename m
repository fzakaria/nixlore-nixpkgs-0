From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtw88: 0-unstable-2026-02-12 -> 0-unstable-2026-10-24
Date: Fri, 30 Oct 2026 17:24:44 +0000
Message-ID: <501645.c6529001533@nixpkgs.nixlore.dev>
In-Reply-To: <501645@nixpkgs.nixlore.dev>
References: <501645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501645#issuecomment-6529001533
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 501645`
Commit: [`d9535bc469e32d8ca19b39529095de9ee445127a`](https://github.com/NixOS/nixpkgs/commit/d9535bc469e32d8ca19b39529095de9ee445127a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9535bc469e32d8ca19b39529095de9ee445127a..pull/501645/head))
Merge: [`6021ab178acd1c96da2b81343c7294c2a0d2c94e`](https://github.com/NixOS/nixpkgs/commit/6021ab178acd1c96da2b81343c7294c2a0d2c94e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41097310917/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h0vc7gsfqnx3zb6ifabcy0jvdw1bb71l-rtw88-0-unstable-2026-10-24 \
  /nix/store/pz2jyqljm5xca7l3clvjqfhv7wdgxcan-rtw88-0-unstable-2026-10-24 \
  /nix/store/jzgmmvypx3lqqwafvg1vc9mazzcvg46w-rtw88-0-unstable-2026-10-24 \
  /nix/store/1if4cjsn3i37ffz750i55qggr758g22c-rtw88-0-unstable-2026-10-24 \
  /nix/store/jdmz5m9hxi5r3f36q7fdsbhvcwgxjcrh-rtw88-0-unstable-2026-10-24 \
  /nix/store/wrfbkizs6n4bhjvhk8d321fg06pbaz8i-rtw88-0-unstable-2026-10-24 \
  /nix/store/dyl120r7i34di1zab72f3j2p6ji80j6m-rtw88-0-unstable-2026-10-24 \
  /nix/store/r1jj2lfa7gilsk8malbbns0ngkjqjaph-rtw88-0-unstable-2026-10-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7g8mgmyxs3qfz833n33h471iql9plnk5-rtw88-0-unstable-2026-10-24 \
  /nix/store/3zz8h57zi0v1ypdj3w820ida91c9xi8l-rtw88-0-unstable-2026-10-24 \
  /nix/store/sa1a2bff25qp8j99w8k6lzr0a6a4m0i4-rtw88-0-unstable-2026-10-24 \
  /nix/store/1kbibwap62hyzmbs82nc3757kinkppqm-rtw88-0-unstable-2026-10-24 \
  /nix/store/4kfr5cnxjyx18al9f3g45377c1pazyhz-rtw88-0-unstable-2026-10-24
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- linuxKernel.packages.linux_6_1.rtw88

  :white_check_mark: 8 packages built:

- linuxKernel.packages.linux_6_12.rtw88
- linuxKernel.packages.linux_6_6.rtw88
- linuxPackages.rtw88 (linuxKernel.packages.linux_6_18.rtw88)
- linuxPackages_latest.rtw88 (linuxKernel.packages.linux_7_3.rtw88)
- linuxKernel.packages.linux_7_2.rtw88
- linuxPackages_xanmod.rtw88 (linuxKernel.packages.linux_xanmod.rtw88)
- linuxPackages_zen.rtw88 (linuxKernel.packages.linux_zen.rtw88)
- linuxPackages_xanmod_stable.rtw88 (linuxKernel.packages.linux_xanmod_latest.rtw88, linuxPackages_xanmod_latest.rtw88)

---
### `aarch64-linux`

  :x: 1 package failed to build:

- linuxKernel.packages.linux_6_1.rtw88

  :white_check_mark: 5 packages built:

- linuxPackages.rtw88 (linuxKernel.packages.linux_6_18.rtw88)
- linuxKernel.packages.linux_6_6.rtw88
- linuxKernel.packages.linux_6_12.rtw88
- linuxKernel.packages.linux_7_2.rtw88
- linuxPackages_latest.rtw88 (linuxKernel.packages.linux_7_3.rtw88)
