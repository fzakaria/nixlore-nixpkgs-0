From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldpd: 1.0.22 -> 1.0.23
Date: Sat, 07 Nov 2026 08:53:35 +0000
Message-ID: <584092.c6704729282@nixpkgs.nixlore.dev>
In-Reply-To: <584092@nixpkgs.nixlore.dev>
References: <584092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584092#issuecomment-6704729282
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584092`
Commit: [`dd6d3d5e8b50f2c09a8507f0b616dab987df5e24`](https://github.com/NixOS/nixpkgs/commit/dd6d3d5e8b50f2c09a8507f0b616dab987df5e24) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd6d3d5e8b50f2c09a8507f0b616dab987df5e24..pull/584092/head))
Merge: [`f0e8fcbee776e4f594afdd43d0bcb2b421626b09`](https://github.com/NixOS/nixpkgs/commit/f0e8fcbee776e4f594afdd43d0bcb2b421626b09)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42356611142/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fgz7292lfn89dgaw7hig4hqqjbajpnc0-lldpd-1.0.23-doc \
  /nix/store/64mgvpmi1p7ddqimfs02bp53cpzf641n-lldpd-1.0.23-man \
  /nix/store/6y8msyv2kfgxrgwz4irzz6gl4vzh5gh7-lldpd-1.0.23 \
  /nix/store/ma5r0j0h08v05cbchhi5vjh3ihb47kwq-lldpd-1.0.23-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b26ilf78p3zzqkvgl15951dyc5vpkq6k-lldpd-1.0.23-man \
  /nix/store/ypszl20gc258yajzpblyf1whis6108zq-lldpd-1.0.23 \
  /nix/store/j76dpbxb71yj5l2aqkkqjkn73fga3i52-lldpd-1.0.23-doc \
  /nix/store/cm8207l3kv8ckjv494nfcdhf47r7yjpj-lldpd-1.0.23-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ywdslrfi7812nr7ib0yr0idvk045dllp-lldpd-1.0.23-dev \
  /nix/store/7ybqz3j45s2ifrn32kf093wqf8ikrbbk-lldpd-1.0.23-doc \
  /nix/store/bxh22kbfpzcj0ir61hg7kvx5rvhhy01s-lldpd-1.0.23 \
  /nix/store/qg1x71gndqvbqjd59xrimxnaqd15v19g-lldpd-1.0.23-man
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lldpd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lldpd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lldpd
