From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bump-my-version: 1.8.1 -> 1.8.4
Date: Fri, 27 Nov 2026 03:51:59 +0000
Message-ID: <593932.c7209333068@nixpkgs.nixlore.dev>
In-Reply-To: <593932@nixpkgs.nixlore.dev>
References: <593932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593932#issuecomment-7209333068
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593932`
Commit: [`ad80a0c60b09e95567825ca8a32cb63e277289d3`](https://github.com/NixOS/nixpkgs/commit/ad80a0c60b09e95567825ca8a32cb63e277289d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad80a0c60b09e95567825ca8a32cb63e277289d3..pull/593932/head))
Merge: [`1eae956f85d35d98cf208f3ad70e5f1614ef610a`](https://github.com/NixOS/nixpkgs/commit/1eae956f85d35d98cf208f3ad70e5f1614ef610a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45935568702/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5x444y1fa952kpbgivs6i22m5qxdb1ac-python3.14-bump-my-version-1.8.4 \
  /nix/store/9yx47c7c05z8g45g54lskwxiv8l7a1b5-python3.14-bump-my-version-1.8.4-dist \
  /nix/store/1h51rsa2zb0130af2cwnx0f6si15l4qw-python3.14-bump-my-version-1.8.4-dist \
  /nix/store/9q6p6xlvpmn0cf47k7jsxjaw9xhkp151-python3.13-bump-my-version-1.8.4-dist \
  /nix/store/jilj6w0wdl5j5xx89dvb9mpyr84l4ipm-python3.13-bump-my-version-1.8.4 \
  /nix/store/flms9kkwwrs2s6m5ypi0lhssyg2bgyqp-python3.14-bump-my-version-1.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ws0khkck1bz0ipi2lahx41058h3dn6a0-python3.14-bump-my-version-1.8.4-dist \
  /nix/store/sf5xm3c9sk1d69dispkn6vac1l560ly4-python3.13-bump-my-version-1.8.4-dist \
  /nix/store/z3q56p0difkxjvbc3gakrb501ggv95a7-python3.14-bump-my-version-1.8.4 \
  /nix/store/952la3k634cgc3n2j0zfmkklk1dvlx6c-python3.13-bump-my-version-1.8.4 \
  /nix/store/jhxxsib5c83vnjcymlzwrbph9ap9ndnw-python3.14-bump-my-version-1.8.4-dist \
  /nix/store/1bhzk8bc3y3allg4svghp20z4744azci-python3.14-bump-my-version-1.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fma76q3fvclclyw82r3z67576c76i79a-python3.13-bump-my-version-1.8.4-dist \
  /nix/store/8j3yhj5cw2l79jhlr4h5h0y5a2icxn3g-python3.14-bump-my-version-1.8.4 \
  /nix/store/z4nwfykgzjjva0akj28b84csajb3jsfc-python3.13-bump-my-version-1.8.4 \
  /nix/store/9p2vfyr1bzj7r420rll44wpjy0rs4kkp-python3.14-bump-my-version-1.8.4-dist \
  /nix/store/pabm1q2447ihaqiyr2i6j8wv2jshs9pl-python3.14-bump-my-version-1.8.4 \
  /nix/store/p3lgbmf9ixhgszjlnmxp3w4qx8qmh1pv-python3.14-bump-my-version-1.8.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.bump-my-version
- bump-my-version
- python313Packages.bump-my-version

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.bump-my-version
- bump-my-version
- python313Packages.bump-my-version

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- bump-my-version
- python313Packages.bump-my-version
- python314Packages.bump-my-version
