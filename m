From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywfa: 0.5.1 -> 0.6.0
Date: Sun, 25 Oct 2026 10:10:12 +0000
Message-ID: <577630.c6396338882@nixpkgs.nixlore.dev>
In-Reply-To: <577630@nixpkgs.nixlore.dev>
References: <577630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577630#issuecomment-6396338882
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577630`
Commit: [`7a3153f222611daf68a8335033b471190c928359`](https://github.com/NixOS/nixpkgs/commit/7a3153f222611daf68a8335033b471190c928359) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a3153f222611daf68a8335033b471190c928359..pull/577630/head))
Merge: [`69bd4b21e490c4e3145bc0866ecd209886de7871`](https://github.com/NixOS/nixpkgs/commit/69bd4b21e490c4e3145bc0866ecd209886de7871)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40183368127/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pj1w3smcli1jzgnn54n3am082p8gx12v-python3.13-pywfa-0.6.0-dist \
  /nix/store/prx2gls4vwfx51h6glgdm8pkpml2jdyz-python3.14-pywfa-0.6.0-dist \
  /nix/store/701z53sw8sq15ayn4an1cyyxkya031z3-python3.13-pywfa-0.6.0 \
  /nix/store/1jpwd566ln9zplg7a5snbd7ffp1ckzjv-python3.14-pywfa-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/15xh2rykimn4mcqx7v2c8rmzzyz2glbi-python3.14-pywfa-0.6.0 \
  /nix/store/7ykx93i3ikpdjpwmjw3i2qzm9xhvh0pf-python3.13-pywfa-0.6.0-dist \
  /nix/store/pqv9bgd3mbqx3rjzxrdr9f2lmixdbah1-python3.14-pywfa-0.6.0-dist \
  /nix/store/lxypzk3crj59cpcrp2rqxm005jf97aaa-python3.13-pywfa-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/14vcriqmy9f2hsv21ayr9531230lalfi-python3.14-pywfa-0.6.0 \
  /nix/store/qqamkycxf7xgj9jfr3g7rm365fvb6wyp-python3.14-pywfa-0.6.0-dist \
  /nix/store/pvkc99cqhv78c9y9bazn5gi1qnayb6c9-python3.13-pywfa-0.6.0-dist \
  /nix/store/rfsjiz8yzjifgy70pdh5xvk06gf94ygn-python3.13-pywfa-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pywfa
- python313Packages.pywfa

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pywfa
- python313Packages.pywfa

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pywfa
- python314Packages.pywfa
