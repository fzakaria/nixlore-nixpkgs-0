From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: 1.5.2 -> 2.11.0
Date: Sat, 14 Nov 2026 22:40:30 +0000
Message-ID: <588367.c6885330227@nixpkgs.nixlore.dev>
In-Reply-To: <588367@nixpkgs.nixlore.dev>
References: <588367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588367#issuecomment-6885330227
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 588367`
Commit: [`c2f916ffb2bea0a70f29606fb3b353b65001ced1`](https://github.com/NixOS/nixpkgs/commit/c2f916ffb2bea0a70f29606fb3b353b65001ced1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2f916ffb2bea0a70f29606fb3b353b65001ced1..pull/588367/head))
Merge: [`de60683db1bf4e67ac7928234a119ad695e3caa0`](https://github.com/NixOS/nixpkgs/commit/de60683db1bf4e67ac7928234a119ad695e3caa0)

Triggered by @gabyx (647437)
Logs: https://github.com/gabyx/nixpkgs-review-gha/actions/runs/43648160491/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/9kvx9svnrx7c5awa3jllrmy0l4yr8qp7-ecapture-2.11.0 \
  /nix/store/jzkfa6p62nhd6p2x22xb9sy0ywk9zk1q-ecapture-2.11.0 \
  /nix/store/jl6jy6nyf5pi522j678804jy8fh0alsq-ecapture-2.11.0 \
  /nix/store/32am97fhyn1r4lsgv0n4pifllrkf6mj5-ecapture-2.11.0 \
  /nix/store/3pajs76ddsqhcxb27nfyn9qghf6km1y5-ecapture-2.11.0 \
  /nix/store/drhl7vx9glp4dplwrs9v22m6zb929hpf-ecapture-2.11.0 \
  /nix/store/6iqxz19j2cmsnbhv6fminxv67h53ap28-ecapture-2.11.0 \
  /nix/store/16i91s56pjja7jcqrazygy7xrarsmg1a-ecapture-2.11.0 \
  /nix/store/wxz2fvrg4xwl5hpdchgnm8f4ck062psv-ecapture-2.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/2lkx1897wacpryl8vxl4rb3jicg888d7-ecapture-2.11.0 \
  /nix/store/0g0pbsjh3iz0k4z5d81d0bx5zdzpwicv-ecapture-2.11.0 \
  /nix/store/r7inw45bkr95hkzqb60j0ffbc8a7ms4h-ecapture-2.11.0 \
  /nix/store/i090nxsij4d1nz9v93cfp2fkp5c0nn1c-ecapture-2.11.0 \
  /nix/store/r0xlmzdxfvwm7q8dz7h462037ql482yx-ecapture-2.11.0
```
---
### `x86_64-linux`
:white_check_mark: 9 packages built:

- ecapture
- linuxKernel.packages.linux_6_1.ecapture
- linuxKernel.packages.linux_6_12.ecapture
- linuxPackages.ecapture (linuxKernel.packages.linux_6_18.ecapture)
- linuxKernel.packages.linux_6_6.ecapture
- linuxPackages_latest.ecapture (linuxKernel.packages.linux_7_3.ecapture)
- linuxPackages_xanmod.ecapture (linuxKernel.packages.linux_xanmod.ecapture)
- linuxPackages_xanmod_latest.ecapture (linuxKernel.packages.linux_xanmod_latest.ecapture, linuxPackages_xanmod_stable.ecapture)
- linuxPackages_zen.ecapture (linuxKernel.packages.linux_zen.ecapture)

---
### `aarch64-linux`
:x: 1 package failed to build:

- linuxKernel.packages.linux_6_6.ecapture
:white_check_mark: 5 packages built:

- ecapture
- linuxKernel.packages.linux_6_1.ecapture
- linuxKernel.packages.linux_6_12.ecapture
- linuxPackages.ecapture (linuxKernel.packages.linux_6_18.ecapture)
- linuxPackages_latest.ecapture (linuxKernel.packages.linux_7_3.ecapture)
