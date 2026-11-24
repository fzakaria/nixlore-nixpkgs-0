From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyglm: 2.8.3 -> 2.8.4
Date: Tue, 24 Nov 2026 20:54:57 +0000
Message-ID: <592650.c7144226650@nixpkgs.nixlore.dev>
In-Reply-To: <592650@nixpkgs.nixlore.dev>
References: <592650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592650#issuecomment-7144226650
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592650`
Commit: [`8ed7700b48e3fbd5bab0dc8370b066a4f6493e53`](https://github.com/NixOS/nixpkgs/commit/8ed7700b48e3fbd5bab0dc8370b066a4f6493e53) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ed7700b48e3fbd5bab0dc8370b066a4f6493e53..pull/592650/head))
Merge: [`de4ebfdeeb3a227e2968b2199deee878bc48426d`](https://github.com/NixOS/nixpkgs/commit/de4ebfdeeb3a227e2968b2199deee878bc48426d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45480724734/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4jps0sxnv0sn1gkzybivkdkgr7m8h91v-python3.14-manim-0.22.1 \
  /nix/store/zg5vfjrg5g15kva3m8vil86lia7m4c0w-python3.13-manimgl-1.7.2-dist \
  /nix/store/2im4wa8qmm4p4g64jam9qjvs99s0994m-python3.13-pyglm-2.8.4 \
  /nix/store/hj2rbr10acb71yna3livi881q2nmyaz0-python3.13-manim-0.22.1-dist \
  /nix/store/91x7x88q391900dlvshmyiavjkpjbq1g-git-sim-0.3.5 \
  /nix/store/bskadsh8dbimbg9y85q2ibxdjqrdnrlg-python3.14-manimgl-1.7.2-dist \
  /nix/store/0l1pam6wqxw7yalxldk8n4n9ab3m8kky-python3.14-pyglm-2.8.4 \
  /nix/store/i98za6lmbbxdp7j7r9hrkx1yp9pga9yq-python3.13-moderngl-window-3.1.1 \
  /nix/store/wb8cskqi3g1sa1dr3azb860klgygmxgp-python3.13-manim-0.22.1 \
  /nix/store/gzbiplv21qzp6f5w72ybl5rb75f7l3xq-git-sim-0.3.5-dist \
  /nix/store/38lfwbciy2s9id05my86mkc1p52p0bq1-python3.14-manim-slides-5.6.0 \
  /nix/store/sjxl0ziyqwh8y39c37zv46y2jfhna9a0-python3.14-manim-slides-5.6.0-dist \
  /nix/store/x82bgvb3rglcs1wh5lbkicr1qijs34pb-python3.14-manim-0.22.1 \
  /nix/store/699v8w8n8qvvg8pvlzz3ifr6a6jzl2aj-python3.14-manimgl-1.7.2 \
  /nix/store/26v5fvy6bk3j5sx7v2xyfgbk7d2dxlxy-python3.14-moderngl-window-3.1.1 \
  /nix/store/g9iy619m5d81q7xag6yyz0kh72w1i8d1-python3.13-pyglm-2.8.4-dist \
  /nix/store/b5j0z33dqcjmzn822xd6zfy6d5zj4d8w-python3.13-moderngl-window-3.1.1-dist \
  /nix/store/g133lz02zm2ncl65zw1m8k4rmy53f3fp-python3.14-moderngl-window-3.1.1-dist \
  /nix/store/lcdvcmiiy0wd9ps17hg8jhagirmcv3ps-python3.13-manimgl-1.7.2 \
  /nix/store/f5x9qnav081rli1p8yim3vxlq9vq7z5q-python3.14-manim-0.22.1-dist \
  /nix/store/kgcxk449fy9ifnzk1d3mfkn8gxn8xjsr-python3.14-pyglm-2.8.4-dist \
  /nix/store/gcwvj0idbiinp8k91sjw4pniz56xzk60-python3.14-manim-0.22.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s2rl81iv0fzgm7j4zbzqy6y3v1qvwd72-git-sim-0.3.5 \
  /nix/store/8z3ys6l99h5gjgm7h32pxq9hniihdbry-python3.14-manim-slides-5.6.0-dist \
  /nix/store/5c9r6fzi4bzah8nrzg18nkw120msfwsv-python3.14-moderngl-window-3.1.1 \
  /nix/store/gsgh49vk0p3n5r0fqf6932a28cg1nm2j-python3.14-pyglm-2.8.4-dist \
  /nix/store/bzi11vdqgnpmhq2gf72zdmccvyna7s8v-python3.14-manim-0.22.1-dist \
  /nix/store/zrqcrsbg728na9f0pizifbxvmjvyij7x-python3.14-pyglm-2.8.4 \
  /nix/store/fxd384ckdjym0nmxfkgyks4sbmm1vhf4-python3.14-manimgl-1.7.2 \
  /nix/store/4x1xzcdnq499yy33lxj7lczg74z7d8c7-python3.14-manim-0.22.1 \
  /nix/store/gabfxfksz66yrgcs0i16wzbmvd257bkq-python3.14-manim-0.22.1 \
  /nix/store/kj4sb7k56sm7f6kzrk3x2nw7b4qk11ki-python3.13-pyglm-2.8.4 \
  /nix/store/s6xndqap7mj51v1gndrwikdnlwjfyvw7-python3.13-moderngl-window-3.1.1 \
  /nix/store/hdb9vv9zz8rl747wwgbfv8fbgwbh25hw-python3.14-moderngl-window-3.1.1-dist \
  /nix/store/rnrx1k7sn59hsgcjqiis5750r78jjcb3-python3.13-manim-0.22.1-dist \
  /nix/store/grrw309xhcz87072j8gpc4mfl6kz4y9l-python3.14-manim-0.22.1-dist \
  /nix/store/2p7y7n7qb2s5hr2wj6axdvp126kjvp6l-python3.13-pyglm-2.8.4-dist \
  /nix/store/jdh5r6f7alvwnc546a9a7qn2ck28m0lk-git-sim-0.3.5-dist \
  /nix/store/zdgd7fs9dvdskwp5skn8s25wnv92gr6c-python3.14-manim-slides-5.6.0 \
  /nix/store/fx9gpmkakhvzjy77cixx4vyj03crbiyl-python3.13-manim-0.22.1 \
  /nix/store/dvfjvf0w3wa0hapcij9lpjwby4c740m1-python3.14-manimgl-1.7.2-dist \
  /nix/store/539f2zrnhsyc51grs21dm96rrlbz609m-python3.13-manimgl-1.7.2 \
  /nix/store/qv00y0n3qhbwpgnk325wnxlx81zf49d3-python3.13-moderngl-window-3.1.1-dist \
  /nix/store/ngk08gq0zakk85yd1y4f0qfxrfzssf65-python3.13-manimgl-1.7.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xlp02xd0lg7h0cwk56yrcz29g2pqadly-python3.14-manim-slides-5.6.0-dist \
  /nix/store/035s86apl6bsvc135h6wvsgg7kz6fjcq-python3.13-pyglm-2.8.4 \
  /nix/store/zgngb1x64xw2i4zs042hvblrig5iryxs-python3.14-manim-0.22.1 \
  /nix/store/pm4a23cial69rkkgwc1mb3ah5sa2al6x-python3.14-manim-0.22.1 \
  /nix/store/i770hqi5bmbzl469p0h5y6vk9bdmqm9c-python3.13-manimgl-1.7.2 \
  /nix/store/myhnjd3xr3n8yhyhrv05b11kmxgrbbaq-python3.13-manim-0.22.1-dist \
  /nix/store/dj231z9g68gsdpijys49b2iysdrn10nl-python3.14-moderngl-window-3.1.1-dist \
  /nix/store/v3859a1jjqm6d40paskfaca0xa5h7721-python3.14-manim-slides-5.6.0 \
  /nix/store/iqjjrqij4nnrp5z7r0ap7g7dmsjkbsb0-python3.14-moderngl-window-3.1.1 \
  /nix/store/hnrmg8cs9snz56dj13m2q2p0y25g6jx0-git-sim-0.3.5-dist \
  /nix/store/qlq3n2wh6cn1l8rvyr3ir1059mkzpj78-git-sim-0.3.5 \
  /nix/store/0cv6x09h1csgry4q4f3ck6538jd1ssjx-python3.13-manimgl-1.7.2-dist \
  /nix/store/0pv635q5v3f5b1g5v9r037jdf13hswg7-python3.13-pyglm-2.8.4-dist \
  /nix/store/2prqz79ww230yf2m7grbk06s6g58dagq-python3.14-manimgl-1.7.2 \
  /nix/store/r234jzfgz1nhjdp0pfp6arm8l3yakp1h-python3.13-moderngl-window-3.1.1-dist \
  /nix/store/1rn3wx9p5yxi6w47hr26mxqdar6x5mkl-python3.14-pyglm-2.8.4 \
  /nix/store/8wq98s483gxwbr26gsgvwhjyj30mmlkf-python3.13-moderngl-window-3.1.1 \
  /nix/store/3vxnr7q1dmnjl9w1bs55zyhh3anm2qml-python3.13-manim-0.22.1 \
  /nix/store/s9z6944wxkvj5mcsxw8apwijqz4k4p8z-python3.14-manim-0.22.1-dist \
  /nix/store/fp7s5k3kl0mw9qiq5r3jlffprvj3jnif-python3.14-manimgl-1.7.2-dist \
  /nix/store/mssaj14b3bp4ybm36aima9b7qy3bpkyf-python3.14-pyglm-2.8.4-dist \
  /nix/store/43nbrdj0ndx9z6q23din5cr6c0z9p6m5-python3.14-manim-0.22.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- manim
- git-sim
- manim-slides
- python313Packages.moderngl-window
- python313Packages.pyglm
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.moderngl-window
- python314Packages.pyglm
- python313Packages.manim
- python313Packages.manimgl

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- manim
- git-sim
- python313Packages.manim
- python313Packages.moderngl-window
- python313Packages.pyglm
- python314Packages.manim
- manim-slides
- python314Packages.moderngl-window
- python314Packages.pyglm
- python313Packages.manimgl
- python314Packages.manimgl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 11 packages built:

- git-sim
- manim
- manim-slides
- python313Packages.manim
- python313Packages.manimgl
- python313Packages.moderngl-window
- python313Packages.pyglm
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.moderngl-window
- python314Packages.pyglm
