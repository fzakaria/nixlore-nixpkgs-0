From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reactivex: 6.0.0 -> 6.1.0
Date: Tue, 03 Nov 2026 09:52:35 +0000
Message-ID: <581445.c6600468965@nixpkgs.nixlore.dev>
In-Reply-To: <581445@nixpkgs.nixlore.dev>
References: <581445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581445#issuecomment-6600468965
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581445`
Commit: [`3781ede80652caca1f51bec3e39683fd927de7d9`](https://github.com/NixOS/nixpkgs/commit/3781ede80652caca1f51bec3e39683fd927de7d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3781ede80652caca1f51bec3e39683fd927de7d9..pull/581445/head))
Merge: [`c7466b3bfb71e83de4730193077bc6d1d75328a6`](https://github.com/NixOS/nixpkgs/commit/c7466b3bfb71e83de4730193077bc6d1d75328a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41612641934/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l9561qb4mfbkilnh93rwd94swg6g3vnv-python3.14-mqtt2influxdb-2.0.6 \
  /nix/store/k9maklqr0449367mh0hr0j90hrg1gbb4-homeassistant-test-influxdb-2026.10.4 \
  /nix/store/3xiw7sv5pvqw6gfdw5847kw6wwh16jw2-python3.14-mqtt2influxdb-2.0.6-dist \
  /nix/store/2ggyk5a6p0hd1v3k7cfvcvwijrw3a6hm-python3.14-influxdb3-python-0.21.0-dist \
  /nix/store/d4f0qp1nd921ngynb1sg7rm3v1v3nk19-python3.14-influxdb-client-1.50.0-dist \
  /nix/store/w9s6vrggx9rk1svf6065qdy1vxmnk4h8-python3.14-reactivex-6.1.0-dist \
  /nix/store/z9b1csqzhhmiinwfzdjrmcy2l9d501y9-gwe-0.15.9 \
  /nix/store/5p2c6mh3irvjzn37pxgidniznw5bhi6h-python3.13-reactivex-6.1.0 \
  /nix/store/81bh1aja0r3bxgd63ai9ws1qn4lsbxk8-python3.13-reactivex-6.1.0-dist \
  /nix/store/blxqaxsa8g2n5mdzbi8hsd6jdwcn0zmq-python3.14-influxdb3-python-0.21.0 \
  /nix/store/z5y8vplmn08xcbhkkw49127ggc1iax2b-python3.14-influxdb-client-1.50.0 \
  /nix/store/yh9zi5f5a03pj2dhlrn7rpy706xwk3jq-python3.13-mqtt2influxdb-2.0.6 \
  /nix/store/m9zhibqw2254zl5nlkwid79m8ndryjwr-python3.13-powerapi-2.10.0 \
  /nix/store/jn0c0rq79dnd6rg7jmgw2ry3j618jmaa-python3.14-reactivex-6.1.0 \
  /nix/store/x5dd9kgl9kgdaxwcmrra9ik7rmsx80c3-python3.13-influxdb3-python-0.21.0-dist \
  /nix/store/pg3d92fxy8pnz167cg15b3rkcbwzwdr8-python3.13-influxdb-client-1.50.0-dist \
  /nix/store/0qhm47kccwvx1725jqb9l5lansa03lzq-influxdb2-provision-1.0.0 \
  /nix/store/623bissb5mwdkj3kwl3di22v271ljjag-python3.14-garmin-grafana-0.5.0 \
  /nix/store/vnm48xg57j1zkl58nngcw15fw22rm1vz-python3.13-influxdb3-python-0.21.0 \
  /nix/store/z3823fv2q47qavjc7b6pvd90bnyb9dh3-python3.13-powerapi-2.10.0-dist \
  /nix/store/8qdvv6swh83z3vh044gh62ya2q4vbnmz-python3.13-influxdb-client-1.50.0 \
  /nix/store/qil6mnd5gfzy04c1mxvqyp84hlz1w85d-python3.13-mqtt2influxdb-2.0.6-dist \
  /nix/store/bzy1h91zl3n7yv67hxb0l6hj01adfvyd-python3.14-garmin-grafana-0.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w0w2b4fzc5bpnw9xkfh1pq04q50mzhvn-python3.14-garmin-grafana-0.5.0-dist \
  /nix/store/yylq4yd0fqn28h8a86f90klvapj8sha3-python3.13-reactivex-6.1.0-dist \
  /nix/store/wsxvk0iznqsfkz0py6m8p1jp55is6djf-homeassistant-test-influxdb-2026.10.4 \
  /nix/store/46sxjxx3b75ajiswmj4g835xxpcmp4lr-python3.14-influxdb-client-1.50.0 \
  /nix/store/giywfxcr0ll9vq2fjyq84ls3kilcafb0-python3.13-mqtt2influxdb-2.0.6-dist \
  /nix/store/wpbq7nzd6yh2kkyr8qc4qr061wmn0j62-python3.13-influxdb-client-1.50.0 \
  /nix/store/hih61l89yqn80fkn8kvhghczv34j4h27-gwe-0.15.9 \
  /nix/store/a4g10l73dcw67441f0k1cv45g7visnnq-python3.14-mqtt2influxdb-2.0.6 \
  /nix/store/fnqnq3nkvc5k4g0gpsm2zl0vvqjvvz3v-python3.14-mqtt2influxdb-2.0.6-dist \
  /nix/store/i3v2d5x6f4z1bamnya8xq587k9m1zdnc-python3.14-influxdb3-python-0.21.0 \
  /nix/store/qn0cskipki1w5j77vbmyb33fn77kilxd-python3.13-powerapi-2.10.0-dist \
  /nix/store/9f2xr0lyphq7w0xm67ww15diy5yfhhxh-python3.13-powerapi-2.10.0 \
  /nix/store/vnsk5cdljw8s7l65r3rdgvk02mi1swgs-python3.13-mqtt2influxdb-2.0.6 \
  /nix/store/nys2n0hf6cw297s62z5j25bqadn5zgvx-python3.14-influxdb-client-1.50.0-dist \
  /nix/store/y4vay46gpnvgl5lihjyla8f9ard5cxnq-python3.13-reactivex-6.1.0 \
  /nix/store/pq7va0jjzrvbnx57fmrkklz36ynypwfj-python3.14-influxdb3-python-0.21.0-dist \
  /nix/store/w7brw5nxq11p5yihlm7zhhmz1rcibs8h-python3.13-influxdb-client-1.50.0-dist \
  /nix/store/p5l166c0c9697kj6qpkxcqwk8g8prbc4-python3.14-reactivex-6.1.0 \
  /nix/store/pwk30lvx9qiklavi4z2w9a1gm17nba9l-influxdb2-provision-1.0.0 \
  /nix/store/k5xxxgj4bcwajk9v4rmn4lpahn9zz9ps-python3.13-influxdb3-python-0.21.0-dist \
  /nix/store/22vvcbxa36y846yff2872n6jxhgdfra1-python3.14-garmin-grafana-0.5.0 \
  /nix/store/62jch2p9ljkxfw6yj2gxcf23jjyb46i1-python3.14-reactivex-6.1.0-dist \
  /nix/store/g2klp859wykk6nvf9fm2r3fmpk73c8gc-python3.13-influxdb3-python-0.21.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/45g54pyw6f6xxpasvblj9yi6v6n193az-python3.14-influxdb3-python-0.21.0 \
  /nix/store/ihyw6x1l617fji1v9p6w3wbh4mg00pa3-python3.14-reactivex-6.1.0 \
  /nix/store/v639fsmjw2hqpjwj8260d0rp2lh9ks5x-python3.13-powerapi-2.10.0 \
  /nix/store/kir5jdgskq6ip1p7alv4aapzi8pqxf46-python3.14-influxdb-client-1.50.0 \
  /nix/store/q3bldn97l4z01gvx5zrlncii6hrxsc8p-python3.13-powerapi-2.10.0-dist \
  /nix/store/g2yd1xag7ijli7sm7x3rmhd62pbwqpjw-python3.13-influxdb-client-1.50.0-dist \
  /nix/store/kj9g2511ka4sp3q0ha1v5i7hyvv5h5ar-python3.13-influxdb3-python-0.21.0 \
  /nix/store/hnyszakycr2ya8xchavg94k566fszp7p-python3.13-reactivex-6.1.0 \
  /nix/store/h1gw5cqv75a6ycc7fbzrkvs8vb1a9fsh-python3.13-influxdb-client-1.50.0 \
  /nix/store/lc5h7chp6gz6ijc73sbwl5pyshxcfgqf-python3.14-influxdb-client-1.50.0-dist \
  /nix/store/0q4gp52x0crk8zprmqihan8ccsbf4bfp-influxdb2-provision-1.0.0 \
  /nix/store/mnqi7x7qwwch544z5hrfpxzr3l1cr3pk-python3.13-reactivex-6.1.0-dist \
  /nix/store/idd0p5vcm6lp6v0ssfc9is84lcw65rdp-python3.14-influxdb3-python-0.21.0-dist \
  /nix/store/29jih36lji1r5yjvyj231zrgcag7ib55-python3.14-reactivex-6.1.0-dist \
  /nix/store/m15hlzj32gr0n9vng0f69q58i9x9k0ll-python3.13-influxdb3-python-0.21.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- influxdb2-provision
- python313Packages.influxdb-client
- garmin-grafana
- python313Packages.influxdb3-python
- python313Packages.powerapi
- python313Packages.reactivex
- python314Packages.influxdb-client
- python313Packages.mqtt2influxdb
- python314Packages.influxdb3-python
- python314Packages.reactivex
- python314Packages.mqtt2influxdb
- gwe
- tests.home-assistant-components.influxdb

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- influxdb2-provision
- python313Packages.influxdb-client
- gwe
- python313Packages.influxdb3-python
- garmin-grafana
- python313Packages.reactivex
- python314Packages.influxdb-client
- python314Packages.influxdb3-python
- python313Packages.powerapi
- python314Packages.reactivex
- python314Packages.mqtt2influxdb
- python313Packages.mqtt2influxdb
- tests.home-assistant-components.influxdb

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- influxdb2-provision
- python313Packages.influxdb-client
- python313Packages.influxdb3-python
- python313Packages.powerapi
- python313Packages.reactivex
- python314Packages.influxdb-client
- python314Packages.influxdb3-python
- python314Packages.reactivex
