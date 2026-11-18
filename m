From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 2.1.2 -> 2.1.4
Date: Wed, 18 Nov 2026 21:50:51 +0000
Message-ID: <589719.c6992663963@nixpkgs.nixlore.dev>
In-Reply-To: <589719@nixpkgs.nixlore.dev>
References: <589719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589719#issuecomment-6992663963
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589719`
Commit: [`9305491faed50e77a8063b38d9ddcc4f61ef1f1b`](https://github.com/NixOS/nixpkgs/commit/9305491faed50e77a8063b38d9ddcc4f61ef1f1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9305491faed50e77a8063b38d9ddcc4f61ef1f1b..pull/589719/head))
Merge: [`ebd543fd07d3832f98e04d142e1d10a762ddfe14`](https://github.com/NixOS/nixpkgs/commit/ebd543fd07d3832f98e04d142e1d10a762ddfe14)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44396711402/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7mcm952lsdrkagkzzac19dy8f2rpc6b5-chicken-mosquitto-0.1.5 \
  /nix/store/z0xdml9b4bc9r2kvz629m17k2jbycki8-domoticz-2026.4 \
  /nix/store/3qk7j5d5nhbss32vrns4cyv01g0wkgyf-owntracks-recorder-1.0.1 \
  /nix/store/3j45zy187jcmv6211v7l3rvvxgd6nipz-ebusd-26.1 \
  /nix/store/hj0gnq7i7bwixsiqlx1zl4agiz8n1acv-chicken-mosquitto-0.1.5-dev \
  /nix/store/gnznd6mwxvxqzsdal2vwv12iy9nig19n-shairport-sync-5.6.3 \
  /nix/store/rjpgg72ik0s7q22dh97pyhpb6bq8j6ib-collectd-5.12.0 \
  /nix/store/5961q4y494cl84hfcj7pf666xl04xjz4-mosquitto-2.1.4-dev \
  /nix/store/l15wci61z8wmawyyfvs9gc98qp82zv6j-mosquitto-2.1.4 \
  /nix/store/sj7mw4jbac9kd2g7r894grachix0dhyc-kismet-2026-10-R1 \
  /nix/store/4pcqa96qh9qxsd1s82n8b5jj0w2mr8v8-mosquitto-2.1.4-lib \
  /nix/store/9ykln5rk44hdlp74192d1mr1sbk2lb60-shairport-sync-5.6.3 \
  /nix/store/01nb5cicgzhqarvcpnpy4h2nmx67g7cq-guile-mqtt-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k7wfzbaqn5dkvllmpz8ki4plsc15rn21-ebusd-26.1 \
  /nix/store/bh3yii24kb3hihgn46gmarkijmxdq8js-shairport-sync-5.6.3 \
  /nix/store/hdv5l48rn7pgayi5mjgwyq29s7z3l50g-domoticz-2026.4 \
  /nix/store/r2pv7zkk39w9m385qiwfasi4rd6qzxcm-mosquitto-2.1.4-dev \
  /nix/store/bzw0zrzhgla10y0q6anzxwqpkr48347j-owntracks-recorder-1.0.1 \
  /nix/store/zmbp52vhxqj56lhq97fbqfhxlcib0frn-kismet-2026-10-R1 \
  /nix/store/9xw1qm9kwv0llvg4ij7ypivahr182iby-chicken-mosquitto-0.1.5-dev \
  /nix/store/5848p0vbaaz18qjfv4dsxr71zyd7jvxw-guile-mqtt-1.0.0 \
  /nix/store/j72iak6d5ksxl36n0mz90krzzfipj521-shairport-sync-5.6.3 \
  /nix/store/l68mim7b7ad5h9np0x7gda6gpmbnyw6s-chicken-mosquitto-0.1.5 \
  /nix/store/m6h1jfvq1rmz9i4g8vxa9gbg71y4c0br-mosquitto-2.1.4 \
  /nix/store/412ibndfg4f7zybdr4cncbnbg1nz10p5-mosquitto-2.1.4-lib \
  /nix/store/z37v88bzi6mxb8bvdf57cjildbi6qpn7-collectd-5.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jf1cygrdzdaf9jvs7h66cbm1cd1ls7kk-guile-mqtt-1.0.0 \
  /nix/store/y9npyf2pwa8w9m1j9rb68l397cpjs256-mosquitto-2.1.4 \
  /nix/store/xz7hnbznzcpl263wwq5yh4gg10g3a3lv-mosquitto-2.1.4-lib \
  /nix/store/6yjwcb263ajdxkcnwyam0zhj6yfbgwwz-chicken-mosquitto-0.1.5 \
  /nix/store/f55lk8zhy2lnl1zvg3glh31zwhkw4rwi-mosquitto-2.1.4-dev \
  /nix/store/6fydm1m6a0s1fh5g0cnyk983yjhfibd1-chicken-mosquitto-0.1.5-dev
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- chickenPackages_5.chickenEggs.mosquitto
- ebusd
- guile-mqtt
- domoticz
- mosquitto
- owntracks-recorder
- kismet
- shairport-sync-airplay2
- shairport-sync
- collectd

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- chickenPackages_5.chickenEggs.mosquitto
- ebusd
- guile-mqtt
- domoticz
- mosquitto
- owntracks-recorder
- kismet
- collectd
- shairport-sync-airplay2
- shairport-sync

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- chickenPackages_5.chickenEggs.mosquitto
- guile-mqtt
- mosquitto
