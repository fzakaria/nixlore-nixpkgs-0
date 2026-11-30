From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.microsoft-kiota-serialization-form: 1.18.0 -> 1.19.0
Date: Mon, 30 Nov 2026 20:34:40 +0000
Message-ID: <595696.c7291143704@nixpkgs.nixlore.dev>
In-Reply-To: <595696@nixpkgs.nixlore.dev>
References: <595696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595696#issuecomment-7291143704
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595696`
Commit: [`872d18470aae40dfe69d78e12a81111f57e5d714`](https://github.com/NixOS/nixpkgs/commit/872d18470aae40dfe69d78e12a81111f57e5d714) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/872d18470aae40dfe69d78e12a81111f57e5d714..pull/595696/head))
Merge: [`9940dedf925b0aa7fc2f43ab5de67ae03dc575a6`](https://github.com/NixOS/nixpkgs/commit/9940dedf925b0aa7fc2f43ab5de67ae03dc575a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46497440192/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8accn6rmksibs16hxp36xv9ynpjifix1-python3.14-msgraph-sdk-1.66.0-dist \
  /nix/store/la4xlgr8mlj1l5wsq26njbgk0fdmg7gk-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/7a6rmy5fmkdbw6mz3ci7mfk1hx89mdzi-authentik-2026.5.6 \
  /nix/store/6nbd5a1f3bqfpgjgsvlrfpwzsqi1nhfj-python3.13-mailsuite-2.3.7-dist \
  /nix/store/3f24jgjl34mc9ww5vsbfbxd0s433fqdk-python3.13-parsedmarc-11.0.4 \
  /nix/store/9wmr8hlbb54k4h4r83266zz0fv8sq57y-python3.14-microsoft-kiota-serialization-form-1.19.0 \
  /nix/store/p0s11ghg1np830k55kim4czhs8y0v444-prowler-5.53.0-dist \
  /nix/store/sk9hk3vc4ry74cpywcw0zkd1y5l2x2p5-python3.14-mailsuite-2.3.7 \
  /nix/store/2gckaxp1w2iby5d58m855hcj7bhkphi2-python3.13-msgraph-sdk-1.66.0-dist \
  /nix/store/zd9n22vkl9m8j6r4bfb6mjh756bhayv3-prowler-5.53.0 \
  /nix/store/0gra97kx420k5agdjqx678lff5imifp7-python3.14-msgraph-sdk-1.66.0 \
  /nix/store/jplm88743k6376ia5i4dkrxdxgdrckgf-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/jsx2fan4h8rsaapf9hzf2hy5rxm5055f-python3.14-microsoft-kiota-serialization-form-1.19.0-dist \
  /nix/store/vxzsg8iklmccnxz73vf1v4na7qjrwrpp-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/c32yqsp56bwgsc0gf2kxc782dwhm5mnl-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/ymk4f1x055nkqh07xhf8nwvlnr2vl873-python3.13-microsoft-kiota-serialization-form-1.19.0 \
  /nix/store/awgjqmba01mss60m3g7ydcmshlf2s5dl-python3.13-msgraph-sdk-1.66.0 \
  /nix/store/r5kvbzfwjch4i66g2frb9xv68bfh04l7-python3.14-parsedmarc-11.0.4 \
  /nix/store/2zfznc5jyghf19c89qc90hmpznrby459-python3.14-mailsuite-2.3.7-dist \
  /nix/store/jgsy9xxc4w2881h7baqrl2nrac304gax-python3.13-mailsuite-2.3.7 \
  /nix/store/5521yx5s4779kwhvrwi601p2izs0siph-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/g83f74ifbrx3bpwg6fvndv21h5jq14lf-python3.14-parsedmarc-11.0.4 \
  /nix/store/cv9d9xybkiyn9sqwbqx9k36dcw4s3qq5-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/4pjjgjjif9k60hldanwdg8p41c1ndmj2-python3.13-microsoft-kiota-serialization-form-1.19.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p4sj9w8kpf4w7kc0adlw0xyklpxiz61s-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/2dbwb0hli8hca9krx36nsgny75ds0hw1-python3.14-mailsuite-2.3.7 \
  /nix/store/67rn80xzjjwq237i4a4wsq5jb15qmf25-python3.14-parsedmarc-11.0.4 \
  /nix/store/0g1i1xk5ri5n80ca4ldn9sxvzda1ivfr-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/cdbn8psr7gydcdvw5q5vc0cxhhxxscsc-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/9zfj95m16jxav0cbbg3iijfccaimh97j-python3.13-msgraph-sdk-1.66.0-dist \
  /nix/store/6dglf558ns6223j0xahipmy2df1w47j8-python3.13-microsoft-kiota-serialization-form-1.19.0 \
  /nix/store/0897wwk74gm045rhvc804f441hp1gj3l-prowler-5.53.0 \
  /nix/store/k8h4wcn6ffvpzdy049hy7jsy1kq95j2d-python3.13-mailsuite-2.3.7-dist \
  /nix/store/ld00cswx1d304ycy80md2cb2clvc2a0r-python3.14-msgraph-sdk-1.66.0 \
  /nix/store/hlkcghqznj79bx87x2yzxjsa215b0q04-python3.14-mailsuite-2.3.7-dist \
  /nix/store/31a9fgw4byzfa29nvsbab0385b60way2-authentik-2026.5.6 \
  /nix/store/74y78i0ybdydpfa1qkdbb9kr0f3i5l6k-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/187lmvp1dlb90dfjw66msf10pwd86kwk-python3.13-mailsuite-2.3.7 \
  /nix/store/gsh7pvic9cbk9crjlqmav685nk7lnpj4-python3.14-msgraph-sdk-1.66.0-dist \
  /nix/store/ppjqrkf3wwymjpisn5h1z2i5vxxd7xnr-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/fl1w0jh3a4wsb1c6gdfam99c9vv5bxva-python3.14-microsoft-kiota-serialization-form-1.19.0 \
  /nix/store/00fz9lz4yfj14i9zydn24vcdkz6dzq9y-python3.13-microsoft-kiota-serialization-form-1.19.0-dist \
  /nix/store/hlxzr4449hlh6d8k7s42rip6ah3f4dbv-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/bghr1mgdj63cia8vpp392hgjrmcd3kkg-python3.14-parsedmarc-11.0.4 \
  /nix/store/i9f14hn845yhsizcy65y8rl2nizq3445-python3.14-microsoft-kiota-serialization-form-1.19.0-dist \
  /nix/store/yhsd1zi6c22wsgx6pvsk78glq3dy40gh-python3.13-parsedmarc-11.0.4 \
  /nix/store/35j462fklkgqbc5h5xbbnbyqjq7w292z-prowler-5.53.0-dist \
  /nix/store/hl0l80v3891slyk1h14lmdicxllz7aa7-python3.13-msgraph-sdk-1.66.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bqxl2ixdqjy6ixf0n6yvl60b046xhqrb-python3.14-parsedmarc-11.0.4 \
  /nix/store/lq2c9mw96in515nsk3j5ypjbqzb1i9q8-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/j934fvcgx533v0xlpqkv9af2szzb4sw6-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/clnyj70y8rn7lk90czvb0nf611qwd7kx-python3.14-microsoft-kiota-serialization-form-1.19.0 \
  /nix/store/czq3ip0z7npkc313m1gfqm487z8dk6g9-python3.14-parsedmarc-11.0.4 \
  /nix/store/xc1c00a2bcy7qa9z22d6gqnpkdj8lxzd-prowler-5.53.0-dist \
  /nix/store/kyjdmsz4mr4y7nfpf39srl937yvxajny-prowler-5.53.0 \
  /nix/store/26zr0n0ly61ywxp3xk3dm3qadzys04l4-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/ax0zff2pjb8qh340c87wib1bp4spdv8w-python3.14-mailsuite-2.3.7-dist \
  /nix/store/qpgyjhfihiqz39i34nzb8z0iix6p13lc-python3.14-msgraph-sdk-1.66.0-dist \
  /nix/store/3c63nx0b4rj86fg7cqyz9slmdlid5zaq-python3.13-msgraph-sdk-1.66.0 \
  /nix/store/500c7g11va072gfa97s393l63lxh4534-python3.13-microsoft-kiota-serialization-form-1.19.0-dist \
  /nix/store/v0qhkl16rrizqhy1x2h4hz1ysmj4zk39-python3.13-mailsuite-2.3.7-dist \
  /nix/store/7il5778drgn75lp8j85mpjn2wl5yda3s-python3.14-microsoft-kiota-serialization-form-1.19.0-dist \
  /nix/store/hlpn7r67yhp7sb8mv9plj20512clhn4d-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/4j77icnnfnjwcsfdmkdn0jyarj3z5xqd-python3.13-microsoft-kiota-serialization-form-1.19.0 \
  /nix/store/r4n64ca6w1mq18s88aiz2jgqfq392xix-python3.13-parsedmarc-11.0.4 \
  /nix/store/2lhd38xxm5kdjh0shmm5zycwp5wcb8g5-python3.13-mailsuite-2.3.7 \
  /nix/store/0zhg9fgaga2j33b1y37xlfgdjiwindiw-python3.14-mailsuite-2.3.7 \
  /nix/store/ppilp5ymb34xz03ay30n1322vnrcf2cz-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/r25xhv7ka4g96lmpyfv01k15nr98fj6s-python3.13-msgraph-sdk-1.66.0-dist \
  /nix/store/c9adkj5axsllkqjmvlmw8wqjp6dzp4nh-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/ym3sv8hidqhkpl7cw8bcgz37r9128nn7-python3.14-msgraph-sdk-1.66.0
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- parsedmarc
- python313Packages.mailsuite
- python313Packages.microsoft-kiota-serialization-form
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-serialization-form
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- prowler
- authentik

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- parsedmarc
- python313Packages.mailsuite
- python313Packages.microsoft-kiota-serialization-form
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-serialization-form
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- prowler
- authentik

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- parsedmarc
- prowler
- python313Packages.mailsuite
- python313Packages.microsoft-kiota-serialization-form
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-serialization-form
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
