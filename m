From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spinev-ble: 0.5.0 -> 0.7.0
Date: Sat, 21 Nov 2026 00:55:19 +0000
Message-ID: <590180.c7054604806@nixpkgs.nixlore.dev>
In-Reply-To: <590180@nixpkgs.nixlore.dev>
References: <590180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590180#issuecomment-7054604806
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590180`
Commit: [`df54ae8d8ce04de623c8a85a5ee646b6d0ee2321`](https://github.com/NixOS/nixpkgs/commit/df54ae8d8ce04de623c8a85a5ee646b6d0ee2321) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df54ae8d8ce04de623c8a85a5ee646b6d0ee2321..pull/590180/head))
Merge: [`6d7dd40c9281b3078ba890eed62e473604302039`](https://github.com/NixOS/nixpkgs/commit/6d7dd40c9281b3078ba890eed62e473604302039)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44840963397/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1mc1w9spmvig1aqpi4cpqjz7wvccdcmk-python3.14-spinev-ble-0.7.0-dist \
  /nix/store/yz0dwqkr5vsqcs98hm48lgz037j9s4bl-python3.13-spinev-ble-0.7.0-dist \
  /nix/store/pqak30bpx3gzh9asl1msjb804mrv94x7-python3.13-spinev-ble-0.7.0 \
  /nix/store/6h6wsax1jnsqavqz4dp8l75swpgwm97w-python3.14-spinev-ble-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pwnx41gvwb87cnhvaqhxm884dxy9spyp-python3.14-spinev-ble-0.7.0 \
  /nix/store/qgnzkgzv0bfyi2hb8ivyqc9jdq6wrbzy-python3.13-spinev-ble-0.7.0 \
  /nix/store/0fg2nwq2k3701q4v5y6vjbyv7wfllk8p-python3.14-spinev-ble-0.7.0-dist \
  /nix/store/i88kv5qhdhdd820hfmxl7dqlgdd8gbqb-python3.13-spinev-ble-0.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bkjwdkdq5l6v19c1lysd12hpgvkd2f35-python3.14-spinev-ble-0.7.0 \
  /nix/store/5f0s3gr48qv3cdp6yr73428501i5j9wp-python3.13-spinev-ble-0.7.0-dist \
  /nix/store/jgc221jaq9ljdwgmqm7sch91myidlmn3-python3.13-spinev-ble-0.7.0 \
  /nix/store/4b4jyzbh60sxw24rn29kkrp93shp8735-python3.14-spinev-ble-0.7.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.exicom_spin_ble

  :white_check_mark: 2 packages built:

- python313Packages.spinev-ble
- python314Packages.spinev-ble

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.exicom_spin_ble

  :white_check_mark: 2 packages built:

- python314Packages.spinev-ble
- python313Packages.spinev-ble

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.spinev-ble
- python314Packages.spinev-ble
