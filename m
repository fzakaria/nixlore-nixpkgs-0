From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcint: 6.1.3 -> 6.2.0
Date: Tue, 20 Oct 2026 03:40:09 +0000
Message-ID: <575112.c6282782308@nixpkgs.nixlore.dev>
In-Reply-To: <575112@nixpkgs.nixlore.dev>
References: <575112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575112#issuecomment-6282782308
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575112`
Commit: [`144d91586e2a0deeca6479bf6dc72aee8d638d85`](https://github.com/NixOS/nixpkgs/commit/144d91586e2a0deeca6479bf6dc72aee8d638d85) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/144d91586e2a0deeca6479bf6dc72aee8d638d85..pull/575112/head))
Merge: [`179396d1f99ff9e67323d7681626ab980f4b394f`](https://github.com/NixOS/nixpkgs/commit/179396d1f99ff9e67323d7681626ab980f4b394f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39361159198/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j9vawmfl8y828f3i48qdjklphk18wiqa-python3.14-dftd3-1.6.0-dist \
  /nix/store/29rfmp5vvw2kk24bbz4m269q4v2hykss-python3.14-pyscf-2.14.0-dist \
  /nix/store/c3da3sf45schdbjw13j7627ikkhf1np9-python3.14-pyscf-2.14.0 \
  /nix/store/3xhg7kf14x6fi8bn4lf77i1f2lwc9kwc-python3.13-dftd3-1.6.0 \
  /nix/store/qc2fvqadhzxbb4cvw4lrp86lcps3gvip-python3.14-dftd3-1.6.0 \
  /nix/store/2awr2ay5ibsq6vhi620kq1srqygx4pgn-python3.13-pyscf-2.14.0-dist \
  /nix/store/ncfbsvhf3ym1sqihd1avxc7zs79fwm5y-python3.13-dftd3-1.6.0-dist \
  /nix/store/jlnwz1zlr245xqzc0ymqv0p8yjbilh88-libcint-6.2.0 \
  /nix/store/226zfmy3lkmg6af0ax3kmfr4y2zp8lim-python3.13-pyscf-2.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ihm739m1p06jqcah895nik3y3gmj9rdd-libcint-6.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rxablp20mc83cmkr4x72xkgk3sb2pmwd-python3.14-pyscf-2.14.0-dist \
  /nix/store/khkrddrzpp2f1ifm68m29mgmxnyvsf7i-python3.13-pyscf-2.14.0 \
  /nix/store/zwby6ayq4a6p51p2d7885w81dsdlmim5-libcint-6.2.0 \
  /nix/store/4ga52dp813crid02svq4gjplnjzgs6cc-python3.13-pyscf-2.14.0-dist \
  /nix/store/2vkpisycp57zax3wncy6skwlcg5dmlx1-python3.14-pyscf-2.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- libcint
- python313Packages.pyscf
- python314Packages.pyscf
- python314Packages.simple-dftd3
- python313Packages.simple-dftd3

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.pyscf
- python314Packages.pyscf
- python314Packages.simple-dftd3
- python313Packages.simple-dftd3

  :white_check_mark: 1 package built:

- libcint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- libcint
- python313Packages.pyscf
- python314Packages.pyscf
