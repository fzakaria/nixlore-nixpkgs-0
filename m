From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plyfile: 1.1.4 -> 1.1.5
Date: Fri, 30 Oct 2026 22:37:03 +0000
Message-ID: <548835.c6534966820@nixpkgs.nixlore.dev>
In-Reply-To: <548835@nixpkgs.nixlore.dev>
References: <548835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548835#issuecomment-6534966820
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 548835`
Commit: [`5290ec24e36b6b0f7a46e95057350858b912c20d`](https://github.com/NixOS/nixpkgs/commit/5290ec24e36b6b0f7a46e95057350858b912c20d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5290ec24e36b6b0f7a46e95057350858b912c20d..pull/548835/head))
Merge: [`ac211c8fcfc9b32e4c2ecb82857076159c24ee7c`](https://github.com/NixOS/nixpkgs/commit/ac211c8fcfc9b32e4c2ecb82857076159c24ee7c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41129961231/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fd5kxhl76qz20rw4pv4n6v8hbzax95kz-python3.13-viser-1.1.1 \
  /nix/store/f07v5l78b7f3v0il4lfmxlh31dfqzp20-python3.14-py3dtiles-12.1.1 \
  /nix/store/d35v3l35w4xizvx9brm08fvbxsq78zvh-python3.14-viser-1.1.1-dist \
  /nix/store/yk1qgjbqq7vr7mg52k5iadp7cns9pwip-python3.14-plyfile-1.1.5-dist \
  /nix/store/sn8hahg6342iamy70rkp6fsf5q858p9l-python3.13-py3dtiles-12.1.1 \
  /nix/store/qf16kqqp6qfsrc0rwyj3kan236bqnhnb-python3.14-viser-1.1.1 \
  /nix/store/fdnw0nhs92kjjg4w9p9r0nb51zwr2xhf-python3.14-py3dtiles-12.1.1-dist \
  /nix/store/na8lnxhy54npkfk61m2v7pdk9a5kkwk5-python3.13-plyfile-1.1.5 \
  /nix/store/sv5vklmv6w79hjsiah1gibr1v53cgmj7-python3.13-viser-1.1.1-dist \
  /nix/store/9cnsn781sswc2ryql40dzi6r3001fjpr-python3.14-py3dtiles-12.1.1-dist \
  /nix/store/llj9mh1prwlnamlmz1z810x0gnnilfgl-python3.14-plyfile-1.1.5 \
  /nix/store/kvvcc3adwxws0gpd88pbfqrb4i25v4hc-python3.13-plyfile-1.1.5-dist \
  /nix/store/hnkjc1hv880p4aykjh09ii6m2lbnl4rl-python3.14-py3dtiles-12.1.1 \
  /nix/store/kzi3rav4hdvrc9987cnrscfny694klag-python3.13-py3dtiles-12.1.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/95daj07x6qbg98d33p70cjp5xrvib492-python3.13-plyfile-1.1.5-dist \
  /nix/store/6vjxiph9xixvkmpf9pnvm4w24jg6b1vn-python3.13-py3dtiles-12.1.1 \
  /nix/store/dl10p6dbxpxvxmnnaj91b245ql8v1441-python3.14-plyfile-1.1.5 \
  /nix/store/2m488gmghm1i1jd8acbgnajxvdrmhx1g-python3.14-viser-1.1.1-dist \
  /nix/store/r6yi9mg2h1s6i89l4cpdls7m7gk5mkhm-python3.14-py3dtiles-12.1.1-dist \
  /nix/store/sgg4n6hiz20jdwnb6isqfgxxzl27a3rx-python3.14-plyfile-1.1.5-dist \
  /nix/store/9cdgn0wr7psxslyq8484fbjaglnm3ix7-python3.14-py3dtiles-12.1.1 \
  /nix/store/aix3k792znz3swyrrj25xinqp53pwcjx-python3.13-viser-1.1.1 \
  /nix/store/q0wk069jvpfwxaq75aysff6bj928f4fv-python3.13-viser-1.1.1-dist \
  /nix/store/a248rd17iyc690h24mx278s76d7qz0kq-python3.14-py3dtiles-12.1.1-dist \
  /nix/store/9j5dhy53yn111018z2mgq9k1f2lnljyb-python3.14-py3dtiles-12.1.1 \
  /nix/store/ssfi8rq9xijdw0nj9w1gnhfd33847mz5-python3.14-viser-1.1.1 \
  /nix/store/jyk3b1n29440mlk3239d8844lpsm1pja-python3.13-plyfile-1.1.5 \
  /nix/store/cv7avva99a7iqi3zir31rsyjm07pcr1p-python3.13-py3dtiles-12.1.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ncqllj1ws2ya6sd2z8xanl98j7p6vacw-python3.13-viser-1.1.1 \
  /nix/store/3k308s1lwkk1754557mlzr9zzr3903v4-python3.13-plyfile-1.1.5-dist \
  /nix/store/lnmzxbpdagn6fm5c7ig1cbkxv6xxpz1b-python3.13-viser-1.1.1-dist \
  /nix/store/ywibbhsycy1fxgzvgz9m0bvkqhcf2m22-python3.13-plyfile-1.1.5 \
  /nix/store/9flvmd9dil2apgy3f3bfy153crnq9ywg-python3.14-viser-1.1.1 \
  /nix/store/1aaby1qm7llb6jji46w6x3vjcz84ckci-python3.14-plyfile-1.1.5 \
  /nix/store/c1zai2m9kaapyx8cq937ls7z5yvlqhxb-python3.14-plyfile-1.1.5-dist \
  /nix/store/9hmhpbybrkgi6fsdlcklpl23y8jgzk32-python3.14-viser-1.1.1-dist
```
---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tests.config-nix-unit

  :white_check_mark: 7 packages built:

- python313Packages.plyfile
- python313Packages.viser
- python314Packages.plyfile
- python313Packages.py3dtiles
- py3dtiles
- python314Packages.py3dtiles
- python314Packages.viser

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tests.config-nix-unit

  :white_check_mark: 7 packages built:

- python313Packages.plyfile
- python313Packages.viser
- python314Packages.plyfile
- python313Packages.py3dtiles
- python314Packages.py3dtiles
- py3dtiles
- python314Packages.viser

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tests.config-nix-unit

  :white_check_mark: 4 packages built:

- python313Packages.plyfile
- python313Packages.viser
- python314Packages.plyfile
- python314Packages.viser
