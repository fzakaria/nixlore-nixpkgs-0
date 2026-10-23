From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astal.source: 0-unstable-2026-07-19 -> 0-unstable-2026-09-23
Date: Fri, 23 Oct 2026 15:42:48 +0000
Message-ID: <547415.c6368742394@nixpkgs.nixlore.dev>
In-Reply-To: <547415@nixpkgs.nixlore.dev>
References: <547415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547415#issuecomment-6368742394
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 547415`
Commit: [`2b9733d40162240eff1cb5abc1b0dd53178e00b6`](https://github.com/NixOS/nixpkgs/commit/2b9733d40162240eff1cb5abc1b0dd53178e00b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b9733d40162240eff1cb5abc1b0dd53178e00b6..pull/547415/head))
Merge: [`7d455fcce188e3218b0879ab77461e36920b9868`](https://github.com/NixOS/nixpkgs/commit/7d455fcce188e3218b0879ab77461e36920b9868)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39972861552/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ml5dxg2c2mnr121l990bndcphl3rq5hv-astal-battery-0-unstable-2026-09-23 \
  /nix/store/mr0k3nyfh9y9pjwssr58p2g5xcra9vmj-astal-gjs-0-unstable-2026-09-23 \
  /nix/store/m622k9n39pfg2psvab2ljsgcb8p0afh3-astal-powerprofiles-0-unstable-2026-09-23 \
  /nix/store/is089pwm1gzyl55f07qbmyyd3id5bxjd-astal-bluetooth-0-unstable-2026-09-23 \
  /nix/store/j9qq5fcscs12p4024340p6ffsr9d35xl-astal-cava-0-unstable-2026-09-23 \
  /nix/store/v9h4ys26c084l0l2d3v9w2ak7d7dzb58-astal-network-0-unstable-2026-09-23 \
  /nix/store/36w6di33kcp7bdv00aqx0v6ad95008kn-astal-greet-0-unstable-2026-09-23 \
  /nix/store/ga4ayzyc9z52dn5rzq4ma19hrgi3ihc1-astal-auth-0-unstable-2026-09-23 \
  /nix/store/69csw34p6gkgkp4rfy6i9ik79qy06v8d-astal-quarrel-0-unstable-2026-09-23 \
  /nix/store/mv3j8ia1jhyrriqrnblb553zcn98zpas-astal-io-0-unstable-2026-09-23 \
  /nix/store/hb3aqrpjg2ijn0yl9q7gbw4af4b15lzr-ags-2.3.0 \
  /nix/store/lpy2ccha3vs97vpzqa179rv0lyfdyqqm-astal-notifd-0-unstable-2026-09-23 \
  /nix/store/0wjl0v4yvyc7wspzqli7dl90cnr146b9-astal-mpris-0-unstable-2026-09-23 \
  /nix/store/jc7lzj3vya698yxxyinvdf08rcir8nk5-astal-astal4-0-unstable-2026-09-23 \
  /nix/store/cni4ca506aaxkjfz909yp6p6sdmyxv0a-astal-hyprland-0-unstable-2026-09-23 \
  /nix/store/skks5rwxmbrccpdnbzgjayc06y924m88-astal-wireplumber-0-unstable-2026-09-23 \
  /nix/store/d4vn2yzy05987hdgam4a44b3gvdjynjn-astal-source-0-unstable-2026-09-23 \
  /nix/store/gvr6f833mz7h99i0aw6yc40b9bvxg1vr-astal-tray-0-unstable-2026-09-23 \
  /nix/store/fymp83gkmmpk0jd2nragx4yjrv599cwq-astal-apps-0-unstable-2026-09-23 \
  /nix/store/ycnlhk7yvaw6i0sgw27ljsr0q0sdm0s6-astal-brightness-0-unstable-2026-09-23 \
  /nix/store/v0qycs5fz1arbnn4acjz72k8rhghsmng-astal-astal3-0-unstable-2026-09-23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/08kmiw0j5nv1yksa2n4ycaq53iqpn504-astal-brightness-0-unstable-2026-09-23 \
  /nix/store/i0n75gbd6k3paf9hqgvsxhvfmyb2pyav-astal-io-0-unstable-2026-09-23 \
  /nix/store/r765j9d7xhak29dw6rirv7nxv7wz6ckn-astal-apps-0-unstable-2026-09-23 \
  /nix/store/v2gqgmkpgjg8qjz04c8l6mqnpz2y242a-astal-gjs-0-unstable-2026-09-23 \
  /nix/store/qp2higi5ai5c3xmcg2bfd3jp0d8h3m60-astal-powerprofiles-0-unstable-2026-09-23 \
  /nix/store/ikjirskzj2vckb651k1bn4rs7cxrmnfq-astal-mpris-0-unstable-2026-09-23 \
  /nix/store/qh2bhq354mggl08fpvpqd47mapavfm68-astal-notifd-0-unstable-2026-09-23 \
  /nix/store/r9jlzyq58hh615891inmcdr0mp42an7a-astal-hyprland-0-unstable-2026-09-23 \
  /nix/store/38li45mgfkpar67qwifda5kwm1wnvf11-astal-cava-0-unstable-2026-09-23 \
  /nix/store/v22zgrd627w7r2hzjvp3xlnsmwxr8ivp-astal-wireplumber-0-unstable-2026-09-23 \
  /nix/store/if9ykb47j14lby74vyk5pbnqd7ffx9z2-astal-tray-0-unstable-2026-09-23 \
  /nix/store/s15ramdcng14q30qbmw3j52x793in13q-astal-auth-0-unstable-2026-09-23 \
  /nix/store/wmh9y7gm35slfff560jbsx5mh5nyvbam-ags-2.3.0 \
  /nix/store/20x9ij5lblsp2mdq34cw3jn39rgdf7jl-astal-greet-0-unstable-2026-09-23 \
  /nix/store/bz53b4xqfd0c6izx5j3a7mqygc6q6ysx-astal-astal4-0-unstable-2026-09-23 \
  /nix/store/9n6h0q1cpvxykw4cv2zw1x4h8w3h8ijk-astal-astal3-0-unstable-2026-09-23 \
  /nix/store/d4vn2yzy05987hdgam4a44b3gvdjynjn-astal-source-0-unstable-2026-09-23 \
  /nix/store/i1phf4k14wkjxskxs4x0wprxm3xfsbf5-astal-network-0-unstable-2026-09-23 \
  /nix/store/kw6lk4911kkqqmhfn341gf5xmhgn7jjw-astal-quarrel-0-unstable-2026-09-23 \
  /nix/store/bxgydc7srbg0ksl4k47dgmr1fyvh3xis-astal-bluetooth-0-unstable-2026-09-23 \
  /nix/store/1iah4nb41lbwikzpm6bbcz7czaa87xfd-astal-battery-0-unstable-2026-09-23
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- astal.river
- astal.wl

  :white_check_mark: 21 packages built:

- astal.apps
- astal.astal3
- astal.auth
- astal.battery
- astal.bluetooth
- astal.brightness
- astal.astal4
- astal.gjs
- astal.greet
- astal.hyprland
- astal.io
- astal.cava
- astal.network
- astal.notifd
- astal.powerprofiles
- astal.quarrel
- astal.source
- astal.tray
- astal.wireplumber
- astal.mpris
- ags

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- astal.river
- astal.wl

  :white_check_mark: 21 packages built:

- astal.astal3
- astal.apps
- astal.auth
- astal.battery
- astal.bluetooth
- astal.brightness
- astal.cava
- astal.gjs
- astal.greet
- astal.hyprland
- astal.io
- astal.astal4
- astal.network
- astal.notifd
- astal.powerprofiles
- astal.quarrel
- astal.source
- astal.tray
- astal.wireplumber
- astal.mpris
- ags

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
