From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-resource: 24.0.0 -> 26.0.0
Date: Sat, 31 Oct 2026 13:50:03 +0000
Message-ID: <488610.c6544222216@nixpkgs.nixlore.dev>
In-Reply-To: <488610@nixpkgs.nixlore.dev>
References: <488610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488610#issuecomment-6544222216
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 488610 --eval local`
Commit: [`73b77213f28dae6db0544636433593fa954730dd`](https://github.com/NixOS/nixpkgs/commit/73b77213f28dae6db0544636433593fa954730dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/73b77213f28dae6db0544636433593fa954730dd..pull/488610/head))
Merge: [`4f63dfcf007c698a042b18ad7c67ba95deb10d00`](https://github.com/NixOS/nixpkgs/commit/4f63dfcf007c698a042b18ad7c67ba95deb10d00)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41202075322/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9g0ih8f4rmlwnmyi7wsaii99q433j3cc-python3.14-azure-mgmt-resource-26.0.0 \
  /nix/store/2kfr92hamgh4xypsqzh0n7d84p7windp-scoutsuite-5.14.0-dist \
  /nix/store/6rjxm2hz6yrbv38gvwsd37yikn62b1cb-python3.13-azure-mgmt-resource-26.0.0-dist \
  /nix/store/b978gzmkk2n8m0xngmk81b566fvm5ssb-python3.13-azure-mgmt-resource-26.0.0 \
  /nix/store/jqifc5mr0icmv97wqyilzilmm57g3cy8-prowler-5.47.0 \
  /nix/store/qrgbr0bplflf4cpmn8z6frynn4p4bpqk-pgadmin-9.18 \
  /nix/store/0im2mwxaky0yx1f2q2772i6ypw1y9r5f-pgadmin-9.18-dist \
  /nix/store/89vmmi9wcyixys9lisgvjm746zn7k0b9-azurefox-1.5.0-dist \
  /nix/store/bi9zpz8mf9p57392hwpi4vh797mkgssc-pgadmin-9.18 \
  /nix/store/cfrq3v53f5y017dg9fsvq9yf8zf544sv-pgadmin-9.18-dist \
  /nix/store/ykiwfh4409vnagav8x9s0vpslapnr7m3-prowler-5.47.0-dist \
  /nix/store/qzj6479hmgq90zhpbz7l7kh0cvdgjaqv-scoutsuite-5.14.0 \
  /nix/store/alwhvakgwk5g80lk3bqn9s7m59ayss38-azurefox-1.5.0 \
  /nix/store/zg66v5xwlj18845pfshlshvx9ixv20d9-python3.14-azure-mgmt-resource-26.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l8iwn8a2p0wrj6752zz11n51qw2g14hi-prowler-5.47.0 \
  /nix/store/rp5q343ysfwrp445hfjzvfdz8xlssfc9-pgadmin-9.18 \
  /nix/store/gdfc767jkbn1jld9ahfkp64lk8snl6na-prowler-5.47.0-dist \
  /nix/store/5v668liwndq7cw02ql5f8khqna8xzii5-python3.14-azure-mgmt-resource-26.0.0-dist \
  /nix/store/yxscp5bmfk5511pawb2qx9y4aipr2bc9-pgadmin-9.18-dist \
  /nix/store/5zlwsks2963ddzx49nkrljx8agilbnkk-azurefox-1.5.0 \
  /nix/store/yxh4ld75r8h47gllrlvk2nramfwfnxyg-scoutsuite-5.14.0 \
  /nix/store/9zrmak208g4h8llwy6j9c8124nj5ljrg-python3.13-azure-mgmt-resource-26.0.0 \
  /nix/store/6589m3bwxdm64pvlym619hgdxwx8fld8-python3.13-azure-mgmt-resource-26.0.0-dist \
  /nix/store/axjq3acdxvxlh6gc2gllzbbs6mz961jq-python3.14-azure-mgmt-resource-26.0.0 \
  /nix/store/v84c71mz0x6iazslsqyl2fx6k5yh1fi9-pgadmin-9.18-dist \
  /nix/store/ggf7xmqb7qb1kb8bqcvxjyjacpi5bxh0-scoutsuite-5.14.0-dist \
  /nix/store/pwif9w16f92zgg9vbqcj0x86vxyz8l09-azurefox-1.5.0-dist \
  /nix/store/am1r583sn5z9wkq98q2yb4rwri1idnmm-pgadmin-9.18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x0kj5p0njgxi3qc6q0cz55p7f0z983lx-azurefox-1.5.0 \
  /nix/store/yq5rmbq0j2x3qwg7vg2vwa2sa8kb92j8-scoutsuite-5.14.0 \
  /nix/store/99d3b6ic710rvm6yysf5gmb5jbnddmgi-python3.13-azure-mgmt-resource-26.0.0-dist \
  /nix/store/4yxln1lcnbfxjv91v77pqh256pc3h6w4-python3.14-azure-mgmt-resource-26.0.0 \
  /nix/store/dw8r20f8v78p6njv6c793xdj6xxw9bmm-prowler-5.47.0-dist \
  /nix/store/hvjfm6a47aw5n0wwnam83s6cyzxyh0w5-prowler-5.47.0 \
  /nix/store/4917m3l8hdqdd3svgffixdyyxy6s4929-python3.14-azure-mgmt-resource-26.0.0-dist \
  /nix/store/cvp3zh6wcxjgrg2gq15q3d96rd0rr0an-scoutsuite-5.14.0-dist \
  /nix/store/c008xkavqmsmsi6xhifbba4is9kkzwlv-python3.13-azure-mgmt-resource-26.0.0 \
  /nix/store/b26p07kaymk4yx1fwl93q5lkg29lgsg5-azurefox-1.5.0-dist
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- azure-cli
- aks-mcp-server
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 7 packages built:

- azurefox
- pgadmin4
- pgadmin4-desktopmode
- python314Packages.azure-mgmt-resource
- scoutsuite
- python313Packages.azure-mgmt-resource
- prowler

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- aks-mcp-server
- azure-mcp
- azure-cli

  :white_check_mark: 7 packages built:

- azurefox
- pgadmin4-desktopmode
- pgadmin4
- python314Packages.azure-mgmt-resource
- scoutsuite
- python313Packages.azure-mgmt-resource
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :x: 2 packages failed to build:

- pgadmin4
- pgadmin4-desktopmode

  :white_check_mark: 5 packages built:

- azurefox
- prowler
- python313Packages.azure-mgmt-resource
- python314Packages.azure-mgmt-resource
- scoutsuite
