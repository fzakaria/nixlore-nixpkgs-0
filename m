From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-spy: 0.5.0 -> 0.5.1
Date: Fri, 27 Nov 2026 05:29:46 +0000
Message-ID: <593506.c7210682291@nixpkgs.nixlore.dev>
In-Reply-To: <593506@nixpkgs.nixlore.dev>
References: <593506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593506#issuecomment-7210682291
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593506`
Commit: [`2d6603d3ea40d3121d68544f38057643359a531f`](https://github.com/NixOS/nixpkgs/commit/2d6603d3ea40d3121d68544f38057643359a531f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d6603d3ea40d3121d68544f38057643359a531f..pull/593506/head))
Merge: [`177feb22fbc4871e93dfe445ead3bca5ffaf0bd7`](https://github.com/NixOS/nixpkgs/commit/177feb22fbc4871e93dfe445ead3bca5ffaf0bd7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45945666982/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8iiq15jdgyr07n020lv2f0w2grgnxl4a-python3.14-shopify-spy-0.5.1-dist \
  /nix/store/304hvkdsa6af80w5l9nfzifwgkkr7cfb-python3.13-shopify-spy-0.5.1-dist \
  /nix/store/byamd4pgb4jngg4skc7ixfc3mmxkhlvd-python3.14-shopify-spy-0.5.1-dist \
  /nix/store/p8wiwmlrqsy2n04vlr3gya33v4dfml2a-python3.13-shopify-spy-0.5.1 \
  /nix/store/fvh8yhid0zcpgvd3z967g5cc2hh4wq0l-python3.14-shopify-spy-0.5.1 \
  /nix/store/nhgsxsjm8j6a9w3cbss8dw7q0xa2a7yn-python3.14-shopify-spy-0.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hbm968s89bmgikqd950nkwk0cv01qsbl-python3.13-shopify-spy-0.5.1-dist \
  /nix/store/3g11m7cnqiyxjb1v8nq0qcm9ivjdvg5x-python3.14-shopify-spy-0.5.1-dist \
  /nix/store/y7a8641z9dc1rfryl8dqwl62cz1fpzy0-python3.14-shopify-spy-0.5.1-dist \
  /nix/store/lk8z1fzkzbaxxvr5bs7fx554frhx0w1z-python3.14-shopify-spy-0.5.1 \
  /nix/store/70avw8916b8ih3zspf908x8k0r3l3irl-python3.13-shopify-spy-0.5.1 \
  /nix/store/y96iczq4qmyfjw6lar11psg7inj3sm71-python3.14-shopify-spy-0.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.shopify-spy
- shopify-spy
- python313Packages.shopify-spy

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.shopify-spy
- python314Packages.shopify-spy
- shopify-spy

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python313Packages.shopify-spy
- python314Packages.shopify-spy
- shopify-spy
