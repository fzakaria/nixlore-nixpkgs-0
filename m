From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snakemake-interface-report-plugins: 1.3.0 -> 2.0.1
Date: Sat, 31 Oct 2026 10:08:13 +0000
Message-ID: <499533.c6542049479@nixpkgs.nixlore.dev>
In-Reply-To: <499533@nixpkgs.nixlore.dev>
References: <499533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499533#issuecomment-6542049479
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 499533 --eval local`
Commit: [`3d095d5602af02fb7592b95d72216297d305e8d0`](https://github.com/NixOS/nixpkgs/commit/3d095d5602af02fb7592b95d72216297d305e8d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d095d5602af02fb7592b95d72216297d305e8d0..pull/499533/head))
Merge: [`2daddc24067d2f8f1d8f001f076f505fbda806c6`](https://github.com/NixOS/nixpkgs/commit/2daddc24067d2f8f1d8f001f076f505fbda806c6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41189879472/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bag85cqz5kp1xis5p3x16lshvqbck1ai-python3.13-snakemake-interface-report-plugins-2.0.1 \
  /nix/store/g4fwdm43kgwfl172zbrb32mzkj263pbf-python3.13-snakemake-interface-report-plugins-2.0.1-dist \
  /nix/store/v4nnj49p14cczxbfab6z0pbv346wvy9a-python3.14-snakemake-interface-report-plugins-2.0.1-dist \
  /nix/store/v826aadg6iqdpnkfczx28njwkga8apid-python3.14-snakemake-interface-report-plugins-2.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/irx98y6bmwqpa7cxi4fvdmz9v3bwjyg7-python3.13-snakemake-interface-report-plugins-2.0.1 \
  /nix/store/qlb7lix8bm4icyl9y9kcfza3ipg5ri5n-python3.14-snakemake-interface-report-plugins-2.0.1-dist \
  /nix/store/ilr8h050dljg880p9x0hfdal6d3y35nh-python3.14-snakemake-interface-report-plugins-2.0.1 \
  /nix/store/whq1mc1xmxja77d69w8zd4lnybfwyvil-python3.13-snakemake-interface-report-plugins-2.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cjn0wl8319x20bwwgq39hipbzg5pgkwr-python3.14-snakemake-interface-report-plugins-2.0.1 \
  /nix/store/7amc0iz2jmn66qbp3vyl1m0agiw018jw-python3.13-snakemake-interface-report-plugins-2.0.1-dist \
  /nix/store/lfq8d13lzni7van54sk1s85527bl3gzj-python3.14-snakemake-interface-report-plugins-2.0.1-dist \
  /nix/store/kr9f6a3564lp0l8brgsk9p707qdi3fk1-python3.13-snakemake-interface-report-plugins-2.0.1
```
---
### `x86_64-linux`

  :x: 15 packages failed to build:

- python313Packages.snakemake
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- python314Packages.snakemake-storage-plugin-xrootd
- snakemake
- python314Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake-executor-plugin-cluster-generic

  :white_check_mark: 2 packages built:

- python313Packages.snakemake-interface-report-plugins
- python314Packages.snakemake-interface-report-plugins

---
### `aarch64-linux`

  :x: 15 packages failed to build:

- python313Packages.snakemake
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- snakemake
- python314Packages.snakemake-storage-plugin-xrootd
- python314Packages.snakemake-storage-plugin-fs

  :white_check_mark: 2 packages built:

- python313Packages.snakemake-interface-report-plugins
- python314Packages.snakemake-interface-report-plugins

---
### `aarch64-darwin` (sandbox = true)

  :x: 13 packages failed to build:

- python313Packages.snakemake
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python314Packages.snakemake
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- snakemake

  :white_check_mark: 2 packages built:

- python313Packages.snakemake-interface-report-plugins
- python314Packages.snakemake-interface-report-plugins
