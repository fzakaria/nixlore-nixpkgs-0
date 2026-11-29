From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-bsblan: 6.2.1 -> 7.0.0
Date: Sun, 29 Nov 2026 01:18:17 +0000
Message-ID: <594585.c7248695214@nixpkgs.nixlore.dev>
In-Reply-To: <594585@nixpkgs.nixlore.dev>
References: <594585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594585#issuecomment-7248695214
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594585`
Commit: [`e99369ccf42a3705301edfd6a1cb8f75e8db4248`](https://github.com/NixOS/nixpkgs/commit/e99369ccf42a3705301edfd6a1cb8f75e8db4248) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e99369ccf42a3705301edfd6a1cb8f75e8db4248..pull/594585/head))
Merge: [`a23a4f4a525812424e4a3319fa34259802b11758`](https://github.com/NixOS/nixpkgs/commit/a23a4f4a525812424e4a3319fa34259802b11758)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46209756840/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xapc0x7himp6s90lyxdcm2ij7m1zd65d-python3.13-python-bsblan-7.0.0 \
  /nix/store/ihygj0cx17ri9jxljdij5gi4wqw324hq-python3.14-python-bsblan-7.0.0 \
  /nix/store/d22a672v1vq8kc43crpqf1qcv2biasbb-python3.14-python-bsblan-7.0.0-dist \
  /nix/store/0qs33qs985j4a45sp129sk4gs1khzv9k-python3.13-python-bsblan-7.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1pgcvggimsx31f8qgisi03jhxj778ck2-python3.14-python-bsblan-7.0.0 \
  /nix/store/9q1a59d805p6jyjnal96iayy2jy8pfwx-python3.13-python-bsblan-7.0.0-dist \
  /nix/store/5vylfi2h3y6ipmawkm7qscanh3fxg137-python3.14-python-bsblan-7.0.0-dist \
  /nix/store/l8x1w49q0rikc9wja52cpl1sd2hyjngl-python3.13-python-bsblan-7.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9f4jq4q9x1cjj3izi4jd0fjvvpxy80zz-python3.13-python-bsblan-7.0.0-dist \
  /nix/store/8569mixj1hdljmq0nsbr0fs80bgrpx57-python3.14-python-bsblan-7.0.0-dist \
  /nix/store/f59ixjsj55sisnyj22yvz4296ys3fkb5-python3.13-python-bsblan-7.0.0 \
  /nix/store/dpf9fd8y9iffq9ic34dw6ffgf7ivkzf7-python3.14-python-bsblan-7.0.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.bsblan

  :white_check_mark: 2 packages built:

- python313Packages.python-bsblan
- python314Packages.python-bsblan

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.bsblan

  :white_check_mark: 2 packages built:

- python314Packages.python-bsblan
- python313Packages.python-bsblan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.python-bsblan
- python314Packages.python-bsblan
