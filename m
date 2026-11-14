From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.drbd: 9.3.3 -> 9.3.4
Date: Sat, 14 Nov 2026 22:49:24 +0000
Message-ID: <588015.c6885435173@nixpkgs.nixlore.dev>
In-Reply-To: <588015@nixpkgs.nixlore.dev>
References: <588015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588015#issuecomment-6885435173
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588015`
Commit: [`de946faba0ad88a8d8ed9de8b28966ae4ddc75a1`](https://github.com/NixOS/nixpkgs/commit/de946faba0ad88a8d8ed9de8b28966ae4ddc75a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de946faba0ad88a8d8ed9de8b28966ae4ddc75a1..pull/588015/head))
Merge: [`42b8c1120d3f93ad934c97b29724904f3a883a04`](https://github.com/NixOS/nixpkgs/commit/42b8c1120d3f93ad934c97b29724904f3a883a04)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43649546348/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8dy1glkiz52pvmqx1vdg4ryd92psss5x-drbd-9.3.4 \
  /nix/store/glx45dab9cf4hxcc4ffbf1nbga9xh82s-drbd-9.3.4 \
  /nix/store/pdrfvd1jgkxr63gjwka153jkm0rxr6q7-drbd-9.3.4 \
  /nix/store/cdfivy3cvqh4nr3dszhcdxcvy61gajmf-drbd-9.3.4 \
  /nix/store/adp3f672c4y4w8hyd7jp39ckpfi3qsmk-drbd-9.3.4 \
  /nix/store/rnfy78vg97yp65gvd0mhbb6dqr63kc6k-drbd-9.3.4 \
  /nix/store/g97hgs1c2ypjammccaz65vvg26rqy666-drbd-9.3.4 \
  /nix/store/sm1mvbfvxkcllsr2xlrn4vqvsx6hykiz-drbd-9.3.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9d6nhz1yr7lyvmji2a3db7013nsafhpv-drbd-9.3.4 \
  /nix/store/2h5w8p05v6n67viic7qqv3vi117qvrs8-drbd-9.3.4 \
  /nix/store/y7ry0srz04lrislrj8hiqdwxmmcs1n29-drbd-9.3.4 \
  /nix/store/sb1r8vm5fwr0grqk43m4xss06x5havks-drbd-9.3.4 \
  /nix/store/1dsj2dnvjcczd8n84x2y2mwyk0idbysr-drbd-9.3.4
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- linuxPackages.drbd (linuxKernel.packages.linux_6_18.drbd)
- linuxKernel.packages.linux_6_6.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxKernel.packages.linux_6_12.drbd
- linuxPackages_latest.drbd (linuxKernel.packages.linux_7_3.drbd)
- linuxPackages_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_latest.drbd, linuxPackages_xanmod_stable.drbd)
- linuxPackages_xanmod.drbd (linuxKernel.packages.linux_xanmod.drbd)
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- linuxKernel.packages.linux_6_12.drbd
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_18.drbd)
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages_latest.drbd (linuxKernel.packages.linux_7_3.drbd)
