From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zodbpickle: 4.5 -> 4.6
Date: Tue, 24 Nov 2026 07:26:42 +0000
Message-ID: <591936.c7124998680@nixpkgs.nixlore.dev>
In-Reply-To: <591936@nixpkgs.nixlore.dev>
References: <591936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591936#issuecomment-7124998680
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591936`
Commit: [`63c9b8fa4d9c49cf37a52f34d24d403380b78b4e`](https://github.com/NixOS/nixpkgs/commit/63c9b8fa4d9c49cf37a52f34d24d403380b78b4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63c9b8fa4d9c49cf37a52f34d24d403380b78b4e..pull/591936/head))
Merge: [`7396666ba5fce05cde48ddac434d24c129c068f0`](https://github.com/NixOS/nixpkgs/commit/7396666ba5fce05cde48ddac434d24c129c068f0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45346379147/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vr7kfak9z7w8s0xfb5y52akz158b4rb3-python3.14-zodb-6.3-dist \
  /nix/store/xfn25fs0sa81bi719ydlcks5fzqddkii-python3.13-zodb-6.3-dist \
  /nix/store/isa0paybyzwvk901cgsh2n4n44fv4kaz-vulnix-1.12.5-man \
  /nix/store/6qh6bcdjkaqx341sp897j4mx7q05vrl8-vulnix-1.12.5-dist \
  /nix/store/rk125zsm19mnhfvgl26lasvsn088dkll-python3.13-zodbpickle-4.6-dist \
  /nix/store/jrjphvvckxxk6bwgcxc21f5spgxbm3hz-python3.14-zodbpickle-4.6-dist \
  /nix/store/42x6amy7kcca707drfhshvlp1xxly917-python3.14-zope-copy-6.0 \
  /nix/store/2lngjls51rdz7d0qn534qa91wn6glsqk-python3.14-zodbpickle-4.6 \
  /nix/store/q4913vx26f2iy77nrrx82jipl8bx1ik8-sbomnix-1.10.0 \
  /nix/store/bvkxayzgfcngyv9xqrm4a70d6753f5h7-python3.13-zodb-6.3 \
  /nix/store/a9kqjhx6sdybz0rk6dj2hgvgz9zyar7s-python3.14-zope-copy-6.0-dist \
  /nix/store/k5pmyjhl1cww6i46jb9dnjya526pi3lv-vulnix-1.12.5-doc \
  /nix/store/as8cjg5ipq9jdjsxi43hq7gv0bn8gr6z-python3.13-zope-copy-6.0-dist \
  /nix/store/8kmf0gaydy5nmr8ix1k9758fjw8w7lb7-python3.14-zodb-6.3 \
  /nix/store/hza2icis05zg97h5yzfki6y7fgdp4yiv-vulnix-1.12.5 \
  /nix/store/5423msbka35qhdaczp24b12wvm08b74w-python3.13-zodbpickle-4.6 \
  /nix/store/mbq09a72ialqsxbih6c4vjgyk50a4xvd-sbomnix-1.10.0-dist \
  /nix/store/q8zb0wg0hm63yn2hwyz6dqc6dzjg873r-python3.13-zope-copy-6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nfkn8av85qnld1nbbihqza46dmlqphza-python3.14-zodb-6.3-dist \
  /nix/store/bmqlzghg1i4c8k84fpdb2bfgljcfkmaq-vulnix-1.12.5-man \
  /nix/store/fqsm0ilsn4ml6xsqppbk2gg7ffp7225w-python3.13-zodb-6.3 \
  /nix/store/cj7x3miyym1dqh3hyifg46mm4sg7sf6s-python3.14-zodb-6.3 \
  /nix/store/g7bkryv8fy7sggl6qi366g2rlx3gcw7g-python3.14-zodbpickle-4.6 \
  /nix/store/s9rwvafdry8h21f5pwxnyw7rv05cljlb-python3.13-zodbpickle-4.6-dist \
  /nix/store/4gwp7cb746d9g9f634q2isljnih4nlr9-sbomnix-1.10.0 \
  /nix/store/25jipqfs92x9m6al7f1l5plvkicy9wm4-vulnix-1.12.5 \
  /nix/store/95l37dlml6lzrrm0rx04lbxxmlcki5sg-sbomnix-1.10.0-dist \
  /nix/store/wj3b7f4q1ah8lvrxvqr6fdicdkn2bhsb-python3.14-zope-copy-6.0 \
  /nix/store/lhzs6c5aak2vw7xws6am7n8g4m1xajhr-python3.14-zope-copy-6.0-dist \
  /nix/store/x6pvk39fm8iiqkrc7ip6p0ajwkdnpry5-python3.13-zope-copy-6.0-dist \
  /nix/store/k44zhvdyq779s346p1r10xdx8h13753r-python3.14-zodbpickle-4.6-dist \
  /nix/store/h57j5dpr79pbvrqqdgfw5n5nhqq1vk2p-python3.13-zodb-6.3-dist \
  /nix/store/v3pw82qsya75hbr04qnw0flnl7rng2i6-python3.13-zodbpickle-4.6 \
  /nix/store/ngdjswjfg5hzp75wck3wd1w312rm9k39-vulnix-1.12.5-dist \
  /nix/store/7396xb8fbabk4vw0fq67sv9va4hbp83v-vulnix-1.12.5-doc \
  /nix/store/cbiqjwvg0xzz7nyydmyjv7nqrfx1yl07-python3.13-zope-copy-6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8pb1bimqhh773gdhvj9bvw55zfqh2k73-python3.13-zope-copy-6.0-dist \
  /nix/store/6k79qndrxrpx71b7cga8i3151fafj3z8-python3.13-zodbpickle-4.6-dist \
  /nix/store/jbp8xx5nsi5ks03ihcl4jc7j1wcv01x2-python3.14-zodbpickle-4.6 \
  /nix/store/77qm245896ssknvrj5k55avpbrkab08j-python3.14-zope-copy-6.0-dist \
  /nix/store/l1sz4hgllbrhjay2aa1lsm2jmc4qygq2-python3.13-zope-copy-6.0 \
  /nix/store/vc2s3pmz301dpy3dy7nn095wxj83ylqv-vulnix-1.12.5 \
  /nix/store/k2aq6qwwnxhr99gd9g3v5plsf40g1wwb-python3.13-zodb-6.3-dist \
  /nix/store/9whdfahlpxd4fqykl395nxrk3dqfrk42-python3.14-zodb-6.3 \
  /nix/store/aw4146ja601dsf7g9sm3k55c93yya5fw-python3.14-zodb-6.3-dist \
  /nix/store/nnxjkz68k9gp25y6racli4p2ziw3h25w-python3.14-zope-copy-6.0 \
  /nix/store/ggh04q41z2v8p1nhm7apdnkh90mmcai0-vulnix-1.12.5-doc \
  /nix/store/w6x321r3khs1i19hsb04n2rnpmkzmvvz-vulnix-1.12.5-dist \
  /nix/store/90wq8c5djh4gccirc2lshqhc2pw6x1d4-python3.13-zodbpickle-4.6 \
  /nix/store/iiyd2a235baj5q457cq49wwpypdwk0ic-python3.14-zodbpickle-4.6-dist \
  /nix/store/lvqjprlam8j45fb4kmm8qsg83zwb67s1-sbomnix-1.10.0-dist \
  /nix/store/nazxcdv6f9f54kpaj4ckm1q7vmqjn6wz-sbomnix-1.10.0 \
  /nix/store/4wkwwgkma7n6cii9wbz4s9pykbnlnr1a-python3.13-zodb-6.3 \
  /nix/store/sarf8yaph28rayl51s2qh3s2q55axgx6-vulnix-1.12.5-man
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.zodbpickle
- python313Packages.zope-copy
- python313Packages.zodb
- python314Packages.zodbpickle
- python314Packages.zodb
- python314Packages.zope-copy
- vulnix
- sbomnix

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.zodbpickle
- python313Packages.zodb
- python314Packages.zodbpickle
- python314Packages.zope-copy
- python313Packages.zope-copy
- python314Packages.zodb
- vulnix
- sbomnix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- python313Packages.zodb
- python313Packages.zodbpickle
- python313Packages.zope-copy
- python314Packages.zodb
- python314Packages.zodbpickle
- python314Packages.zope-copy
- sbomnix
- vulnix
