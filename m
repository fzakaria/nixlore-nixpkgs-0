From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xcffib: 1.12.0 -> 1.14.0
Date: Tue, 03 Nov 2026 11:31:21 +0000
Message-ID: <581065.c6602672263@nixpkgs.nixlore.dev>
In-Reply-To: <581065@nixpkgs.nixlore.dev>
References: <581065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581065#issuecomment-6602672263
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581065`
Commit: [`d0269909b61a372c38d823eefc7e21287c6141a4`](https://github.com/NixOS/nixpkgs/commit/d0269909b61a372c38d823eefc7e21287c6141a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0269909b61a372c38d823eefc7e21287c6141a4..pull/581065/head))
Merge: [`51e8147f4fe08734a2e483ad916178342cf1b32e`](https://github.com/NixOS/nixpkgs/commit/51e8147f4fe08734a2e483ad916178342cf1b32e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41624940152/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hybv6rlci8bzfjfgv420fyqj044c61ny-python3.13-xcffib-1.13.0 \
  /nix/store/c6cjd3dqgnis56vpzppp0bw3b3zdbvdh-escrotum-1.0.1-unstable-2020-12-07-man \
  /nix/store/2k5w3ng4lvm4qfswlikr3wrbkdpihf0q-python3.13-qtile-bonsai-0.6.0 \
  /nix/store/84x46fz61zh39q39hg04dqzi9f67pw68-python3.14-xcffib-1.13.0-dist \
  /nix/store/kvaivs8iijilqln5wc9py1ws6qfqjpks-python3.14-qtile-0.37.1-dist \
  /nix/store/d1ph00s9ykbjh7y2lzdnqsgqf2nldzfd-python3.14-qtile-bonsai-0.6.0 \
  /nix/store/08c0ha0c2aczwz06r3w71ml0ip3iyw8x-escrotum-1.0.1-unstable-2020-12-07-dist \
  /nix/store/viwy3jd9g3p84kyml2m0n2cnvhqa5jsj-python3.13-qtile-extras-0.37.1-dist \
  /nix/store/spi2pn1v20bcxqazl0f7slvi0h5pmx5r-python3.13-xcffib-1.13.0-dist \
  /nix/store/33j4lwmf18svzsw1gga7w14xyxd6fblp-python3.14-qtile-bonsai-0.6.0-dist \
  /nix/store/aki74gf9kc10hb41r3xvzxpfgrkvf436-python3.14-xpybutil-0.0.6-dist \
  /nix/store/s85f6ddddg374m7zkzjf7fnsw4l71wb9-python3.13-sphinxcontrib-wavedrom-3.0.4-dist \
  /nix/store/06xynpbhx6qh59rf1pzlzix7s14wglhr-python3.13-qtile-bonsai-0.6.0-dist \
  /nix/store/b40gpy9pq18b0w5krvnb446z5av0f6az-python3.13-qtile-0.37.1-dist \
  /nix/store/jz2240jciifjri2kwsy1xrdq7p5p9gvz-python3.14-sphinxcontrib-wavedrom-3.0.4 \
  /nix/store/xv8rb0fh0vmwra30896nvp4f4d0lnkvs-python3.13-xpybutil-0.0.6 \
  /nix/store/qz63s10walszdmxxc6751mn01bgki37c-python3.13-xpybutil-0.0.6-dist \
  /nix/store/nl1msppqi7mshzhcwlx9l2ybmm0v3d42-flashfocus-2.4.1-dist \
  /nix/store/6pcn4fgmvqmd98ivi6dyimj0mk428icv-python3.14-xcffib-1.13.0 \
  /nix/store/pi53q0ns3m04chigcc21yxrwaing4zmv-python3.13-qtile-extras-0.37.1 \
  /nix/store/42f137gc2jmizsqxp8giaclgvfnihw1z-python3.14-xpybutil-0.0.6 \
  /nix/store/4kw7h37hz09pizip6qcb084hdjpahf8p-python3.14-qtile-0.37.1 \
  /nix/store/ck91xrfd7knkraqw33ccixw8z95zasyg-escrotum-1.0.1-unstable-2020-12-07 \
  /nix/store/sd335pfi58hlanshwlzza1d7q0jmdap4-flashfocus-2.4.1 \
  /nix/store/gbqwpdns80x78a1mr9ybawzyyhwzrkah-python3.13-sphinxcontrib-wavedrom-3.0.4 \
  /nix/store/d3jf3jz1m7d2vfzc1nscvmrx24wcg70n-python3.14-qtile-extras-0.37.1-dist \
  /nix/store/bp57jbjmd4dy4kwd29l43msh9lrfania-python3.13-qtile-0.37.1 \
  /nix/store/imrqx71707cil71qzs4vwixj76b02y98-python3.14-sphinxcontrib-wavedrom-3.0.4-dist \
  /nix/store/js85a3hnfqp84wch02yqalysqry9p3kp-python3.14-qtile-extras-0.37.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vsvm53z7ql8drmg39mh0x7hw9nnq86v7-python3.14-xpybutil-0.0.6-dist \
  /nix/store/n3qfyy3gfg0gbl7vcxj6pjkik1bw4h7j-python3.14-qtile-extras-0.37.1 \
  /nix/store/aqzspp12m2xrpcspqpry8zkpl4bldf3i-python3.13-qtile-extras-0.37.1-dist \
  /nix/store/l2znyqgzv5lb3lcmhzl3gqfj1lm3ilaw-python3.13-qtile-0.37.1 \
  /nix/store/2jan080bai9hp4wqwm354558klhvy7rv-python3.13-qtile-0.37.1-dist \
  /nix/store/7m1sp277z4z44z60nxk07kvy9mjnndvr-escrotum-1.0.1-unstable-2020-12-07-man \
  /nix/store/2c0v62yf5g2kc164ll75y5q2jnpl2rxh-escrotum-1.0.1-unstable-2020-12-07 \
  /nix/store/flp2rwn9afagnx17jajbrs3yf8ir5xxq-python3.14-xpybutil-0.0.6 \
  /nix/store/yywd5bh0mqy1ks85ngnzw2r2xmgrqk3b-python3.14-sphinxcontrib-wavedrom-3.0.4 \
  /nix/store/sz4xvphfcq427q7nilyqgf68icfzilb3-flashfocus-2.4.1 \
  /nix/store/vn2hnbsp38dbaf8p4hx4blp1w6vv53ys-flashfocus-2.4.1-dist \
  /nix/store/lapaw1jdaw9lhhwmmqlpdl2lsi47fgwd-python3.14-qtile-0.37.1 \
  /nix/store/s99p57jr09crkb8q2c2h5p4461jbfknc-python3.13-xpybutil-0.0.6 \
  /nix/store/gckxpl3z6i7nyykbcvmck7k7wdxnjf7m-python3.14-qtile-0.37.1-dist \
  /nix/store/9jya6apmgzzmljjawwp8lj74ycyrmw8f-python3.13-xcffib-1.13.0 \
  /nix/store/0wvkb8x6playkk9niyzf7a02pj8lv51f-python3.13-sphinxcontrib-wavedrom-3.0.4-dist \
  /nix/store/zwn579hkhsm8dy5m4aw5ivmcgbb8h51f-python3.14-qtile-extras-0.37.1-dist \
  /nix/store/dsd5jwc7m9mak5pnm9gq2kwrh0kbb1jk-python3.13-xpybutil-0.0.6-dist \
  /nix/store/drhkxlxzcq54gylvwx36kg07lcq705vw-escrotum-1.0.1-unstable-2020-12-07-dist \
  /nix/store/8xsjyswsv72wbvv5s20ambkyqc71q15g-python3.13-sphinxcontrib-wavedrom-3.0.4 \
  /nix/store/3rz1s2153fa9zj7y468f5iz2ms5n2xgx-python3.14-sphinxcontrib-wavedrom-3.0.4-dist \
  /nix/store/6k8w5wb5pglnrhs6dipvch72ljc5smzh-python3.14-qtile-bonsai-0.6.0 \
  /nix/store/3zhj5zm98i2fn8a80v3hpxril449r70d-python3.13-qtile-bonsai-0.6.0 \
  /nix/store/7qa9vxjipj0l6lbxvb67in8dwxr1sy47-python3.13-qtile-extras-0.37.1 \
  /nix/store/a6m075n4i54jskd64zg3iiq3xiw1qsbj-python3.13-xcffib-1.13.0-dist \
  /nix/store/7lpqkcghfcps5yllc5k4f685n17b8fh1-python3.14-xcffib-1.13.0 \
  /nix/store/khhiz7psisl2b3wfb0fqxk6x0lbhxkm5-python3.14-xcffib-1.13.0-dist \
  /nix/store/xbqx0ip2rp5vrc884mnzr1hc9qz4kc6l-python3.13-qtile-bonsai-0.6.0-dist \
  /nix/store/6i3vz3py0iqvlqcbg8x8flndj0y4b6da-python3.14-qtile-bonsai-0.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/izr2ljfl3n7ys14qck3ynyn14r8fkzcm-python3.13-xpybutil-0.0.6-dist \
  /nix/store/6rbjbqcd6vdg6cvv7cib0g91nf0vck0c-python3.13-xcffib-1.13.0 \
  /nix/store/740fwpk75ml1nyrm8hzfwsqnz3rz9r26-python3.13-sphinxcontrib-wavedrom-3.0.4-dist \
  /nix/store/7z108c3z4zw5nbq68ml7xwaxfpphgin0-python3.13-xpybutil-0.0.6 \
  /nix/store/q3pakvcd09i4kz735kaqpzmq7zf04isg-python3.13-xcffib-1.13.0-dist \
  /nix/store/n19il1gqw60741669wngwn3f45fksvxj-python3.13-sphinxcontrib-wavedrom-3.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- flashfocus
- python313Packages.qtile
- python313Packages.qtile-extras
- python313Packages.sphinxcontrib-wavedrom
- python313Packages.xcffib
- python313Packages.xpybutil
- python314Packages.qtile
- escrotum
- python313Packages.qtile-bonsai
- python314Packages.sphinxcontrib-wavedrom
- python314Packages.xcffib
- python314Packages.xpybutil
- python314Packages.qtile-extras
- python314Packages.qtile-bonsai

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- flashfocus
- python313Packages.qtile
- python313Packages.qtile-extras
- python313Packages.sphinxcontrib-wavedrom
- python313Packages.xcffib
- python313Packages.xpybutil
- escrotum
- python313Packages.qtile-bonsai
- python314Packages.qtile-extras
- python314Packages.qtile
- python314Packages.xcffib
- python314Packages.xpybutil
- python314Packages.sphinxcontrib-wavedrom
- python314Packages.qtile-bonsai

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python314Packages.sphinxcontrib-wavedrom
- python314Packages.xcffib
- python314Packages.xpybutil

  :white_check_mark: 3 packages built:

- python313Packages.sphinxcontrib-wavedrom
- python313Packages.xcffib
- python313Packages.xpybutil
