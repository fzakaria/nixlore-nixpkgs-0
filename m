From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urwidtrees: 1.0.4 -> 1.1.1
Date: Fri, 30 Oct 2026 07:27:18 +0000
Message-ID: <580102.c6517356877@nixpkgs.nixlore.dev>
In-Reply-To: <580102@nixpkgs.nixlore.dev>
References: <580102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580102#issuecomment-6517356877
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580102`
Commit: [`179cdfd72de7de65742f0f38eaa78ee1b976c9e9`](https://github.com/NixOS/nixpkgs/commit/179cdfd72de7de65742f0f38eaa78ee1b976c9e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/179cdfd72de7de65742f0f38eaa78ee1b976c9e9..pull/580102/head))
Merge: [`56601167f225db43c9ad6fc051b780afd95f0eb0`](https://github.com/NixOS/nixpkgs/commit/56601167f225db43c9ad6fc051b780afd95f0eb0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41019719132/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wxcwbglcxqhwbhkga8k3a79xiclh9z10-stig-0.14.2a0 \
  /nix/store/phhmq85y9s0csyqp8f6djnp8y6a9gfqf-python3.13-urwidtrees-1.1.0-dist \
  /nix/store/gsp8x59y8y190ygcjqkvsya8wcbayfl9-python3.13-urwidtrees-1.1.0 \
  /nix/store/8ypg3d5439dgqs51rxgncv1qh6576v1w-alot-0.12 \
  /nix/store/l61869ifkyfcmmdvnhdqwj6pvbngpphp-stig-0.14.2a0-dist \
  /nix/store/4xs450pgg4jn6in09jxc6i246a5dvk26-python3.14-urwidtrees-1.1.0 \
  /nix/store/mwy85rk0zkffz91a1q7vdln0sb1hn0zh-python3.14-urwidtrees-1.1.0-dist \
  /nix/store/xi19f12ivqbm1082safivbwpl8v436bh-alot-0.12-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d8311hnmrz7i6wssznaq899sfdm2rqw3-python3.13-urwidtrees-1.1.0 \
  /nix/store/yb7d43gl6zjpg4svy7438nxvx8cv4gnx-python3.14-urwidtrees-1.1.0-dist \
  /nix/store/7qjaijg6arcmnkma3ripk0fk2s24m6iy-alot-0.12 \
  /nix/store/lk2b2aicr8wmzdp7gh5bk18xmk3kj2q3-alot-0.12-dist \
  /nix/store/ggww1almrsybm7l7k4c1yz7g9kzy5mfc-python3.13-urwidtrees-1.1.0-dist \
  /nix/store/fi85gwzn0l507gd1q0rfgzg82v2amkaf-stig-0.14.2a0 \
  /nix/store/06wckwkfm4qx73kysam3zmx8vm1s3p5v-python3.14-urwidtrees-1.1.0 \
  /nix/store/xsb89d7myvc390yw2vi6akibyv7dbp3p-stig-0.14.2a0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/40r2qmv22bpdln76mk2libh2bdhx398i-python3.14-urwidtrees-1.1.0-dist \
  /nix/store/378bnpq74ynzgxbmv81kfav3kflmlny6-stig-0.14.2a0 \
  /nix/store/05qmb4d65nkq9rhgviw06v1cy0hlv37w-python3.14-urwidtrees-1.1.0 \
  /nix/store/q6qflraa1xv88gw1sb45ga05rlgbddkh-stig-0.14.2a0-dist \
  /nix/store/s3amabm9sf8j5pb1z9dfdip58319hnzn-python3.13-urwidtrees-1.1.0 \
  /nix/store/735mm5qx5axlzcdhikjapl82j6h36xcr-python3.13-urwidtrees-1.1.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.urwidtrees
- python314Packages.urwidtrees
- alot
- stig

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.urwidtrees
- python313Packages.urwidtrees
- stig
- alot

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- python313Packages.urwidtrees
- python314Packages.urwidtrees
- stig
