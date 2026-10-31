From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-zfs-exporter: 2.4.2 -> 2.5.2
Date: Sat, 31 Oct 2026 05:48:21 +0000
Message-ID: <575499.c6539735311@nixpkgs.nixlore.dev>
In-Reply-To: <575499@nixpkgs.nixlore.dev>
References: <575499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575499#issuecomment-6539735311
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575499`
Commit: [`050b76955a30914aec7662c305214f2a277c6861`](https://github.com/NixOS/nixpkgs/commit/050b76955a30914aec7662c305214f2a277c6861) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/050b76955a30914aec7662c305214f2a277c6861..pull/575499/head))
Merge: [`e2a8df6c64dec7a066fd518bf941ee7933b49b3b`](https://github.com/NixOS/nixpkgs/commit/e2a8df6c64dec7a066fd518bf941ee7933b49b3b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41173235042/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f5gfa5y391dgi8s7kv6cxxwfny87v191-zfs_exporter-2.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s3s9hng0mpa3561lglr1d8jay9ix2c9z-zfs_exporter-2.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r5affxs8mfccsl9l26xw8qa0n5iav0p1-zfs_exporter-2.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-zfs-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-zfs-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-zfs-exporter
