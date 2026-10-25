From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apprise: 1.13.0 -> 2.1.0
Date: Sun, 25 Oct 2026 12:01:47 +0000
Message-ID: <538562.c6397374728@nixpkgs.nixlore.dev>
In-Reply-To: <538562@nixpkgs.nixlore.dev>
References: <538562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538562#issuecomment-6397374728
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 538562`
Commit: [`3061c36cf3df871ce0e429be7d307928c9146527`](https://github.com/NixOS/nixpkgs/commit/3061c36cf3df871ce0e429be7d307928c9146527) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3061c36cf3df871ce0e429be7d307928c9146527..pull/538562/head))
Merge: [`eb3584c31291c8f90839dbd4b97b12d1b56437cc`](https://github.com/NixOS/nixpkgs/commit/eb3584c31291c8f90839dbd4b97b12d1b56437cc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40187700687/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lcf7q0b5289wa54cbmrhaqg6k7sixxdf-tdarr-2.87.01 \
  /nix/store/kfy6szla0bfary8x8mchp27y29ivmzhd-shelfmark-1.4.0 \
  /nix/store/391rdpw4rybjz2n20x1v7hsvyz8b44k9-pinchflat-2025.9.26 \
  /nix/store/cgscwa7n2inxbshfcca484rf4vbdkmy0-tdarr-server-2.87.01 \
  /nix/store/y4fnyhjchz1my2fdahfkl0ff0czi7q95-python3.13-apprise-2.0.1 \
  /nix/store/bx110b7cz49cpmwr7s31ldsf941dqnn4-healthchecks-4.4 \
  /nix/store/9x0xj7mxbkiwgcv010sypgmny2lbk0cf-borgmatic-2.1.7 \
  /nix/store/sas4lb2gzgv7dgppf0bpsrd3r4zly9a7-mealie-3.29.0-dist \
  /nix/store/m20wm7zxq5a46gwab6lzl33a18qs5qkz-borgmatic-2.1.7-dist \
  /nix/store/0qcsbn89hm32wwsch9fwh8lxgp6ll8ch-python3.14-apprise-2.0.1-dist \
  /nix/store/0vnawp445skyayi1pr8s5lna1599l7ic-python3.14-apprise-2.0.1 \
  /nix/store/x36r4vadxi74m1c82hnjq349fm1qy2kn-prometheus-borgmatic-exporter-0.6.1-dist \
  /nix/store/42w157hh2imf4xgwws1651jcnrdf7cx1-python3.14-apprise-2.0.1 \
  /nix/store/7vhsnj7cqx4kvy8li2fi969gbl41qbsd-changedetection-io-0.53.6 \
  /nix/store/kfrcxrs25rgnvbyiy8326ncxm3hx0ph8-nemorosa-0.5.0 \
  /nix/store/5gyw5mrcnrfq5d3hzjixr03idp3z173y-python3.14-apprise-2.0.1-dist \
  /nix/store/mqx3by1w4hnfv5r8k1y5xv6g6znkfa7d-mealie-3.29.0 \
  /nix/store/zrd63yq3arhfspcv3f116yw1sxiaf2ga-tdarr-node-2.87.01 \
  /nix/store/l7is2ankcpaix9mpjsahs3mn6pjcw09f-moonraker-0.10.0 \
  /nix/store/7lbm8j0nday9sjjjx0z9q5mkwzg0rz24-python3.13-apprise-2.0.1-dist \
  /nix/store/8a95k49dg7lpalxb4jphcgv6jf2j7ck8-changedetection-io-0.53.6-dist \
  /nix/store/ry693s890v717fwrygi89rkjmvwygx8f-homeassistant-test-apprise-2026.10.3 \
  /nix/store/9sx6m1sdzlh3s6yyb8i1zbhnswhvdphb-sabnzbd-5.1.3 \
  /nix/store/ysr2r4pykhdz57v04xm062mly53xcw9j-prometheus-borgmatic-exporter-0.6.1 \
  /nix/store/8pirwb3ipy0xl2x4nixmcwsd9b41pdhi-nemorosa-0.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rwq0j7zsm79zrhs5123y02hvwxir7l34-mealie-3.29.0 \
  /nix/store/wgap5za060j8rbh3d4bygl0vcm0sb5sf-moonraker-0.10.0 \
  /nix/store/87jw7ri3y0xd0zlj2k0v5cay6lckxnl5-pinchflat-2025.9.26 \
  /nix/store/a2hfr89gjirn8j1783nlk00gq2n4g4p9-tdarr-node-2.87.01 \
  /nix/store/rz2khangvcr0w2ci954ybf240h3d1yy3-python3.13-apprise-2.0.1-dist \
  /nix/store/bsrx0lmcd4cv4lfpippw83z2f9b6w82p-python3.14-apprise-2.0.1 \
  /nix/store/45j270d1kx079bakbj8m1csmmg816452-python3.14-apprise-2.0.1 \
  /nix/store/vvy47w92sn176j68blnxf7jxp1lfsxvh-tdarr-2.87.01 \
  /nix/store/zxhifhpprinprqcvs38r1gjgg3sa30ng-borgmatic-2.1.7 \
  /nix/store/sc3n6ssk7grd5w5vd85lfnc84g1yrr4j-borgmatic-2.1.7-dist \
  /nix/store/42k4q9y4jzkmbi1kmkhc1gk8dfczn4dn-shelfmark-1.4.0 \
  /nix/store/8z4p64w1fb2mvkyj6rcrdw701093jsys-mealie-3.29.0-dist \
  /nix/store/xnpsvzcbrf5rbc4fs1a4ajlll10vqm78-homeassistant-test-apprise-2026.10.3 \
  /nix/store/y8ciappk77sqipg9lbr3pfvrg18m7lvg-python3.14-apprise-2.0.1-dist \
  /nix/store/i1vdkdfl47dbmfq514p1ninvbsyzgkrk-nemorosa-0.5.0 \
  /nix/store/sikyb7q3r2nxj14lbqf0pk5vm7f9i3qr-changedetection-io-0.53.6 \
  /nix/store/43cl77bvzarfiqmssh1c7naain8vjs3z-healthchecks-4.4 \
  /nix/store/7ci81cqdali2f3jkf5dzj1xgg8jk52dy-nemorosa-0.5.0-dist \
  /nix/store/kqwyp3xn1wsifri9vj02vm7rvxbjm904-prometheus-borgmatic-exporter-0.6.1 \
  /nix/store/6hd3836yw8c97bz66mr6mrkbycnamj5r-python3.14-apprise-2.0.1-dist \
  /nix/store/g56y338smaj1fpz5wc9810vl70dcphx7-changedetection-io-0.53.6-dist \
  /nix/store/4kg1r6dxwiawc6aizvj6yfghwkcwwp38-tdarr-server-2.87.01 \
  /nix/store/qi3b0yf94z7pzrw01n9yi337zqzqjzi1-python3.13-apprise-2.0.1 \
  /nix/store/fdzgihlyn8h58gvi4inag35l0aw3wb4x-sabnzbd-5.1.3 \
  /nix/store/i87h2v4xi24p51w7f9xahw1iz4n8fz9y-prometheus-borgmatic-exporter-0.6.1-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- prefect
- python314Packages.prefect
- python313Packages.prefect
- unifi-protect-backup

  :white_check_mark: 17 packages built:

- apprise
- healthchecks
- borgmatic
- moonraker
- nemorosa
- changedetection-io
- prometheus-borgmatic-exporter
- pinchflat
- python313Packages.apprise
- python314Packages.apprise
- sabnzbd
- shelfmark
- mealie
- tdarr-node
- tdarr-server
- tdarr
- tests.home-assistant-components.apprise

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- prefect
- python314Packages.prefect
- python313Packages.prefect
- unifi-protect-backup

  :white_check_mark: 17 packages built:

- apprise
- healthchecks
- borgmatic
- moonraker
- nemorosa
- changedetection-io
- prometheus-borgmatic-exporter
- pinchflat
- python313Packages.apprise
- python314Packages.apprise
- sabnzbd
- shelfmark
- tdarr-node
- tdarr-server
- tdarr
- mealie
- tests.home-assistant-components.apprise

---
### `aarch64-darwin` (sandbox = true)

  :x: 16 packages failed to build:

- apprise
- borgmatic
- changedetection-io
- healthchecks
- mealie
- moonraker
- nemorosa
- pinchflat
- prefect
- prometheus-borgmatic-exporter
- python313Packages.apprise
- python313Packages.prefect
- python314Packages.apprise
- python314Packages.prefect
- shelfmark
- unifi-protect-backup
