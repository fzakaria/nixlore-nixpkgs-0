From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.troposphere: 4.10.2 -> 4.11.1
Date: Thu, 22 Oct 2026 01:17:26 +0000
Message-ID: <566968.c6330312908@nixpkgs.nixlore.dev>
In-Reply-To: <566968@nixpkgs.nixlore.dev>
References: <566968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566968#issuecomment-6330312908
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566968`
Commit: [`53f6211cf4f47f702bf59bf831d078a8d24d93ab`](https://github.com/NixOS/nixpkgs/commit/53f6211cf4f47f702bf59bf831d078a8d24d93ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53f6211cf4f47f702bf59bf831d078a8d24d93ab..pull/566968/head))
Merge: [`691916ffec137e3fa4f492e6bd9f6f42ddbecaa0`](https://github.com/NixOS/nixpkgs/commit/691916ffec137e3fa4f492e6bd9f6f42ddbecaa0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39704371696/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ffm6f5g4v0vz80z4qd9adkq2c12wqifa-python3.14-troposphere-4.11.0 \
  /nix/store/d1f1kw591rkny7rhn1wfvvmpwq018977-python3.13-troposphere-4.11.0 \
  /nix/store/1472zphi0q05imv43lwg8svy6c74pr42-python3.13-troposphere-4.11.0-dist \
  /nix/store/26cqgpw29lk5a1ilwpwsr0jmxh997v08-python3.14-troposphere-4.11.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/88j3irn11cq8zm35n8ixndb45d4ksz70-python3.14-troposphere-4.11.0 \
  /nix/store/nhrz23b3sj9jqghwd27yviz5m82cjcwc-python3.13-troposphere-4.11.0 \
  /nix/store/3wizs3d53wa499170425yl546k4iijiw-python3.13-troposphere-4.11.0-dist \
  /nix/store/kc3s4pk525f75rxmq6hb71mx4v093nww-python3.14-troposphere-4.11.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0ghb39pdsb8c58f8797l8drlgg9qi0jp-python3.14-troposphere-4.11.0 \
  /nix/store/ddpbcsqzqqv8n1i1xr1mqlji4n0dndvd-python3.14-troposphere-4.11.0-dist \
  /nix/store/lzd7v9cal2w8wadqgqkvs5vs5n4dwcsp-python3.13-troposphere-4.11.0-dist \
  /nix/store/k34l7ib860w8ypb858wzgj511v260mxz-python3.13-troposphere-4.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.troposphere
- python314Packages.troposphere

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.troposphere
- python313Packages.troposphere

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.troposphere
- python314Packages.troposphere
