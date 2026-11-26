From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-mock: 5.2.0.20260518 -> 5.2.0.20261122
Date: Thu, 26 Nov 2026 02:45:14 +0000
Message-ID: <593080.c7181087916@nixpkgs.nixlore.dev>
In-Reply-To: <593080@nixpkgs.nixlore.dev>
References: <593080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593080#issuecomment-7181087916
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593080`
Commit: [`b4b5093ce0f6ccd4a1d660f7605d6ac7daac87d4`](https://github.com/NixOS/nixpkgs/commit/b4b5093ce0f6ccd4a1d660f7605d6ac7daac87d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4b5093ce0f6ccd4a1d660f7605d6ac7daac87d4..pull/593080/head))
Merge: [`04cf0bc6907540b9efb3147958031a8907b0914a`](https://github.com/NixOS/nixpkgs/commit/04cf0bc6907540b9efb3147958031a8907b0914a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45743195779/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ividrg5j7d2gk9bjar2n63x2sl400iia-python3.14-tabcmd-2.0.20 \
  /nix/store/9d8f0hjf0z5agnxg4l7ciq1ixr4hv01c-python3.14-types-mock-5.2.0.20261122 \
  /nix/store/n6x7dlzif4h9jxbz0iv3abwzi1kmwcxy-python3.13-tabcmd-2.0.20 \
  /nix/store/i566hfnyqgh1f8gv0ah632k4ms7idyzf-python3.14-types-mock-5.2.0.20261122-dist \
  /nix/store/z990310cfafxig32i1hb67ygdrz15nsk-python3.13-types-mock-5.2.0.20261122 \
  /nix/store/67pkr1wxdc6vbxbwfdsjc5zblcbfksg6-python3.13-types-mock-5.2.0.20261122-dist \
  /nix/store/qqd4wj21sd6dzbf7qlr9qizaara6wkf0-python3.14-tabcmd-2.0.20-dist \
  /nix/store/ldkis00wncxqyqb3pm9g23213gf8y1q9-python3.13-tabcmd-2.0.20-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/944fjs4anzzx6fpln67wxdixbrhq01q2-python3.13-types-mock-5.2.0.20261122 \
  /nix/store/cl1ab9spynqs47yb9wf0wfgq4hsfqxx9-python3.14-tabcmd-2.0.20 \
  /nix/store/ab83d1zz703n6d98h5w1inlpsagyvcxk-python3.14-types-mock-5.2.0.20261122 \
  /nix/store/ypkqlkhdxi42zn18f1qvcxxcfhli9yl2-python3.13-tabcmd-2.0.20 \
  /nix/store/zhbyng1wqp1wvw44s2lypjvlci19wcxk-python3.13-tabcmd-2.0.20-dist \
  /nix/store/myvhm0c5y5d3sqnmh0qfhyj94k78fp6k-python3.14-tabcmd-2.0.20-dist \
  /nix/store/ckyyqfzrav7gqbbm5771zym60p7w93z8-python3.13-types-mock-5.2.0.20261122-dist \
  /nix/store/jfsk1wyllsg0v3vb8vgvzkradqxr3wzr-python3.14-types-mock-5.2.0.20261122-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pkngnvqs2d0ddrm882as7dha9rv6qr19-python3.13-tabcmd-2.0.20 \
  /nix/store/7nb1ahs8a7w3qh333f0qclmqf2k6qim4-python3.14-tabcmd-2.0.20 \
  /nix/store/6xzx1syk9lpxji99395j44ck6hrlfmpv-python3.14-types-mock-5.2.0.20261122 \
  /nix/store/xndpxcxhywzzmf9lrr5s951016j43s24-python3.14-types-mock-5.2.0.20261122-dist \
  /nix/store/jypkfmvrqh1scpisx3lb8w4mj9k32qq7-python3.13-types-mock-5.2.0.20261122-dist \
  /nix/store/bbwcqdj3azjp84xqp8yknjih7qvwa22w-python3.13-types-mock-5.2.0.20261122 \
  /nix/store/imq6k4af5246jvb3l9b1bs0dvr1gdxcl-python3.14-tabcmd-2.0.20-dist \
  /nix/store/ds9cff27819pp6lff4lbwfk2s2vldz1x-python3.13-tabcmd-2.0.20-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.types-mock
- python314Packages.types-mock
- python314Packages.tabcmd
- python313Packages.tabcmd

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.types-mock
- python314Packages.types-mock
- python314Packages.tabcmd
- python313Packages.tabcmd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.tabcmd
- python313Packages.types-mock
- python314Packages.tabcmd
- python314Packages.types-mock
