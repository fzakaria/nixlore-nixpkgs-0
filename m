From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvfs: 0.1.0-unstable-2026-09-09 -> 0-unstable-2026-10-21
Date: Sat, 24 Oct 2026 23:45:18 +0000
Message-ID: <577837.c6391028908@nixpkgs.nixlore.dev>
In-Reply-To: <577837@nixpkgs.nixlore.dev>
References: <577837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577837#issuecomment-6391028908
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577837`
Commit: [`e28c33c7f7e3182f4c8722b623eaf11940096d55`](https://github.com/NixOS/nixpkgs/commit/e28c33c7f7e3182f4c8722b623eaf11940096d55) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e28c33c7f7e3182f4c8722b623eaf11940096d55..pull/577837/head))
Merge: [`5564380671077bd755d2d3a7732bdbf98c5fceef`](https://github.com/NixOS/nixpkgs/commit/5564380671077bd755d2d3a7732bdbf98c5fceef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40142896008/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ms7yi0jckr3bn7v61h11w0ac5nnwfqrw-openvfs-0-unstable-2026-10-21-lib \
  /nix/store/9sdfirjv79lxai2pn2n8l286lkz4s7hp-openvfs-0-unstable-2026-10-21-dev \
  /nix/store/bjad4c5was1wfr1y4dz4yfpy77ii2f7k-nextcloud-client-35.0.0 \
  /nix/store/x0slzkdidl5vl2wy3gkiqgwvkv7zgafv-openvfs-0-unstable-2026-10-21 \
  /nix/store/x30j95aa0nlapsmvd4ygw02pzarz49xl-nextcloud-client-35.0.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ws5kpnfg2qh2bvaadpk3r6z9sx9x16hf-openvfs-0-unstable-2026-10-21 \
  /nix/store/nmdjs0n5w0si0zkcdd05hbxlg7v7ncn1-nextcloud-client-35.0.0-dev \
  /nix/store/yqfbd29ay3zpni41k0l48v1vgzgwlgin-nextcloud-client-35.0.0 \
  /nix/store/jfysfsrzx3wn1k8k4gz3wpl54gs5847i-openvfs-0-unstable-2026-10-21-lib \
  /nix/store/xm8q53vq61hflpxhxvjm3fh0mx75sihf-openvfs-0-unstable-2026-10-21-dev
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- openvfs
- nextcloud-client

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- openvfs
- nextcloud-client
