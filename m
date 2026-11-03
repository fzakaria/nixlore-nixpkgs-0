From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftPackages.swift-certificates: 1.21.0 -> 1.21.1
Date: Tue, 03 Nov 2026 05:44:24 +0000
Message-ID: <582464.c6596431342@nixpkgs.nixlore.dev>
In-Reply-To: <582464@nixpkgs.nixlore.dev>
References: <582464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582464#issuecomment-6596431342
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582464`
Commit: [`37b1ed91833c76bf247865aa70e08e396a0e58be`](https://github.com/NixOS/nixpkgs/commit/37b1ed91833c76bf247865aa70e08e396a0e58be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/37b1ed91833c76bf247865aa70e08e396a0e58be..pull/582464/head))
Merge: [`18dcb53be2796029df9c861490e0bc80e03e22b8`](https://github.com/NixOS/nixpkgs/commit/18dcb53be2796029df9c861490e0bc80e03e22b8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41575780225/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j9g9af621zlmg8x1kycha7lk1mpi6l1z-protoc-gen-swift-1.39.0 \
  /nix/store/cfk92362irxcd5gafq6sv4s5f7wm7xfh-unxip-3.3 \
  /nix/store/r8b243n8jp8v5m1hvm6j9zmp32n2jwpz-swift-docc-6.3.3 \
  /nix/store/9g7l6mqi3rb41hqifadq12b749k210dv-swiftpm-6.3.3 \
  /nix/store/p7wshwn462k813yd65vipj7w5skkh858-swift-certificates-1.21.1-dev \
  /nix/store/nkyvp9wg0xsrijx836426dkbb6dvccac-swiftly-1.1.3 \
  /nix/store/0cc92vnrpf4m0ik15i1wwh5ngrwl3kbz-cgtcalc-0.1.0-unstable-2026-08-07 \
  /nix/store/4vm2vwv6rvkkdbz6drscrckr2ca57rf3-swift-certificates-1.21.1 \
  /nix/store/z127j1jx06ih54hq3aq5l9sikm0crdki-swift-format-6.3.3 \
  /nix/store/b6wx0qaprnp1dfyi7ybpy1dplacqrjs3-sourcekit-lsp-6.3.3 \
  /nix/store/pk4gzhz7fkq4xmv38ywpvi02r3hjpyr4-swiftpm-6.3.3-dev \
  /nix/store/39lrx4cf5i8bgmy2l21bj02wy123zg2c-swiftformat-0.64.3 \
  /nix/store/w8y4r8w18m08w18731m2a0x4ndb1vlbf-age-plugin-se-0.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j6isds71cglhnywjpap1ghv52j6k4dzq-xcodegen-2.44.1 \
  /nix/store/g17qbgm5n6jx0cz1c12zgnsr3x9mkrqq-swiftformat-0.64.3 \
  /nix/store/5n7d9npg1q8g41agqa6avvgxgm2ny607-dockutil-3.1.3 \
  /nix/store/36zapg0ivxm3i7xvp4rj19y69fvqynqb-autokbisw-2.0.1 \
  /nix/store/vyjw54skciv7k0ziibdz4vznz59q56si-swiftpm-6.3.3 \
  /nix/store/2wpzgg3ly777j8si55hibkk1jvddcp8i-unxip-3.3 \
  /nix/store/jnijlxaqal5p1vr2s7g1lgfifzdghjiv-swift-docc-6.3.3 \
  /nix/store/74nnkmp96x52gpg7ky4mcir6nvmw6r8s-dark-mode-notify-0-unstable-2022-07-18 \
  /nix/store/178k4ky1bvmir0lai6zxagzx9kds7ipz-pam-watchid-2-unstable-2024-12-24 \
  /nix/store/p72b18xf8lb6vpalc37cajanscr07wdr-xcodes-2.1.0 \
  /nix/store/0cnsgjkpfp5gggql68q7wyx5a2nx05xv-desktoppr-0.5 \
  /nix/store/m0ja7qain7nvyjygy7yaymqgz3yiwif1-swiftpm-6.3.3-dev \
  /nix/store/hpnlzvdwg3ldl1wwjxqhv6ld6jhx3ynh-swift-format-6.3.3 \
  /nix/store/smgjf4qcdd77959g45rwyjbirns163zh-swift-certificates-1.21.1-dev \
  /nix/store/s6n9biig56wg3abbifrqba1vyjijr47w-cgtcalc-0.1.0-unstable-2026-08-07 \
  /nix/store/63a5i1n4g91kl974s2vjiwvlbfld31jc-airdrop-cli-0-unstable-2025-07-14 \
  /nix/store/qs60y933bg3d37h0idkmpari6npkrsjc-sourcekit-lsp-6.3.3 \
  /nix/store/15w372dj12c3ahncbkk9myy27bajdmsi-swiftly-1.1.3 \
  /nix/store/dspbixndl0db3gxsjazd5c081wffyicz-container-1.5.0 \
  /nix/store/6zyfv2i2nq3wxsq5nsq0x07rllxv3yr6-swift-certificates-1.21.1
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- protoc-gen-swift
- age-plugin-se
- swift-format (swiftPackages.swift-format)
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- swiftPackages.swift-certificates
- swiftPackages.swift-docc
- swiftpm (swiftPackages.swiftpm)
- swiftPackages.swiftly
- unxip
- cgtcalc
- swiftformat

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- age-plugin-se
- needle
- protoc-gen-swift
- sentry-cli

  :white_check_mark: 18 packages built:

- airdrop-cli
- autokbisw
- cgtcalc
- container
- dark-mode-notify
- desktoppr
- dockutil
- pam-watchid
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- swift-format (swiftPackages.swift-format)
- swiftPackages.swift-certificates
- swiftPackages.swift-docc
- swiftPackages.swiftly
- swiftpm (swiftPackages.swiftpm)
- swiftformat
- unxip
- xcodegen
- xcodes
