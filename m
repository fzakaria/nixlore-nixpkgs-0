From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.azure-mgmt-kusto: 3.4.0 -> 4.0.0
Date: Fri, 30 Oct 2026 23:24:22 +0000
Message-ID: <537273.c6535631094@nixpkgs.nixlore.dev>
In-Reply-To: <537273@nixpkgs.nixlore.dev>
References: <537273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537273#issuecomment-6535631094
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 537273 --eval local`
Commit: [`5446a2d3b0bc214f5156e0c9235944a319bfe679`](https://github.com/NixOS/nixpkgs/commit/5446a2d3b0bc214f5156e0c9235944a319bfe679) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5446a2d3b0bc214f5156e0c9235944a319bfe679..pull/537273/head))
Merge: [`8e24db1772937bbb4f5295cdfa33ae13a22c25a6`](https://github.com/NixOS/nixpkgs/commit/8e24db1772937bbb4f5295cdfa33ae13a22c25a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41142053852/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qbjk12zb71invn75aapm83g49br8dsic-python3.14-azure-mgmt-kusto-4.0.0-dist \
  /nix/store/3h4y2cdjczf08z0023k5bsnaa6c65cbq-python3.14-azure-mgmt-kusto-4.0.0 \
  /nix/store/l6srpaai6dg7n9aa02zar5aknl4l5xlk-python3.13-azure-mgmt-kusto-4.0.0-dist \
  /nix/store/a31vx66dijqww71ypf1vzi7h9qgz9frv-python3.13-azure-mgmt-kusto-4.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fhyyf4v20qd0wdpr6a2pybcdpsr10l3b-python3.14-azure-mgmt-kusto-4.0.0 \
  /nix/store/6891b2zhcb7hy0yfi0cc54cz89drzspa-python3.14-azure-mgmt-kusto-4.0.0-dist \
  /nix/store/w9qcz3mmvd3pw3ds1b3wwhrqlfqvkr68-python3.13-azure-mgmt-kusto-4.0.0 \
  /nix/store/gznc3rr8jpxnkw01wd9a0j9xlh29rj7d-python3.13-azure-mgmt-kusto-4.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aq6xrxc6kcxg9icykjhwg4disny5a682-python3.13-azure-mgmt-kusto-4.0.0 \
  /nix/store/p0fvd66dmfvfc790pri8m5l3zlk9knn7-python3.14-azure-mgmt-kusto-4.0.0 \
  /nix/store/agaljwb6cmdqf7ajd833pygjwhvmjia9-python3.14-azure-mgmt-kusto-4.0.0-dist \
  /nix/store/cgygcjksi4v07zwn3ajsriw5dp63p9dk-python3.13-azure-mgmt-kusto-4.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-kusto
- python313Packages.azure-mgmt-kusto

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-kusto
- python314Packages.azure-mgmt-kusto

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-kusto
- python314Packages.azure-mgmt-kusto
