From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821ce: 0-unstable-2025-08-20 -> 0-unstable-2025-10-13
Date: Mon, 13 Oct 2025 16:59:03 +0000
Message-ID: <451683.c3398313577@nixpkgs.nixlore.dev>
In-Reply-To: <451683@nixpkgs.nixlore.dev>
References: <451683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451683#issuecomment-3398313577
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451683`
Commit: [`76cefdabd5ae32ea43b62ed8fe1efd89c90302e1`](https://github.com/NixOS/nixpkgs/commit/76cefdabd5ae32ea43b62ed8fe1efd89c90302e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76cefdabd5ae32ea43b62ed8fe1efd89c90302e1..pull/451683/head))
Merge: [`50562fd17d6247c8f3cd2203bc5ba4a93fc2dbe8`](https://github.com/NixOS/nixpkgs/commit/50562fd17d6247c8f3cd2203bc5ba4a93fc2dbe8)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18468778500

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-451683-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wdbhrsirgjnkgs8hwsiflv7a858xm89y-rtl8821ce-0-unstable-2025-10-13 \
  /nix/store/a855z1p8b2va01wsl5xkmv8djjimvzhp-rtl8821ce-0-unstable-2025-10-13 \
  /nix/store/xrcavsq4m7rpj8nlyrg6inafdxdd38yh-rtl8821ce-0-unstable-2025-10-13 \
  /nix/store/mq50bbywcrda113jac5gbk15pblnx55s-rtl8821ce-0-unstable-2025-10-13 \
  /nix/store/qyyd68b7spsjmiyb8zgxc1kzb9j6wwsv-rtl8821ce-0-unstable-2025-10-13 \
  /nix/store/mayp2dj82x9zflj42xmjli02banmhjjy-rtl8821ce-0-unstable-2025-10-13 \
  /nix/store/y00ivx4dpf3pb8asckm2cpxa63f6vlwa-rtl8821ce-0-unstable-2025-10-13 \
  /nix/store/5dhqhrylh9r05hfsqj1nj490ak9a2wgq-rtl8821ce-0-unstable-2025-10-13 \
  /nix/store/92frrr8snv2jj27sgzdclc51wmq2rbgk-rtl8821ce-0-unstable-2025-10-13 \
  /nix/store/h5pk07cn2rwnvh1i6drk9815cxh84zxh-rtl8821ce-0-unstable-2025-10-13 \
  /nix/store/kfq1185rmd6xqyv4irf363msanf8ga3n-rtl8821ce-0-unstable-2025-10-13 \
  /nix/store/fndvagp47k1cx9cmnbq9rvmysy62fx5b-rtl8821ce-0-unstable-2025-10-13
```
---
### `x86_64-linux`

  :x: 1 package still failing to build (also failed on master):

- linuxKernel.packages.linux_5_10.rtl8821ce

  :white_check_mark: 12 packages built:

- linuxKernel.packages.linux_5_15.rtl8821ce
- linuxKernel.packages.linux_5_4.rtl8821ce
- linuxKernel.packages.linux_6_1.rtl8821ce
- linuxPackages.rtl8821ce (linuxKernel.packages.linux_6_12.rtl8821ce)
- linuxKernel.packages.linux_hardened.rtl8821ce (linuxKernel.packages.linux_6_12_hardened.rtl8821ce)
- linuxKernel.packages.linux_6_16.rtl8821ce
- linuxPackages_latest.rtl8821ce (linuxKernel.packages.linux_6_17.rtl8821ce)
- linuxKernel.packages.linux_6_6.rtl8821ce
- linuxPackages_lqx.rtl8821ce (linuxKernel.packages.linux_lqx.rtl8821ce)
- linuxPackages_xanmod.rtl8821ce (linuxKernel.packages.linux_xanmod.rtl8821ce)
- linuxPackages_xanmod_latest.rtl8821ce (linuxKernel.packages.linux_xanmod_latest.rtl8821ce, linuxPackages_xanmod_stable.rtl8821ce)
- linuxPackages_zen.rtl8821ce (linuxKernel.packages.linux_zen.rtl8821ce)

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
