From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tuxedo-drivers: 4.25.0 -> 4.25.2_rc
Date: Thu, 12 Nov 2026 15:10:34 +0000
Message-ID: <587039.c6827417027@nixpkgs.nixlore.dev>
In-Reply-To: <587039@nixpkgs.nixlore.dev>
References: <587039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587039#issuecomment-6827417027
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587039`
Commit: [`651053fe04fe38a5f533c8dfd5cec0a2aba5db88`](https://github.com/NixOS/nixpkgs/commit/651053fe04fe38a5f533c8dfd5cec0a2aba5db88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/651053fe04fe38a5f533c8dfd5cec0a2aba5db88..pull/587039/head))
Merge: [`94c508b826dfa38b14b4fe9ed53feb725c91de05`](https://github.com/NixOS/nixpkgs/commit/94c508b826dfa38b14b4fe9ed53feb725c91de05)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43244245802/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a28h5966rbr97w9cy5iqdday5qrcc67v-tuxedo-drivers-7.3.4-4.25.1_rc \
  /nix/store/3cn5yf33yzsiixsvjij1cc0mg7rwpgka-tuxedo-drivers-7.3.4-4.25.1_rc \
  /nix/store/7fa644jis0593zgy2i40y3ghr3h1z3q7-tuxedo-drivers-6.12.117-4.25.1_rc \
  /nix/store/r4wp512dykf5vrfv5fblxd40vdmiwl2m-tuxedo-drivers-6.18.63-4.25.1_rc \
  /nix/store/3h1d8zd2fj64lq2nn0dbjccdvd4nmhnk-tuxedo-drivers-6.18.63-4.25.1_rc \
  /nix/store/p2a4p4lsrgz16vap9qhx00b6404z3ixi-tuxedo-drivers-7.3.4-4.25.1_rc
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_6_1.tuxedo-drivers
- linuxKernel.packages.linux_6_6.tuxedo-drivers

  :white_check_mark: 6 packages built:

- linuxPackages.tuxedo-drivers (linuxKernel.packages.linux_6_18.tuxedo-drivers)
- linuxKernel.packages.linux_6_12.tuxedo-drivers
- linuxPackages_latest.tuxedo-drivers (linuxKernel.packages.linux_7_3.tuxedo-drivers)
- linuxPackages_xanmod.tuxedo-drivers (linuxKernel.packages.linux_xanmod.tuxedo-drivers)
- linuxPackages_xanmod_stable.tuxedo-drivers (linuxKernel.packages.linux_xanmod_latest.tuxedo-drivers, linuxPackages_xanmod_latest.tuxedo-drivers)
- linuxPackages_zen.tuxedo-drivers (linuxKernel.packages.linux_zen.tuxedo-drivers)
