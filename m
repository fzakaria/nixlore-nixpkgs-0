From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.redisvl: 0.28.0 -> 0.30.0
Date: Tue, 03 Nov 2026 06:29:45 +0000
Message-ID: <582247.c6597059360@nixpkgs.nixlore.dev>
In-Reply-To: <582247@nixpkgs.nixlore.dev>
References: <582247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582247#issuecomment-6597059360
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582247`
Commit: [`89c6cf4a40c3844c4beb1771c512bc09dc970ad7`](https://github.com/NixOS/nixpkgs/commit/89c6cf4a40c3844c4beb1771c512bc09dc970ad7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89c6cf4a40c3844c4beb1771c512bc09dc970ad7..pull/582247/head))
Merge: [`4b47c5a2e1fa7bf892d56b795bcdecae4130fcb1`](https://github.com/NixOS/nixpkgs/commit/4b47c5a2e1fa7bf892d56b795bcdecae4130fcb1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41588020477/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rjvdmhay6yql36w9nggi3mlaml51sl83-python3.14-redis-om-1.2.0-dist \
  /nix/store/wmz1xwhbc21wvh0wbg8ckmrzhh4yg1aj-python3.14-redisvl-0.30.0-dist \
  /nix/store/358kdpsdp9sqshc387p4djgvsjlq1ayw-python3.13-redisvl-0.30.0 \
  /nix/store/lcbqm6pjcbh7kqbwxywf7y7f25jpz0bn-python3.13-redisvl-0.30.0-dist \
  /nix/store/ll7dhkw9p1h8023dwhxx8snp2v641kfs-python3.13-redis-om-1.2.0-dist \
  /nix/store/jayj5p00rwpc952pr30s8dzfa88d7507-python3.14-redis-om-1.2.0 \
  /nix/store/zqdsfkbxcrxv208gyzws610c3qcb27ai-python3.14-gptcache-0.1.44-dist \
  /nix/store/rl6f8f7acvr2khyw7nwjvbb856mkvn4r-python3.13-redis-om-1.2.0 \
  /nix/store/7s0f1smwkd7mc6l96sshc1m9kw1qr8vs-python3.14-litellm-1.106.6 \
  /nix/store/hlnywbvlzm3zq59ikfpc662razn1hwa6-python3.14-gptcache-0.1.44 \
  /nix/store/qpj2p7pv407m1x7lmv2k40yrjahz1jiv-python3.14-litellm-1.106.6-dist \
  /nix/store/6xv409hhwxx24ka1rvq81xgm4y7igmja-python3.13-gptcache-0.1.44 \
  /nix/store/0caf6r4mv88s580qzdaw726hp36jagqp-python3.13-gptcache-0.1.44-dist \
  /nix/store/cyccj8hzja3yibvkpdxwi09disbr1c76-python3.14-redisvl-0.30.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wxnx1xygjj8p04dqz1mdvwqf5rrbxsfh-python3.14-gptcache-0.1.44 \
  /nix/store/mmi9lslbwrcj217sxbg2pbbd44p2z1hy-python3.13-redis-om-1.2.0-dist \
  /nix/store/afi1dgbly9dr2rxa40m0prz2gvjmlilw-python3.14-litellm-1.106.6 \
  /nix/store/531my9ywi33mq6632vqnlgrvd84z88x6-python3.14-litellm-1.106.6-dist \
  /nix/store/khhp8d5fi6w0kl425rkw8a83fiw73jfv-python3.14-gptcache-0.1.44-dist \
  /nix/store/7izqpn7q0za23wgvbyzcyfcprs3j4wn1-python3.14-redisvl-0.30.0-dist \
  /nix/store/p7xsj6wqa731mwzsd87gjzwyx8cxfih6-python3.13-redisvl-0.30.0 \
  /nix/store/baw5amfrbppvmmgnhxl8208qapd8nh1p-python3.13-gptcache-0.1.44 \
  /nix/store/zi5l06c1jc1ns7mcjds22wbq7x9s2kwy-python3.14-redis-om-1.2.0-dist \
  /nix/store/hdly9nvi90xk83i073h8msdxmizhlxvb-python3.13-gptcache-0.1.44-dist \
  /nix/store/dhnxqr2rllrh2pa4h1nhc5pzw2797nil-python3.13-redisvl-0.30.0-dist \
  /nix/store/4c0x6wgwjxd6c6pv322v7gkxawjw9vxz-python3.14-redis-om-1.2.0 \
  /nix/store/2n3ch0mf50c38a4dm43xdvkmvxgwh4gz-python3.13-redis-om-1.2.0 \
  /nix/store/fpl0kipnsa6ph66z8ck5bxgwbhs1y3bl-python3.14-redisvl-0.30.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yz9321w3r0r0814kwnd0m4z46ayd0ywn-python3.13-redis-om-1.2.0 \
  /nix/store/xzc98m1myxx73ka21wvx1qw98b11iaxf-python3.13-redisvl-0.30.0 \
  /nix/store/iy570dcdddnc9l08i4nrz2v0hyhsi44j-python3.14-gptcache-0.1.44 \
  /nix/store/k3sak6scazcm76lr9ff8ayln1f0k7dmq-python3.14-litellm-1.106.6-dist \
  /nix/store/5hifz642jswkn1gvj1qxmp0xsj6n9q92-python3.14-redis-om-1.2.0-dist \
  /nix/store/fwwhzjijwk40hl6jiyi2yb31214ymk4v-python3.13-redis-om-1.2.0-dist \
  /nix/store/kic7hr6mir283a48jhzyyfdr75nc2nz1-python3.14-redisvl-0.30.0 \
  /nix/store/lbl45hpgzllc477iyn1lb3imzplz2338-python3.14-redisvl-0.30.0-dist \
  /nix/store/kdmssb9a9da8h364h840vaja47cji0yb-python3.14-litellm-1.106.6 \
  /nix/store/7kb42f6ag5mq983sx45gb6lbfq3sza3s-python3.13-gptcache-0.1.44 \
  /nix/store/0zk26p0359k73jvwwi9d42vyhi06yq4i-python3.13-redisvl-0.30.0-dist \
  /nix/store/da52a3f17alz4m75v3n7any2z29380g7-python3.14-redis-om-1.2.0 \
  /nix/store/9jacvp4dqy45yc0n3s6gc4n5nxvfjg1k-python3.14-gptcache-0.1.44-dist \
  /nix/store/zzhfmqapnq2rh7axdwrmfnhsay2qy1sb-python3.13-gptcache-0.1.44-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.redis-om
- python313Packages.redisvl
- python313Packages.gptcache
- python314Packages.redis-om
- python314Packages.redisvl
- python314Packages.gptcache
- litellm

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.redis-om
- python313Packages.redisvl
- python313Packages.gptcache
- python314Packages.redis-om
- python314Packages.redisvl
- python314Packages.gptcache
- litellm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- litellm
- python313Packages.gptcache
- python313Packages.redis-om
- python313Packages.redisvl
- python314Packages.gptcache
- python314Packages.redis-om
- python314Packages.redisvl
