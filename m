From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.json-repair: 0.64.1 -> 0.64.2
Date: Fri, 30 Oct 2026 15:11:54 +0000
Message-ID: <575124.c6526131260@nixpkgs.nixlore.dev>
In-Reply-To: <575124@nixpkgs.nixlore.dev>
References: <575124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575124#issuecomment-6526131260
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575124`
Commit: [`452cc3e251d9df97e6d5adbf527bf378f657ded3`](https://github.com/NixOS/nixpkgs/commit/452cc3e251d9df97e6d5adbf527bf378f657ded3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/452cc3e251d9df97e6d5adbf527bf378f657ded3..pull/575124/head))
Merge: [`c189e438907972844d4a967d09d2de3a07af5cba`](https://github.com/NixOS/nixpkgs/commit/c189e438907972844d4a967d09d2de3a07af5cba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41076429822/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/83hjwlq0hsjs1vwp5blbksyjgq86l708-python3.13-json-repair-0.64.2-dist \
  /nix/store/qb1ns9k6hin43x3gv31cz047zdjf6y74-python3.14-dspy-3.2.1 \
  /nix/store/9v2b35mxb5lvlp3bksf74mhf183ff62b-python3.14-json-repair-0.64.2-dist \
  /nix/store/ajwzy484ca2gpf50z5v8i910qmhpiijz-python3.13-fnllm-0.4.1-dist \
  /nix/store/y38d2cm0qbm4qnr8w2xqdkxhcwbr38mh-python3.13-pydantic-ai-harness-2.54.0-dist \
  /nix/store/k4bwgf09l3n9z9aqrf32c9ffhs9jp2nc-python3.14-fnllm-0.4.1 \
  /nix/store/qna7maca149nnwp6pbm2m0ihk5gk71p1-python3.14-pydantic-ai-harness-2.54.0 \
  /nix/store/5ndcf46rhrjvnbmkf8jcjfbwdp6sys32-python3.14-json-repair-0.64.2-dist \
  /nix/store/j664xalkl9qk5rhijdgd6dhyarjbzzlc-python3.14-fnllm-0.4.1-dist \
  /nix/store/3qdwggirwzjjhq8jnwc9nv2k4s65w03b-python3.13-pydantic-ai-harness-2.54.0 \
  /nix/store/xhjaw05bcnl9xpblbpaa7sm5kwwfr13m-python3.14-json-repair-0.64.2 \
  /nix/store/1hb2v07sbj1vy67g945gajs298r35b8n-python3.13-json-repair-0.64.2 \
  /nix/store/manimwyz6983y8jdz3yi903wixyl099l-python3.13-dspy-3.2.1-dist \
  /nix/store/gi51npvlz0dn2m5325sqfs14dgk9rw2m-python3.14-dspy-3.2.1-dist \
  /nix/store/8g919g1rhf0z6g4zsy2vnj0j7ljzdw5l-python3.14-json-repair-0.64.2 \
  /nix/store/frjmdfqwvslpnv00mqmzjp97sk8ip3d8-python3.13-fnllm-0.4.1 \
  /nix/store/ynyc0llkg7a4cdwyz2ig4zs8y5xswifb-python3.14-pydantic-ai-harness-2.54.0-dist \
  /nix/store/wylk37q76vk6i161naihm9r2if2n1pds-python3.13-dspy-3.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3m7mw3sn8kk58n72wa018nh8z1kg8vyk-python3.13-json-repair-0.64.2-dist \
  /nix/store/5hm17p21xw4n7zzd774sbm92xdnjhks8-python3.14-json-repair-0.64.2-dist \
  /nix/store/ssxg56wyq51i6fc0ppyvgrhax9xn1hgc-python3.14-pydantic-ai-harness-2.54.0 \
  /nix/store/w04gcj895d0x41jmxsqc69sc4znyac51-python3.14-json-repair-0.64.2-dist \
  /nix/store/3ldl20qnlxbmdwip2iwmdp6xc74yh5a1-python3.13-pydantic-ai-harness-2.54.0-dist \
  /nix/store/m61cvmvskafiwpd52chjwrfw8yks2dsw-python3.13-pydantic-ai-harness-2.54.0 \
  /nix/store/9hry8y4v9nvdwv4y2w8k2da3fjsjy2mw-python3.14-json-repair-0.64.2 \
  /nix/store/f921s0syyr9q9vlwr7lsq98y10xy71dp-python3.14-fnllm-0.4.1-dist \
  /nix/store/h5sqm6kblr5xafmz4xaw4sjlpamr1vn6-python3.14-dspy-3.2.1-dist \
  /nix/store/8mhr88a2hl39k0kcamjviq4m3ygvdh15-python3.14-pydantic-ai-harness-2.54.0-dist \
  /nix/store/7x7vn8v0wmyzn27ba3fxnd4fqb88wdf8-python3.13-dspy-3.2.1-dist \
  /nix/store/6smwsa4blrzhzqhg9hxyacnxajx0n7f0-python3.14-fnllm-0.4.1 \
  /nix/store/pcaaqdfgrkyk95jv3bjas0zgxpc2g335-python3.13-fnllm-0.4.1-dist \
  /nix/store/gp9ad54idfzh6b51q68wbmd3zw9iz0bl-python3.14-json-repair-0.64.2 \
  /nix/store/xvrqhvnqx16wvi6b27as1334nx4silj9-python3.14-dspy-3.2.1 \
  /nix/store/f0fh5p3g5q13nz75rhvgiamch34jrszx-python3.13-dspy-3.2.1 \
  /nix/store/clsx8mh12zd9nfxlawdv2n7mw6fl6d2k-python3.13-fnllm-0.4.1 \
  /nix/store/3vk3y1qishz5ljrlblhbg408vipl3bkb-python3.13-json-repair-0.64.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ccyjfcg5j2z2n0w0n9j0g0ccdlr5qwdh-python3.13-pydantic-ai-harness-2.54.0-dist \
  /nix/store/gs1m5inpw6yrskfrk0p23dgfaaj0aaqg-python3.13-fnllm-0.4.1-dist \
  /nix/store/grm8wxkc79q023wj83y2hcrk2py5n02i-python3.13-fnllm-0.4.1 \
  /nix/store/2bbd65jmbrf9cyp5n9cl933p0brnpag9-python3.13-dspy-3.2.1-dist \
  /nix/store/325v64xvdsbmvil7k838n09s2z0ryjww-python3.14-json-repair-0.64.2-dist \
  /nix/store/2l8da8vzgdirm81bnlmkwmfq3410r5qj-python3.13-pydantic-ai-harness-2.54.0 \
  /nix/store/hk00mwx3gfkrnm354h550vacaacs5f6f-python3.14-pydantic-ai-harness-2.54.0-dist \
  /nix/store/myk8qq0y995g02aj2hfmssy9vcqsyfc9-python3.14-fnllm-0.4.1 \
  /nix/store/50f2k7yj0d9cyax1kjfqn7829lxk9am3-python3.14-json-repair-0.64.2 \
  /nix/store/z59sjqy5yk68rp9q0szklyrfqbh28dsq-python3.14-fnllm-0.4.1-dist \
  /nix/store/6f466kq68vv6zjr52xr721hfap6q08bq-python3.14-json-repair-0.64.2-dist \
  /nix/store/5bvryrv6bpm78mv56jc7xv5flnff2bp5-python3.13-dspy-3.2.1 \
  /nix/store/vvchsdx15j0cai8dhz1dwfwyajmah9hb-python3.14-pydantic-ai-harness-2.54.0 \
  /nix/store/908rmi5d31jam6spdh7mw4hsanywga2s-python3.13-json-repair-0.64.2 \
  /nix/store/wd41zz3pv7y7hwvi9nc0wy0davjq6ydj-python3.14-json-repair-0.64.2 \
  /nix/store/lwyslkhwpmsrk4xiprfry2mskk21mylv-python3.13-json-repair-0.64.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- json-repair
- python313Packages.json-repair
- python313Packages.pydantic-ai-harness
- python313Packages.dspy
- python313Packages.fnllm
- python314Packages.json-repair
- python314Packages.dspy
- python314Packages.pydantic-ai-harness
- python314Packages.fnllm

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- json-repair
- python313Packages.json-repair
- python313Packages.pydantic-ai-harness
- python313Packages.dspy
- python314Packages.dspy
- python314Packages.json-repair
- python314Packages.pydantic-ai-harness
- python313Packages.fnllm
- python314Packages.fnllm

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python314Packages.dspy

  :white_check_mark: 8 packages built:

- json-repair
- python313Packages.dspy
- python313Packages.fnllm
- python313Packages.json-repair
- python313Packages.pydantic-ai-harness
- python314Packages.fnllm
- python314Packages.json-repair
- python314Packages.pydantic-ai-harness
