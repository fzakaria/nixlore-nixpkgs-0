From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.daphne: 4.2.1 -> 4.2.2
Date: Sun, 07 Jun 2026 23:10:36 +0000
Message-ID: <529098.c4644381699@nixpkgs.nixlore.dev>
In-Reply-To: <529098@nixpkgs.nixlore.dev>
References: <529098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529098#issuecomment-4644381699
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529098`
Commit: [`117f8de2f2bf30f2a277b84326ce3780c507b214`](https://github.com/NixOS/nixpkgs/commit/117f8de2f2bf30f2a277b84326ce3780c507b214) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/117f8de2f2bf30f2a277b84326ce3780c507b214..pull/529098/head))
Merge: [`a8eac00d0c9c8fa8bd1de482de158baa1bbe4b0d`](https://github.com/NixOS/nixpkgs/commit/a8eac00d0c9c8fa8bd1de482de158baa1bbe4b0d)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27106953158

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529098-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qhicdgcnql6b0fikr6cy36x676nddcdx-netbox-4.5.9 \
  /nix/store/k7m7fs6s78i0h2vzrm7m98ib1x7vnwdm-python3.13-netbox-bgp-0.18.1 \
  /nix/store/j3283nq67q9v14jw50dk0cpz1hqqfkd0-python3.13-netbox-bgp-0.18.1-dist \
  /nix/store/6n78rcmqwxf0n4yp4jab78vbwf7vvynb-python3.13-netbox-custom-objects-0.5.1 \
  /nix/store/aifq7hl8n0i7p3lw9d88nr0gx5w1xlff-python3.13-netbox-custom-objects-0.5.1-dist \
  /nix/store/w1w6aq8n3vxwskn57dxq6hk8ppd1shj3-python3.13-netbox-data-flows-1.5.2 \
  /nix/store/ssq6kl7fzm5xw7rcl7si1nvvfh58gv23-python3.13-netbox-data-flows-1.5.2-dist \
  /nix/store/gynxwnfmrzyrdazkymcqzyyhzaizw3jq-python3.13-netbox-floorplan-plugin-0.9.1 \
  /nix/store/646b2hji9qms3nzpiyvpqsqzyzs8yxmg-python3.13-netbox-floorplan-plugin-0.9.1-dist \
  /nix/store/nx33chl21qbj081q89ljrwgxil46zd2y-python3.13-netbox-inventory-2.5.1 \
  /nix/store/wy0k3sa9ar1yb6d9hilq58bix9y02qbk-python3.13-netbox-inventory-2.5.1-dist \
  /nix/store/fvd5mmk0vvrlrvrd78shn3c4f5m7hqf8-python3.13-netbox-lifecycle-1.1.9 \
  /nix/store/1h0n1g1ig719n4nyl2cvfygzw5zhj43b-python3.13-netbox-lifecycle-1.1.9-dist \
  /nix/store/2ik9fxmmwqpqynfl472kv4j3lr0wcdgn-python3.13-netbox-lists-4.0.4 \
  /nix/store/2vdjm82afc2zd9z9y528rxsba3dpn5z5-python3.13-netbox-lists-4.0.4-dist \
  /nix/store/br8hdykldywip4y0c3klj07p5k29lc0y-python3.13-netbox-plugin-prometheus-sd-1.3.0 \
  /nix/store/akjcf9p74syikvs866kzbmm05l63l4kg-python3.13-netbox-plugin-prometheus-sd-1.3.0-dist \
  /nix/store/86qlik9wrrijax26qra6bbpm6zlf3r52-python3.13-netbox-reorder-rack-1.1.4 \
  /nix/store/vc2qph0hmxy1iwi10q56w18hpch4m999-python3.13-netbox-reorder-rack-1.1.4-dist \
  /nix/store/0z1z338n5jlbbizjmrv767psi954b58z-python3.13-netbox-routing-0.4.3 \
  /nix/store/c3rk0v1hhp0nhkj4c6mr6dhvkckmb0fk-python3.13-netbox-routing-0.4.3-dist \
  /nix/store/1q04ckbv8w31cck3w1bi9r2anxrs328j-python3.13-netbox-secrets-3.0.2 \
  /nix/store/9jsw02l68xd7bci7599wkl10n17px75l-python3.13-netbox-secrets-3.0.2-dist \
  /nix/store/cs9f9054lld3hz05fb5kyrrjsbz2phv2-python3.13-netbox-security-1.4.5 \
  /nix/store/r82x2rskpyyi02rl2d56c7sbvaphdf1q-python3.13-netbox-security-1.4.5-dist \
  /nix/store/qdqshhgbm41brzc56xi9lp10gbv2l475-paperless-ngx-2.20.15 \
  /nix/store/259jcck8a3h46zmk0df7x6x8vxsvwy4c-paperless-ngx-2.20.15-dist \
  /nix/store/0bjjhn80bnn9afznvpnfk02qaw7rjriy-python3.13-channels-redis-4.3.0 \
  /nix/store/3l896kx3sqqnmszr9a5jxa0zlf71cd9z-python3.13-channels-redis-4.3.0-dist \
  /nix/store/cqyj96gqx7i6phg5gkv0x0w5jxxr9if6-python3.13-channels-4.3.2 \
  /nix/store/6vm7b9k8dx3q92jr6lkjrgg3dn1db13r-python3.13-channels-4.3.2-dist \
  /nix/store/gf8hnps2834gbzdifalgwxnp34b0cf13-python3.13-daphne-4.2.2 \
  /nix/store/ldzw7vk8ycfx0m5788v3ackvwk23f2lw-python3.13-daphne-4.2.2-dist \
  /nix/store/7jn2vp3nfkfb8dlj64qwcnwpp1pm42xf-python3.13-strawberry-django-0.86.0 \
  /nix/store/rv76bgmavsnv1z0v6mr93wmmdgyr9czh-python3.13-strawberry-django-0.86.0-dist \
  /nix/store/m0dfz6hs98bkwvxxdjmj8hg3d8aax417-python3.13-strawberry-graphql-0.316.0 \
  /nix/store/cp11nn4py9i4cw1n0911d7g2bahiqzch-python3.13-strawberry-graphql-0.316.0-dist \
  /nix/store/gvfm2m0dgp3l3jrf87524j4gswjij47l-python3.14-channels-redis-4.3.0 \
  /nix/store/1mnlryvwb15cqb6bkldiws3p4c08av5f-python3.14-channels-redis-4.3.0-dist \
  /nix/store/8p50i2sr9flz6np6pwlv2k54d4s4cwfn-python3.14-channels-4.3.2 \
  /nix/store/5zvcw1jp7vk4vdnjzw1gndmbi95g8ad6-python3.14-channels-4.3.2-dist \
  /nix/store/6s6bkxdx4p3n18sd21a31z07l1j219jj-python3.14-daphne-4.2.2 \
  /nix/store/djmddzfhm1mqnmic6crihcvsx4k4fzbj-python3.14-daphne-4.2.2-dist \
  /nix/store/kwldkm6vl76adyf9n1jf885ds416i91w-python3.14-netbox-bgp-0.18.1 \
  /nix/store/wia0rcqj2bimd4jxlqg6j8f31f1h13mx-python3.14-netbox-bgp-0.18.1-dist \
  /nix/store/dsd4yf8npv7y3kpig1d24w224nan7rbw-python3.14-netbox-plugin-prometheus-sd-1.3.0 \
  /nix/store/z6y93djfvpin04wc9jxzhgnv7kn83ibm-python3.14-netbox-plugin-prometheus-sd-1.3.0-dist \
  /nix/store/lii11hrvccci5n70i8f0yi3lw65hganh-python3.14-netbox-reorder-rack-1.1.4 \
  /nix/store/2y621nm4mbp3rjx6kq82fvi2ssp8h2pd-python3.14-netbox-reorder-rack-1.1.4-dist \
  /nix/store/rwk2gr5mzykiydrn9kc53ic7lnqkq38i-python3.14-netbox-routing-0.4.3 \
  /nix/store/k166zqak4azfdcxrca01frn6pyk1v2i3-python3.14-netbox-routing-0.4.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529098-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/z7qqgs7fqnw96jx7kv301nhm48p8jvzn-paperless-ngx-2.20.15 \
  /nix/store/jzfv0pzij2c4d9hsmh8km394j1dr8hzq-paperless-ngx-2.20.15-dist \
  /nix/store/wl4abp0659fg49d9llrxxc7gsx4f4j8f-python3.13-channels-4.3.2 \
  /nix/store/l3j579zbmxbc7cm47yby07xk86birmrk-python3.13-channels-redis-4.3.0 \
  /nix/store/565k48zna7y1lg0gdc1hxils1rihbpwc-python3.13-channels-redis-4.3.0-dist \
  /nix/store/cj4jcyd7xcc05da3znrxr96bxksjkr5z-python3.13-channels-4.3.2-dist \
  /nix/store/n5fngiadl0ynwba1w7grl5icj9jjp8j7-python3.13-daphne-4.2.2 \
  /nix/store/7iw1n4rjkhwm1zb8c1bd6g5handqn4j3-python3.13-daphne-4.2.2-dist \
  /nix/store/0jjrzdj38s44ixpjh4xh9npf0mgsw6yi-python3.13-strawberry-django-0.86.0 \
  /nix/store/5q7wa5jd1262lr344dypyqicy07zdnix-python3.13-strawberry-django-0.86.0-dist \
  /nix/store/mkss19psarzs8pg63mhjmi3myj34zcip-python3.13-strawberry-graphql-0.316.0 \
  /nix/store/jnw4k25i2dak4kdag5qgabzw7djj5zr3-python3.13-strawberry-graphql-0.316.0-dist \
  /nix/store/sf5x22c58p19pnanb8a1ny66zhb8l73n-python3.14-channels-4.3.2 \
  /nix/store/24j2gcxginc3fjh3ifh98mn768slr3jq-python3.14-channels-redis-4.3.0 \
  /nix/store/s0zgkk1n4lnnm7kg5ym1q9z29f137y2x-python3.14-channels-redis-4.3.0-dist \
  /nix/store/7p95xvgmlb5ia1yabprkhcqma4xpwqm9-python3.14-channels-4.3.2-dist \
  /nix/store/zyk8qzzdz6q1v7h72m9hgf223n6120px-python3.14-daphne-4.2.2 \
  /nix/store/ba5bap68hsqkv9fxxb8cxxfh9fjm8pi9-python3.14-daphne-4.2.2-dist
```
---
### `x86_64-darwin` (sandbox = false)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :white_check_mark: 26 packages built:

- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- paperless-ngx
- python313Packages.channels
- python313Packages.channels-redis
- python313Packages.daphne
- python313Packages.strawberry-django
- python313Packages.strawberry-graphql
- python314Packages.channels
- python314Packages.channels-redis
- python314Packages.daphne
- python314Packages.netbox-bgp
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing

---
### `aarch64-darwin` (sandbox = false)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 20 packages failed to build:

- froide-govplan
- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing

  :white_check_mark: 9 packages built:

- paperless-ngx
- python313Packages.channels
- python313Packages.channels-redis
- python313Packages.daphne
- python313Packages.strawberry-django
- python313Packages.strawberry-graphql
- python314Packages.channels
- python314Packages.channels-redis
- python314Packages.daphne
