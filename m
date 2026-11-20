From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyomo: 6.10.1 -> 6.11.0
Date: Fri, 20 Nov 2026 21:30:52 +0000
Message-ID: <590708.c7051097219@nixpkgs.nixlore.dev>
In-Reply-To: <590708@nixpkgs.nixlore.dev>
References: <590708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590708#issuecomment-7051097219
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590708`
Commit: [`61c151bf07378703c740f24eafb6a0854db03eac`](https://github.com/NixOS/nixpkgs/commit/61c151bf07378703c740f24eafb6a0854db03eac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61c151bf07378703c740f24eafb6a0854db03eac..pull/590708/head))
Merge: [`d5efc3be75cf2541d96e9106f3feb825a2815eb0`](https://github.com/NixOS/nixpkgs/commit/d5efc3be75cf2541d96e9106f3feb825a2815eb0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44819702477/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x5f04ngim6js7brfzvs7qx9w5z4z5qz0-python3.14-pyomo-6.11.0-dist \
  /nix/store/n7gbj8y27x0xgqzsfl0003a2s573apdp-python3.13-pyomo-6.11.0-dist \
  /nix/store/nsdcw3jvlln9dbslkb7p6bxb7ni329sj-python3.14-pyomo-6.11.0 \
  /nix/store/0gzj2sbjrs2ffyj21n92mm6jpcs11k0s-python3.13-pyomo-6.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6k7agggk5x0m9xzny2qmdm8wrr6nch32-python3.13-pyomo-6.11.0 \
  /nix/store/wr0j4zlqd6jjvkpsmgg60qjmxn3myns7-python3.14-pyomo-6.11.0-dist \
  /nix/store/v50aq34w48fiwjx1k8ih2wiqm17ig8c5-python3.13-pyomo-6.11.0-dist \
  /nix/store/67mlkd5gqf16yx2izr0qvj5s9l3nb790-python3.14-pyomo-6.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z08xrfbn53rp8vyi1w0j05p1s16by947-python3.13-pyomo-6.11.0-dist \
  /nix/store/pflp0fm398s4ba9ip27fhh2nnfspc6zg-python3.14-pyomo-6.11.0 \
  /nix/store/3iwqym01bgy73dfr3l26w5qry1mqy678-python3.14-pyomo-6.11.0-dist \
  /nix/store/0w0yy32q16izd5x4qyqkjvvqxqp3ily4-python3.13-pyomo-6.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pyomo
- python313Packages.pyomo

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pyomo
- python313Packages.pyomo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pyomo
- python314Packages.pyomo
