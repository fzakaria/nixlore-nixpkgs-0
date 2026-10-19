From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reactivex: 5.1.0 -> 6.0.0
Date: Mon, 19 Oct 2026 10:49:02 +0000
Message-ID: <575785.c6265465835@nixpkgs.nixlore.dev>
In-Reply-To: <575785@nixpkgs.nixlore.dev>
References: <575785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575785#issuecomment-6265465835
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575785`
Commit: [`898f2fa2749d19ac4ff3b0d90057cc6da2af49a0`](https://github.com/NixOS/nixpkgs/commit/898f2fa2749d19ac4ff3b0d90057cc6da2af49a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/898f2fa2749d19ac4ff3b0d90057cc6da2af49a0..pull/575785/head))
Merge: [`f479e6bd4c733a925e9d7909da5dd2b2de5cd9f7`](https://github.com/NixOS/nixpkgs/commit/f479e6bd4c733a925e9d7909da5dd2b2de5cd9f7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39239266429/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/771imrkq6wjsvmhrym1784ad7dy5rls6-python3.13-influxdb-client-1.50.0-dist \
  /nix/store/k479ln8aabszf4hyzinnjcl6c7zwg21n-python3.13-powerapi-2.10.0-dist \
  /nix/store/1q00g145lm8hlp695h5xgkzb7mbmzmmd-python3.13-influxdb3-python-0.21.0-dist \
  /nix/store/rnvj5asb4yl5bi0jgabh55adr5sqy5i4-python3.14-reactivex-6.0.0 \
  /nix/store/fvv54vyp94hnh92z6xs9d9kpq8nkd3sa-python3.13-reactivex-6.0.0 \
  /nix/store/a1hd50987cwgha7gz95i9ky0rb35a0if-influxdb2-provision-1.0.0 \
  /nix/store/g168hv6ia3hybx6rfnbawjy9dzpwh3gf-gwe-0.15.9 \
  /nix/store/1m1h64zmcpfkdp376y2f5n9lbc5bgyl0-python3.14-influxdb3-python-0.21.0 \
  /nix/store/cqwf604h7p7hf78fva9b702ifj4pslnf-python3.13-reactivex-6.0.0-dist \
  /nix/store/ip0h49z19qz6359v330c9kfn09z6dm1h-python3.13-influxdb-client-1.50.0 \
  /nix/store/z0ip9s6nqp6mzga3mzz0bm64qcf6a6i0-python3.13-mqtt2influxdb-2.0.6-dist \
  /nix/store/m4kr9hbdgi07vqwisr1kxiznc78bkps5-python3.14-garmin-grafana-0.5.0 \
  /nix/store/jfqldixkbjzbwv27ii3mz9n4cpks7av6-python3.13-influxdb3-python-0.21.0 \
  /nix/store/pdlvyr6zsz2cbpvaghmnikdg76g8ird8-python3.13-mqtt2influxdb-2.0.6 \
  /nix/store/ixbjxpy5ni75dwvkck8cb2skg8m1q9c2-python3.14-garmin-grafana-0.5.0-dist \
  /nix/store/k8pk7hw2qlamqyf3czrifiijbv6m7b4d-python3.14-influxdb-client-1.50.0-dist \
  /nix/store/7vi4r7zv3mxcx8c58li1812m2407w9gp-python3.14-reactivex-6.0.0-dist \
  /nix/store/lirdy8w3ik36lnh6f41s1zdf8hvk9daq-python3.14-influxdb-client-1.50.0 \
  /nix/store/xc3mky7mx1cachp49cxgsvj757grck1f-python3.14-influxdb3-python-0.21.0-dist \
  /nix/store/d7bfna0cw27nm1wpq3p5ihhya93sdm83-python3.14-mqtt2influxdb-2.0.6 \
  /nix/store/njljn6fk0w9ihdqd9garmksv72jz5nzs-homeassistant-test-influxdb-2026.10.2 \
  /nix/store/9kzvr893qjzsk3qdbmrrf7q237iscg6h-python3.13-powerapi-2.10.0 \
  /nix/store/pag9hvdddacvr08npqwic0y28bigk0nm-python3.14-mqtt2influxdb-2.0.6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zxprp02ghx219cig3n1w19l01ij64y8y-homeassistant-test-influxdb-2026.10.2 \
  /nix/store/g1yx13av0scd00fssp08h31h39pj8hjc-python3.13-influxdb-client-1.50.0 \
  /nix/store/86hv98h3b4q87b0y13q2fyzyh9446hdy-python3.14-reactivex-6.0.0-dist \
  /nix/store/llrz8j5c5vxkbxa7kz0hc2jnlphpykp0-python3.13-influxdb3-python-0.21.0 \
  /nix/store/lpls0367df94j2728xps5vcxx6a7ki0x-python3.14-influxdb3-python-0.21.0-dist \
  /nix/store/qifj8qvwam1pbb4m89r3hh2brk92y7nq-gwe-0.15.9 \
  /nix/store/9p9i8vjdm06c04nsqlmsfd3q0ka8p9wl-python3.13-reactivex-6.0.0 \
  /nix/store/cj177v8n9isryk4hinp8yfgwmry5w030-influxdb2-provision-1.0.0 \
  /nix/store/gp8nf8wxan1crg2zfkhlfn1aw6id4p5j-python3.14-garmin-grafana-0.5.0 \
  /nix/store/r66291fxq8w74cmvzv381srf9b32c631-python3.13-reactivex-6.0.0-dist \
  /nix/store/m8ch22ya070xn9nc86qg4facklhb6q7a-python3.14-reactivex-6.0.0 \
  /nix/store/wjm9il1nav6spi6xvhvr24lmxmyk9sby-python3.14-influxdb3-python-0.21.0 \
  /nix/store/7zbhzb1s5ggpf0jqwa32c2zkm75zwsfy-python3.13-mqtt2influxdb-2.0.6 \
  /nix/store/rzpwddllmavkfkshj837v6d2xx65g9b2-python3.13-mqtt2influxdb-2.0.6-dist \
  /nix/store/ffisxvxh72vbb4055xpccc27vnjphzv1-python3.14-influxdb-client-1.50.0-dist \
  /nix/store/2v5gagy27y3xwhf44kvda02wgy75h6yw-python3.14-mqtt2influxdb-2.0.6-dist \
  /nix/store/vwgrzrl5cka5wxba9947lq0s2ryziyzs-python3.13-powerapi-2.10.0 \
  /nix/store/p3fq1648vdnkxhs0vna4hpf4pf7vidfi-python3.13-powerapi-2.10.0-dist \
  /nix/store/bka18cwf4zmvsfsa5llpwyll7nmjh40x-python3.14-influxdb-client-1.50.0 \
  /nix/store/n2rcr2g403f8bbc338ib5vrb7svh19im-python3.13-influxdb-client-1.50.0-dist \
  /nix/store/3ps86i33niq4hndh1xif08bai87jwfpl-python3.14-mqtt2influxdb-2.0.6 \
  /nix/store/flyqlbhjyclazn2789a7zv2c2r9mjhha-python3.14-garmin-grafana-0.5.0-dist \
  /nix/store/sjlgp3h5b71xgz8k5ihwz9lh5ayy3hlz-python3.13-influxdb3-python-0.21.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z1mq3z3vb1anbdgwp2f4x6ma2imm2pfr-python3.14-influxdb3-python-0.21.0 \
  /nix/store/s3ip4jfdh85av8an7s8mw8af717s99z4-python3.14-reactivex-6.0.0 \
  /nix/store/rzbzc9ji9mp7ym21h80af25wviz80345-python3.13-powerapi-2.10.0 \
  /nix/store/lfanmr4wyz8prs9a4m139adiyg5d0rqp-python3.14-influxdb-client-1.50.0 \
  /nix/store/wrg93zm8yx1r0h0a53n1lfsfzdwcy8v0-python3.13-powerapi-2.10.0-dist \
  /nix/store/qh7i4y3nm0j6p0yqn05crgdm67xb6jib-python3.13-influxdb-client-1.50.0-dist \
  /nix/store/dn9ayv570p9ddfxqkwyvfg4pfvqzb307-python3.13-influxdb3-python-0.21.0 \
  /nix/store/ipjq3jcgw6vwdimian8d16x8q33ii7zw-python3.13-reactivex-6.0.0 \
  /nix/store/072nfcy350w0b03nan5041j3n14j3jli-python3.13-influxdb-client-1.50.0 \
  /nix/store/1gv0s3f8m3ig55dd7299ka0k30c1izri-python3.14-influxdb-client-1.50.0-dist \
  /nix/store/27x0fcjpcc56rj8qnpdzrkhvd8z4n05z-influxdb2-provision-1.0.0 \
  /nix/store/h0yz1zqihjqcj6ha3zxk4s8bphp7cb3j-python3.13-reactivex-6.0.0-dist \
  /nix/store/wi8nvy326k6kfqx8zbmhpiv1s3ri8r64-python3.14-influxdb3-python-0.21.0-dist \
  /nix/store/m8y44lwbmjypjz1mzsj93db7xjyfcdwa-python3.14-reactivex-6.0.0-dist \
  /nix/store/h6gq7ykcid0qgcf8rysdivw22wbvxiv0-python3.13-influxdb3-python-0.21.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- influxdb2-provision
- python313Packages.influxdb-client
- python313Packages.influxdb3-python
- python313Packages.mqtt2influxdb
- python313Packages.powerapi
- python313Packages.reactivex
- python314Packages.influxdb-client
- python314Packages.influxdb3-python
- python314Packages.mqtt2influxdb
- python314Packages.reactivex
- garmin-grafana
- tests.home-assistant-components.influxdb
- gwe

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
- python313Packages.mqtt2influxdb
- python314Packages.mqtt2influxdb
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
