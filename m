From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stookwijzer: 1.6.1 -> 1.6.2
Date: Tue, 03 Nov 2026 03:58:42 +0000
Message-ID: <582510.c6595078919@nixpkgs.nixlore.dev>
In-Reply-To: <582510@nixpkgs.nixlore.dev>
References: <582510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582510#issuecomment-6595078919
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582510`
Commit: [`420bbaa4080bcb1e72af73c3175ca84db0993cd1`](https://github.com/NixOS/nixpkgs/commit/420bbaa4080bcb1e72af73c3175ca84db0993cd1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/420bbaa4080bcb1e72af73c3175ca84db0993cd1..pull/582510/head))
Merge: [`b0e5079ccdec7add63c845dddd66e99ec55e24a0`](https://github.com/NixOS/nixpkgs/commit/b0e5079ccdec7add63c845dddd66e99ec55e24a0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41574981770/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w49fspbp0w2isd429m7hz49dwia8cjas-python3.13-stookwijzer-1.6.2-dist \
  /nix/store/4rn323n94zm5kakmqlqn4m9iw693ywsy-python3.14-stookwijzer-1.6.2 \
  /nix/store/d882jqrdlz3whg1rzvgs55q1adan774l-python3.13-stookwijzer-1.6.2 \
  /nix/store/0hi5am4sm1pzgq3ra3q9f4klcml4mkav-homeassistant-test-stookwijzer-2026.10.4 \
  /nix/store/rzjcfmzjdbjv6j7lg1xrbqi8mxp950a4-python3.14-stookwijzer-1.6.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sls6r489j95hdvylvgdkibr18nysw5g6-python3.14-stookwijzer-1.6.2-dist \
  /nix/store/iqx0hqraqajgmcr1n7bby19w124c4sj6-python3.14-stookwijzer-1.6.2 \
  /nix/store/106plqcqvjz0522igmnjlimws7b16s42-python3.13-stookwijzer-1.6.2-dist \
  /nix/store/hw0ai16pnj8905milxrb2qpfkvhb4jgn-homeassistant-test-stookwijzer-2026.10.4 \
  /nix/store/yq75dw4dkhgnmb6gdr8h35k94m40kxah-python3.13-stookwijzer-1.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8zpdbmfzdd6a9kmcw30jicwjw786ama-python3.13-stookwijzer-1.6.2-dist \
  /nix/store/n8l65aw9y720z8jrycg13zcv8xnw4qil-python3.14-stookwijzer-1.6.2-dist \
  /nix/store/jpl5ly2cfv6w00fb1rsgzzllvvy9n7jq-python3.13-stookwijzer-1.6.2 \
  /nix/store/dwvlk2pb21xzrmm2zfda9l3yph8cdqqg-python3.14-stookwijzer-1.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.stookwijzer
- python313Packages.stookwijzer
- tests.home-assistant-components.stookwijzer

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.stookwijzer
- python314Packages.stookwijzer
- tests.home-assistant-components.stookwijzer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.stookwijzer
- python314Packages.stookwijzer
