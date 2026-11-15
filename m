From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.apfs: 0.3.21-unstable-2025-08-15 -> 0.3.22
Date: Sun, 15 Nov 2026 18:56:30 +0000
Message-ID: <588697.c6899548206@nixpkgs.nixlore.dev>
In-Reply-To: <588697@nixpkgs.nixlore.dev>
References: <588697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588697#issuecomment-6899548206
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 588697`
Commit: [`fa6952e610a4a171860653a1a49c1d0205db16f0`](https://github.com/NixOS/nixpkgs/commit/fa6952e610a4a171860653a1a49c1d0205db16f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa6952e610a4a171860653a1a49c1d0205db16f0..pull/588697/head))
Merge: [`92c659d5fcaa0dc8c6ef70ba331025cc8499fa8d`](https://github.com/NixOS/nixpkgs/commit/92c659d5fcaa0dc8c6ef70ba331025cc8499fa8d)

Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/43749233543/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/66wwi5677yl5nflvj8k95k538j1na91j-apfs-0.3.22-6.18.63 \
  /nix/store/g4imhp94mpfr7gxmqmprm7z4934ik0yg-apfs-0.3.22-7.3.4 \
  /nix/store/m0rg2qxmp1h67zzi4i0q2d363msi08d7-apfs-0.3.22-6.6.162 \
  /nix/store/27csga6pfkians0a7lgwn880lcwwhp6h-apfs-0.3.22-7.3.4 \
  /nix/store/9bjwp06radvphapw6hw5xsckk2fyq017-apfs-0.3.22-6.12.117 \
  /nix/store/i4xv13053mxm27ckkl46xypjs504w6r8-apfs-0.3.22-6.1.192 \
  /nix/store/128zjaxv3vgvm02ixl8lprwng4s87pjc-apfs-0.3.22-6.18.63 \
  /nix/store/pg3jvpmms9vm9ph56pa0m0vivzwa8hdz-apfs-0.3.22-7.3.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/xwmlbl3wbvb2yag4chaq7w8zbapf86df-apfs-0.3.22-6.12.117 \
  /nix/store/fb0qnzw741n8fqzk956mcdq5cbwvasfd-apfs-0.3.22-6.6.162 \
  /nix/store/x2c9p4i97h45vrlnnqkfjgnqnqqiyk7m-apfs-0.3.22-6.1.192 \
  /nix/store/lccf61z9g1dh9k8gmxdxy8kl9gkfs60h-apfs-0.3.22-6.18.63 \
  /nix/store/8bfnxa4hl9rd2mwm3xvw7bs8k6jm1jdq-apfs-0.3.22-7.3.4
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- linuxPackages.apfs (linuxKernel.packages.linux_6_18.apfs)
- linuxKernel.packages.linux_6_6.apfs
- linuxKernel.packages.linux_6_1.apfs
- linuxPackages_latest.apfs (linuxKernel.packages.linux_7_3.apfs)
- linuxKernel.packages.linux_6_12.apfs
- linuxPackages_xanmod_stable.apfs (linuxKernel.packages.linux_xanmod_latest.apfs, linuxPackages_xanmod_latest.apfs)
- linuxPackages_xanmod.apfs (linuxKernel.packages.linux_xanmod.apfs)
- linuxPackages_zen.apfs (linuxKernel.packages.linux_zen.apfs)

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- linuxPackages.apfs (linuxKernel.packages.linux_6_18.apfs)
- linuxKernel.packages.linux_6_1.apfs
- linuxKernel.packages.linux_6_6.apfs
- linuxPackages_latest.apfs (linuxKernel.packages.linux_7_3.apfs)
- linuxKernel.packages.linux_6_12.apfs
