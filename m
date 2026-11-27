From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.drbd: 9.3.4 -> 9.3.5
Date: Fri, 27 Nov 2026 04:25:01 +0000
Message-ID: <593470.c7209780297@nixpkgs.nixlore.dev>
In-Reply-To: <593470@nixpkgs.nixlore.dev>
References: <593470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593470#issuecomment-7209780297
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593470`
Commit: [`22ac3b265215de537c38848f5b679ac616d0316c`](https://github.com/NixOS/nixpkgs/commit/22ac3b265215de537c38848f5b679ac616d0316c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22ac3b265215de537c38848f5b679ac616d0316c..pull/593470/head))
Merge: [`2b5be4241f30dbca9fed8d2f957395b2cbdac93c`](https://github.com/NixOS/nixpkgs/commit/2b5be4241f30dbca9fed8d2f957395b2cbdac93c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45938775182/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j2632j2f8k9n41nmidqrb3ipawhja06z-drbd-9.3.5 \
  /nix/store/4adb6wm5w8bwjijg4vzcpqm2h5l9pw6d-drbd-9.3.5 \
  /nix/store/wy9nm0hladsidfzszrrgq9ar17l8z5gv-drbd-9.3.5 \
  /nix/store/rdpb7cl089dnhhb2nglwfgy093p9f75s-drbd-9.3.5 \
  /nix/store/dhdz4ibhl6ahigpchgqiyscl45a5sagx-drbd-9.3.5 \
  /nix/store/ky9s20vfbl3zs3l2v0bcar2w5l8j6z0y-drbd-9.3.5 \
  /nix/store/2h3nqd5w3f1m8ddrym4v94q6m5bb5p88-drbd-9.3.5 \
  /nix/store/8qayz8xqgbwbc8vmldz08mqy74dswcy7-drbd-9.3.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/68w3d7mg87x0r5i9zgnli98q50nzn69a-drbd-9.3.5 \
  /nix/store/5dy8ckwqr7hqnxjccbxb356hrsamzw5z-drbd-9.3.5 \
  /nix/store/djypkgpj40s5s2c7rsyzzkmn6wx0ahb6-drbd-9.3.5 \
  /nix/store/z8dx20szhaa5xglmpcn1p9qdm4717h6b-drbd-9.3.5 \
  /nix/store/8glj3kcdcnr0d9rhi3srqc071v8izf51-drbd-9.3.5
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- linuxPackages.drbd (linuxKernel.packages.linux_6_18.drbd)
- linuxKernel.packages.linux_6_12.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages_latest.drbd (linuxKernel.packages.linux_7_3.drbd)
- linuxPackages_xanmod.drbd (linuxKernel.packages.linux_xanmod.drbd)
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_latest.drbd, linuxPackages_xanmod_stable.drbd)
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- linuxKernel.packages.linux_6_1.drbd
- linuxKernel.packages.linux_6_6.drbd
- linuxKernel.packages.linux_6_12.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_18.drbd)
- linuxPackages_latest.drbd (linuxKernel.packages.linux_7_3.drbd)
