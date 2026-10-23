From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.corefreq: 2.1.2 -> 2.1.7
Date: Fri, 23 Oct 2026 10:13:23 +0000
Message-ID: <553538.c6362582466@nixpkgs.nixlore.dev>
In-Reply-To: <553538@nixpkgs.nixlore.dev>
References: <553538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553538#issuecomment-6362582466
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553538`
Commit: [`4a507867e66694b3087b58b9bb6d4bbc387c7e57`](https://github.com/NixOS/nixpkgs/commit/4a507867e66694b3087b58b9bb6d4bbc387c7e57) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a507867e66694b3087b58b9bb6d4bbc387c7e57..pull/553538/head))
Merge: [`16c3908a4849ca67228604b761892828560186f1`](https://github.com/NixOS/nixpkgs/commit/16c3908a4849ca67228604b761892828560186f1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39936833295/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dhr8y1m3a1fn92hv7rvg97dnlhd2nb3k-corefreq-2.1.5 \
  /nix/store/22r1cs3cm7rsq9s22sx8qn6ikcwhcw7i-corefreq-2.1.5 \
  /nix/store/k94303yk4nhxiyl81zxfs6b0fgsx50ss-corefreq-2.1.5 \
  /nix/store/a6p6y5hjp5awcqxcfjc9ah1gcwv3hawn-corefreq-2.1.5 \
  /nix/store/jhhyksvlasbs1a1nnx4q8ss3zpg2k5qa-corefreq-2.1.5 \
  /nix/store/bmclzazidz25i2krayjb9if6grkj81l7-corefreq-2.1.5 \
  /nix/store/s4z4p9rwqkws1wm8s1wkjdwdp0c2rqlm-corefreq-2.1.5 \
  /nix/store/6w2sp6l61nbpk83vankp43jvaj1x3wr5-corefreq-2.1.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2n0vvdsyc0dcgr0j1ndfv95gk4v6g5mm-corefreq-2.1.5 \
  /nix/store/zbl2d06cxpwkck4vijrn5vv2m4ffjw34-corefreq-2.1.5 \
  /nix/store/bzb35nk8x2sg0mrqaanz1nh1pn6zwj3j-corefreq-2.1.5
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- linuxKernel.packages.linux_6_6.corefreq

  :white_check_mark: 8 packages built:

- linuxPackages.corefreq (linuxKernel.packages.linux_6_18.corefreq)
- linuxKernel.packages.linux_6_1.corefreq
- linuxKernel.packages.linux_6_12.corefreq
- linuxPackages_xanmod.corefreq (linuxKernel.packages.linux_xanmod.corefreq)
- linuxPackages_xanmod_latest.corefreq (linuxKernel.packages.linux_xanmod_latest.corefreq, linuxPackages_xanmod_stable.corefreq)
- linuxPackages_zen.corefreq (linuxKernel.packages.linux_zen.corefreq)
- linuxKernel.packages.linux_7_2.corefreq
- linuxPackages_latest.corefreq

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- linuxKernel.packages.linux_6_6.corefreq
- linuxKernel.packages.linux_7_2.corefreq
- linuxPackages_latest.corefreq

  :white_check_mark: 3 packages built:

- linuxKernel.packages.linux_6_1.corefreq
- linuxPackages.corefreq (linuxKernel.packages.linux_6_18.corefreq)
- linuxKernel.packages.linux_6_12.corefreq

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
