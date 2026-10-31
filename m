From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dash: 3.4.0 -> 4.1.0
Date: Sat, 31 Oct 2026 15:38:29 +0000
Message-ID: <482556.c6545508980@nixpkgs.nixlore.dev>
In-Reply-To: <482556@nixpkgs.nixlore.dev>
References: <482556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482556#issuecomment-6545508980
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 482556 --eval local`
Commit: [`b9281e79b8699213f9a974f8373614bff9fd9773`](https://github.com/NixOS/nixpkgs/commit/b9281e79b8699213f9a974f8373614bff9fd9773) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9281e79b8699213f9a974f8373614bff9fd9773..pull/482556/head))
Merge: [`39d7fbe11bc799fca48529320b1d643a452bc87a`](https://github.com/NixOS/nixpkgs/commit/39d7fbe11bc799fca48529320b1d643a452bc87a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41204976863/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ibpih3sqwm6w282lbghj5dv8pn0pnn0g-python3.14-dash-bootstrap-components-2.0.4-dist \
  /nix/store/rpzv43p67v4axwcx7fx3y6gkm15l6m8c-python3.14-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/3ndxf9kyf73bjlfxll3i9m9qjg695njr-python3.14-dash-bootstrap-templates-3.0.1-dist \
  /nix/store/j9fnkzsd5cbqsj2qs489hljzaxwkxfw7-python3.13-itables-2.9.1 \
  /nix/store/3mxjx6wwrsf0317hilpkkhg5jac87wzb-das-1.0.3-dist \
  /nix/store/277plscrmi37cy50d2p8ac9v4zs73c86-python3.14-itables-2.9.1-dist \
  /nix/store/s3ncr1iqd3fqiwfkc9spscx5yzyyjask-python3.13-dash-4.1.0-dist \
  /nix/store/adfx69jxmx96609gmzl8zwc9q5rngaks-python3.13-codecarbon-3.2.8 \
  /nix/store/wrdzr5w0cknkrwr153dd6ba7xihqlr94-python3.14-meshtastic-2.7.11 \
  /nix/store/yfx8x7ak54q2si8q4jacqwm243xc9ryi-prowler-5.47.0 \
  /nix/store/pbgbh146i6hxwrna8c6pzd247hrgkk0n-python3.14-dash-bootstrap-components-2.0.4 \
  /nix/store/ljygdcqrsqyndfj6ymz3f72phzr3ackf-python3.13-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/xdnrwg0ga7k8r7d58fn4fl411vqpkn84-contact-1.7.2 \
  /nix/store/nk1wzv9armypfafbzn3zmk6qhyaygbwv-python3.14-meshtastic-2.7.11-dist \
  /nix/store/6gbzsjlxn0pmr5dh7cl3zr0ms68h26nf-python3.14-meshtastic-2.7.11-dist \
  /nix/store/4cw4r98z3pm614cbgwxvl932f5agh6l9-python3.13-dash-bootstrap-components-2.0.4-dist \
  /nix/store/0lyb7d38kpw6r8i2bd3j28cqyvhf6pil-python3.14-codecarbon-3.2.8-dist \
  /nix/store/5dc27l14i9h5inzazyp2x6r3hgk0cida-contact-1.7.2-dist \
  /nix/store/n68y4fmzdmjzhlszml258riy2w0g7zid-python3.14-meshtastic-2.7.11 \
  /nix/store/c0rdrsd32g7abpf39wcv1xv6fwbw2yfg-python3.14-dash-4.1.0 \
  /nix/store/0dh75hj22jyfi0pk1901ckqiqqpyp5fm-python3.13-dash-bootstrap-templates-3.0.1-dist \
  /nix/store/60ggqv6i9xgjpyyfb0g2rh7xqllz76a1-python3.13-codecarbon-3.2.8-dist \
  /nix/store/m1yll4sb8dy88ckczn1nfyqadg2wvhba-python3.13-dash-bootstrap-components-2.0.4 \
  /nix/store/7w9wkipsznc1am5nyhib4j8sxzb398f8-python3.13-dash-bootstrap-templates-3.0.1 \
  /nix/store/sm7r27pn1m5vqjp7hk3v0g9mzq3jadgd-python3.14-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/0ghqnm6247q14qc4xkcp73slfscjyzy4-python3.13-itables-2.9.1-dist \
  /nix/store/fxamcfv30s4hhmb2kqs37w7f23fp0543-python3.14-codecarbon-3.2.8 \
  /nix/store/rga2kg3q8gn3xvw84pyzlvylzkcyvjvn-python3.13-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/jhf4k7m2infh2hhw0gpcfb5ibhwsra0z-das-1.0.3 \
  /nix/store/ny59jwcw0mgbrhih45dzr8aggsmvjmb8-python3.13-meshtastic-2.7.11 \
  /nix/store/b4lrrk1pcsmvkvrnsw13kz2xxi5cwc94-prowler-5.47.0-dist \
  /nix/store/78pibdyn399ij1ixsyf6iyrq8c5nxxh0-python3.14-dash-bootstrap-templates-3.0.1 \
  /nix/store/yalcx7cw9nr44qmbbhzqkxzg4gd3jy4a-python3.14-itables-2.9.1 \
  /nix/store/q40n9zgxpa1lww2ikl8zidv1yix7f6xx-python3.13-meshtastic-2.7.11-dist \
  /nix/store/sfskbrvy89mma54kv9652gf49g5951l0-python3.13-dash-4.1.0 \
  /nix/store/276s8aqj2k0qhywl6adm9qq3b5a7zxci-python3.14-dash-4.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yz9vq71w3qlr3lrdxkkxprgaxzskbkjr-prowler-5.47.0 \
  /nix/store/fl55pmi3pxwd5fa5hw83w2kdv727d1lf-python3.14-itables-2.9.1 \
  /nix/store/ky46zg35h7mb8yvx8xa8f7ssv3grhz6k-prowler-5.47.0-dist \
  /nix/store/zbfjvs447vl604lp5m0sn6gvirzr852z-python3.14-codecarbon-3.2.8 \
  /nix/store/rzgaq90jkn5lxfk3g2cnvql7ihcxps09-python3.13-dash-4.1.0-dist \
  /nix/store/91i4gwy9ix4z6dapdkg3js2jhrli9jyx-python3.13-dash-4.1.0 \
  /nix/store/1pmkf86vq3ch7vhq3mbjzhhjiwaqi42g-python3.13-dash-bootstrap-templates-3.0.1-dist \
  /nix/store/105iz62m49542hvga2xlm45mq3nxf460-python3.14-meshtastic-2.7.11-dist \
  /nix/store/3y556q0c78srdg7416llv0f0dgr4kvhi-python3.14-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/w4j8h6x6yw6rildrz7w3jjdh079vyb54-python3.14-dash-4.1.0 \
  /nix/store/fc8g62g2rqxi1zk8srzagigrgrnnnq0l-contact-1.7.2-dist \
  /nix/store/i3591mxg80ivb8w9xdgg8vhk1wn0b4jl-python3.13-codecarbon-3.2.8-dist \
  /nix/store/5awas6d68w9j2kirg74g7qf0shbycaip-python3.13-meshtastic-2.7.11-dist \
  /nix/store/k2fi7007amwq3cg4h8lrgpvb1j5q2qj9-das-1.0.3 \
  /nix/store/wqdb1bgc2nv6pag59rxsjh4gvcgp1mmm-python3.13-dash-bootstrap-components-2.0.4-dist \
  /nix/store/vpcqb8hg06v6m9d4wzxq70wlp6waqhzm-python3.13-codecarbon-3.2.8 \
  /nix/store/mflwnmkbm27xnld4gw6r6rrzddxnimq8-python3.14-dash-bootstrap-components-2.0.4-dist \
  /nix/store/w67ad6jrhl924rgd72q2wh5hvlwb5gka-python3.13-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/21yb2zl6bzyi7sbg46n6v0sh86cz5g8d-python3.14-itables-2.9.1-dist \
  /nix/store/4mbf80yvw1xfk4ngw478clwr6kfnn6hq-python3.14-dash-bootstrap-templates-3.0.1-dist \
  /nix/store/b4x3yz3vql2rhh3knd2r5p8a8knyyjha-python3.14-dash-4.1.0-dist \
  /nix/store/hd4jnl5jqbdd9qxx0bjix7a0g6jirjlk-python3.13-meshtastic-2.7.11 \
  /nix/store/56jp5vm2sw00cklhik9gjfjfkcyxczs6-das-1.0.3-dist \
  /nix/store/p5n1fws84qaja8j424561ngx79gd9lqf-python3.14-meshtastic-2.7.11 \
  /nix/store/21rnlilgn32y0j1sr6bbmzh2hhdaqki5-python3.14-meshtastic-2.7.11-dist \
  /nix/store/al058filjq2926yfdhyzrdyh3y030xd1-python3.13-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/5g8apad6lnn29wf1z47gbcqlqgh51zq4-python3.13-dash-bootstrap-components-2.0.4 \
  /nix/store/2c3vk040bgi33by1ypismr5905nkrzxz-contact-1.7.2 \
  /nix/store/v5bpd3xbnhfg13yr86khak92i4yybz2s-python3.14-meshtastic-2.7.11 \
  /nix/store/qcl6zwl2mnlwc8q3x3n4gg4yjcjnrvk5-python3.13-itables-2.9.1 \
  /nix/store/klchgx796llb2v8xq80pw6b3bbffp3h3-python3.13-dash-bootstrap-templates-3.0.1 \
  /nix/store/bfwr5564a3r2f71p37vmc2sbr1h303cm-python3.14-codecarbon-3.2.8-dist \
  /nix/store/j5fzagbz7n0px3lv0r7fxga501qcdcad-python3.14-dash-bootstrap-components-2.0.4 \
  /nix/store/l8nw9fqhjprqqfr2j1ivm09di52i972f-python3.13-itables-2.9.1-dist \
  /nix/store/wifvjir25nxjkmgy0b3jzw4ad2y32vz8-python3.14-dash-bootstrap-templates-3.0.1 \
  /nix/store/194cz4j194w4c6b3kzs1h4w11zlyhas8-python3.14-pytorch-bench-0-unstable-2025-05-05-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fn4jryy2zhjsvj1cj8bjfnl7k21mg7zn-python3.14-dash-bootstrap-templates-3.0.1-dist \
  /nix/store/g6gqqqmz14akan94w16pb22agcc3yplz-python3.14-dash-4.1.0-dist \
  /nix/store/m0fxnnfa91yq0d4acfyxnp10swwr8zkc-python3.13-itables-2.9.1 \
  /nix/store/mxlx3h42anpbzcnpfg4k74wimqaldy9l-python3.13-dash-4.1.0 \
  /nix/store/7259bwdjigvwqlh0jmd0bvq2dxhyl7za-python3.13-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/11haxn41dv1vd0ahnis4xy9ps5l73j0h-python3.14-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/qqhq2gjvpffdcb3ckj4742z5mwjv41bm-prowler-5.47.0-dist \
  /nix/store/w79r1r4sfza0m8plq8n0acrgc0wrw8ym-python3.14-dash-bootstrap-components-2.0.4-dist \
  /nix/store/vyy5c66p8yk36hh6ywg9knrw2yzavg7d-python3.14-codecarbon-3.2.8 \
  /nix/store/wa00rrg6axf524d9na5xnxdaafshh4v9-python3.14-itables-2.9.1 \
  /nix/store/9lc4aw6fsgaz9x8vyn40qds64lds0mrc-python3.14-itables-2.9.1-dist \
  /nix/store/ky9nryxxyxkxi778gcylwkpzmrk0vzjz-prowler-5.47.0 \
  /nix/store/5k2jrsh3pfskb6q84y7ghm18hrhbcvhx-python3.13-dash-4.1.0-dist \
  /nix/store/fnwq6xl3i0d3gl7c6fp20f44lwmjlxvy-python3.13-codecarbon-3.2.8-dist \
  /nix/store/bpjdimcp5b2gx4vsyz32hffh9l3dk4x7-python3.14-dash-bootstrap-components-2.0.4 \
  /nix/store/8fahs4dhbj80xwr4ih1w8b0a8m5dmm55-python3.13-dash-bootstrap-templates-3.0.1 \
  /nix/store/gwskrighawcmqv6x4zi87px3fz9g74i7-python3.13-itables-2.9.1-dist \
  /nix/store/crrpngqw67gciv204gf2wx7x8kibdarz-python3.14-dash-4.1.0 \
  /nix/store/ar59d6p2finacksghwbz6lkll50p9q3a-das-1.0.3-dist \
  /nix/store/glq8bvyfgafwx9pi1kl49icbjqmdhlg5-das-1.0.3 \
  /nix/store/hkrh20xscwdsmxv0y1jgwb507vg8zax9-python3.14-codecarbon-3.2.8-dist \
  /nix/store/fznczabzwikyq9qfqsjvl9jbr25m43jr-python3.13-dash-bootstrap-components-2.0.4 \
  /nix/store/hbadrg2r6pvhnah14x9h46m2nwmm5pxs-python3.14-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/n6f0cn3qlh38qadxrvsclqh7w1li0jn1-python3.13-dash-bootstrap-templates-3.0.1-dist \
  /nix/store/bir3ydazsg687p1lanjzhfvfw1nnlplv-python3.13-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/5szl5z0qnk00b23bidq9nym7ddnbamyh-python3.13-codecarbon-3.2.8 \
  /nix/store/0f89gkrxqj7r9n03j6hm1km64ny19hjy-python3.14-dash-bootstrap-templates-3.0.1 \
  /nix/store/mm6kmn2cak7cndv3rk95l4wmwxhffp98-python3.13-dash-bootstrap-components-2.0.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- das
- contact
- meshtastic
- prowler
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-templates
- python313Packages.itables
- python313Packages.codecarbon
- python314Packages.codecarbon
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-templates
- python314Packages.itables
- python314Packages.meshtastic
- python314Packages.pytorch-bench
- python313Packages.pytorch-bench
- python313Packages.meshtastic

---
### `aarch64-linux`

  :white_check_mark: 18 packages built:

- das
- prowler
- meshtastic
- contact
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-templates
- python313Packages.itables
- python313Packages.meshtastic
- python314Packages.codecarbon
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-templates
- python314Packages.itables
- python314Packages.meshtastic
- python314Packages.pytorch-bench
- python313Packages.codecarbon
- python313Packages.pytorch-bench

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 14 packages built:

- das
- prowler
- python313Packages.codecarbon
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-templates
- python313Packages.itables
- python313Packages.pytorch-bench
- python314Packages.codecarbon
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-templates
- python314Packages.itables
- python314Packages.pytorch-bench
