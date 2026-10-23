From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic-desktop-video: 16.3 -> 16.4
Date: Fri, 23 Oct 2026 03:17:09 +0000
Message-ID: <558779.c6356534830@nixpkgs.nixlore.dev>
In-Reply-To: <558779@nixpkgs.nixlore.dev>
References: <558779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558779#issuecomment-6356534830
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558779`
Commit: [`8f500111478c47e386514c547c2f7290488b6794`](https://github.com/NixOS/nixpkgs/commit/8f500111478c47e386514c547c2f7290488b6794) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f500111478c47e386514c547c2f7290488b6794..pull/558779/head))
Merge: [`e3e360fb01d9ffa77e65b56eed355e4dc7a45ba8`](https://github.com/NixOS/nixpkgs/commit/e3e360fb01d9ffa77e65b56eed355e4dc7a45ba8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39893648921/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yr8k8s2500s0wmn3dzmkhai3iqh8i4l9-blackmagic-desktop-video-16.4 \
  /nix/store/9z145dvn9w06dpks3pr2l5ns1gavpgpg-decklink-16.4 \
  /nix/store/ypyz3wgd40nzab2zl63hq73hkyl8r0pa-decklink-16.4 \
  /nix/store/vifz4j3ykz01l8ngmmb74b7ciqj6cjj4-decklink-16.4 \
  /nix/store/zdpw21fl0c656j37vv7x4nify3gvx5xv-decklink-16.4 \
  /nix/store/893qlgcgln32svd8xbmn1vxp5sd9rn2m-decklink-16.4 \
  /nix/store/hybw5yy43a37wiaadmqhkizd3wml9y72-decklink-16.4 \
  /nix/store/b55444ylvh8p659mln4p76m7p0rzxcf7-decklink-16.4 \
  /nix/store/ik7blgbb6fm14isxafi5nr6bjnj23naa-decklink-16.4 \
  /nix/store/hpaqj8brq30cr4wdmj3dfjp8y7wic4sv-decklink-16.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2ph26vhfki74i5hw10dq5rh6s39cmwfh-blackmagic-desktop-video-16.4
```
---
### `x86_64-linux`

  :fast_forward: 3 packages present in ofBorgs evaluation, but not found in the checkout:

- linuxKernel.packages.linux_5_10.decklink
- linuxKernel.packages.linux_5_15.decklink
- linuxKernel.packages.linux_7_1.decklink

  :white_check_mark: 10 packages built:

- blackmagic-desktop-video
- linuxPackages.decklink (linuxKernel.packages.linux_6_18.decklink)
- linuxKernel.packages.linux_6_1.decklink
- linuxKernel.packages.linux_6_6.decklink
- linuxKernel.packages.linux_6_12.decklink
- linuxKernel.packages.linux_7_2.decklink
- linuxPackages_xanmod_latest.decklink (linuxKernel.packages.linux_xanmod_latest.decklink, linuxPackages_xanmod_stable.decklink)
- linuxPackages_xanmod.decklink (linuxKernel.packages.linux_xanmod.decklink)
- linuxPackages_zen.decklink (linuxKernel.packages.linux_zen.decklink)
- linuxPackages_latest.decklink

---
### `aarch64-linux`

  :fast_forward: 3 packages present in ofBorgs evaluation, but not found in the checkout:

- linuxKernel.packages.linux_5_10.decklink
- linuxKernel.packages.linux_5_15.decklink
- linuxKernel.packages.linux_7_1.decklink

  :x: 6 packages failed to build:

- linuxKernel.packages.linux_6_12.decklink
- linuxPackages.decklink (linuxKernel.packages.linux_6_18.decklink)
- linuxKernel.packages.linux_6_1.decklink
- linuxKernel.packages.linux_7_2.decklink
- linuxKernel.packages.linux_6_6.decklink
- linuxPackages_latest.decklink

  :white_check_mark: 1 package built:

- blackmagic-desktop-video

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
