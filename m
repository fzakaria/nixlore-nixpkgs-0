From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyocd: 0.42.0 -> 0.46.1
Date: Sat, 31 Oct 2026 14:23:23 +0000
Message-ID: <472095.c6544635981@nixpkgs.nixlore.dev>
In-Reply-To: <472095@nixpkgs.nixlore.dev>
References: <472095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472095#issuecomment-6544635981
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 472095`
Commit: [`31adfd6127a6337f8fe070cac0601982a2340606`](https://github.com/NixOS/nixpkgs/commit/31adfd6127a6337f8fe070cac0601982a2340606) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31adfd6127a6337f8fe070cac0601982a2340606..pull/472095/head))
Merge: [`9650f177ff93d19b3101cfce67e5c60c63e346f6`](https://github.com/NixOS/nixpkgs/commit/9650f177ff93d19b3101cfce67e5c60c63e346f6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41209613208/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i2qkws3zhawkhjqdqk8z0ll6059aqjl1-python3.14-pyocd-pemicro-1.1.5 \
  /nix/store/jd01ff3pdm8i999z8bmkmh3lnczm4dag-python3.13-pyocd-pemicro-1.1.5-dist \
  /nix/store/ywf1bz409sh0ashc2yw3ck738wa0v2gm-python3.13-pyocd-pemicro-1.1.5 \
  /nix/store/ws9vwkyn8hv3gm5i91kk230534khgyxj-python3.13-pyocd-0.46.0-dist \
  /nix/store/qavlh7vygyf16jvq9pyj3q9wqphq62sr-python3.14-pyocd-0.46.0-dist \
  /nix/store/j4nd6qyxx4m632dppqf3yrpzixcwlnch-python3.14-pyocd-0.46.0 \
  /nix/store/iw6yzh112kzj17q1m8dsvmpcm12imwby-python3.14-pyocd-pemicro-1.1.5-dist \
  /nix/store/cm0lnni8661z9hg6v1mmqbqaf1r5i9j1-python3.13-pyocd-0.46.0 \
  /nix/store/vdwvpqza0gbxg7kns0gqy1hlwqsnm60d-python3.14-pyocd-0.46.0 \
  /nix/store/6g8zs76h0n6jqwj4j59i16ipj33xgnbh-python3.14-pyocd-0.46.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pl8abkhkmjdza2k3iyy0ab78ys25xj37-python3.14-pyocd-pemicro-1.1.5-dist \
  /nix/store/py41kxj0d0rr7d8vammq9y9pxa1iq3bl-python3.13-pyocd-pemicro-1.1.5-dist \
  /nix/store/8i7whq2y33haikdgpv3d4yv9jnbldbhb-python3.14-pyocd-0.46.0-dist \
  /nix/store/l04r8jbvv6js9mwsjn202vbmmwjs078i-python3.14-pyocd-0.46.0 \
  /nix/store/0h40csx3zbywc9lak1k56xx1sn4wrsaf-python3.13-pyocd-pemicro-1.1.5 \
  /nix/store/a8lj9zb55kf97zisds2n5wwwx23wxdwp-python3.14-pyocd-0.46.0-dist \
  /nix/store/6rjhf2d2lr1sp4yvd1lvjbyhmsbzmx2g-python3.14-pyocd-0.46.0 \
  /nix/store/vd7ksmxvh98z1kw367d3nh4isis46dxq-python3.13-pyocd-0.46.0-dist \
  /nix/store/1j8cpkn3wglgn7sg7l7gfy7zgs6i8bxg-python3.13-pyocd-0.46.0 \
  /nix/store/136msg4x1qcfds5dc8pxlzr119idb1xs-python3.14-pyocd-pemicro-1.1.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6aab6n177j67yh5fk8ilqiv4sb2fdigh-python3.13-pyocd-0.46.0-dist \
  /nix/store/wyd0d6bhzs5hzrw2lp51gqkv4gz1hmkl-python3.14-pyocd-0.46.0 \
  /nix/store/ykhqk0s70ck3v30jnaw0zhd1zl9ppxyg-python3.14-pyocd-0.46.0 \
  /nix/store/vn0awnif34kylb1l9kay5m8j04nqpi2s-python3.14-pyocd-pemicro-1.1.5-dist \
  /nix/store/hzx5chjn34p3y0imdp2yqhh69bia29yn-python3.13-pyocd-pemicro-1.1.5-dist \
  /nix/store/cp1lna59qfg6nlvvg3a1hdry7q0y7489-python3.13-pyocd-pemicro-1.1.5 \
  /nix/store/g6lnvxhsaid833dh6c32q38ngccwphv7-python3.14-pyocd-pemicro-1.1.5 \
  /nix/store/m194yhsvb5yl72z8i07w43rshvy8w9zb-python3.14-pyocd-0.46.0-dist \
  /nix/store/j490fk053axwv5wlrv3d92iv5x15kj7r-python3.13-pyocd-0.46.0 \
  /nix/store/7q4wah5wpm1phvbas2dlrqbm91hv4bhq-python3.14-pyocd-0.46.0-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.spsdk-pyocd
- python314Packages.spsdk-pyocd
- python314Packages.spsdk
- python313Packages.spsdk

  :white_check_mark: 5 packages built:

- pyocd
- python313Packages.pyocd
- python313Packages.pyocd-pemicro
- python314Packages.pyocd
- python314Packages.pyocd-pemicro

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.spsdk-pyocd
- python314Packages.spsdk-pyocd
- python313Packages.spsdk
- python314Packages.spsdk

  :white_check_mark: 5 packages built:

- python313Packages.pyocd
- python313Packages.pyocd-pemicro
- pyocd
- python314Packages.pyocd-pemicro
- python314Packages.pyocd

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.spsdk
- python313Packages.spsdk-pyocd
- python314Packages.spsdk
- python314Packages.spsdk-pyocd

  :white_check_mark: 5 packages built:

- pyocd
- python313Packages.pyocd
- python313Packages.pyocd-pemicro
- python314Packages.pyocd
- python314Packages.pyocd-pemicro
