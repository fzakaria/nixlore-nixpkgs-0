From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 50.0.0 -> 50.0.1
Date: Sat, 07 Nov 2026 07:06:08 +0000
Message-ID: <584287.c6703718013@nixpkgs.nixlore.dev>
In-Reply-To: <584287@nixpkgs.nixlore.dev>
References: <584287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584287#issuecomment-6703718013
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584287`
Commit: [`f7b102723b735294c695dbbd79d025dbe39e8521`](https://github.com/NixOS/nixpkgs/commit/f7b102723b735294c695dbbd79d025dbe39e8521) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7b102723b735294c695dbbd79d025dbe39e8521..pull/584287/head))
Merge: [`24f501bc174282b8adb66415e793cf3f9da65fcf`](https://github.com/NixOS/nixpkgs/commit/24f501bc174282b8adb66415e793cf3f9da65fcf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348357752/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g31yyahhvqcjaga0v7m1dwd207l835q4-python3.14-itkwasm-downsample-wasi-2.0.2 \
  /nix/store/wgn5jlzgi8fzhhlmiamk3h1zaikbyjd9-python3.13-ngff-zarr-0.43.0 \
  /nix/store/f3aw4fr5lsrwg1mp5645j0xwf3kcnjwn-python3.14-ngff-zarr-0.43.0 \
  /nix/store/hdg08v70xsldhn9ssnvdszgziim6annq-python3.13-itkwasm-image-io-wasi-1.6.1 \
  /nix/store/k78gis7b5ch7z6zi5cjhwji074ybd7s1-python3.13-itkwasm-downsample-2.0.2 \
  /nix/store/q4078wv15hjnaccidsl60vxivs5vk76n-python3.14-wasmtime-50.0.1 \
  /nix/store/rgifpslbd9wq15dg0m5gzj2h79wpvf1f-python3.14-itkwasm-image-io-1.6.1-dist \
  /nix/store/klv4b7277alr0xbfsax5swzxajg7flg3-python3.13-itkwasm-downsample-wasi-2.0.2 \
  /nix/store/ll3l0xvcx9adlq7nggdx0kbfq6dd7ijy-python3.14-itkwasm-downsample-2.0.2 \
  /nix/store/18kzkdffqjggz4m7rg27hw89j127avds-python3.14-itkwasm-image-io-wasi-1.6.1 \
  /nix/store/bszparl0d6xaxh3favdx08givh8mqk1w-python3.13-wasmtime-50.0.1-dist \
  /nix/store/f44fb7lgdaw9nw61vxh54nkxhqlz56hb-wasmtime-50.0.1 \
  /nix/store/gi6xbisbak89qdd4yqpbkv7gf24iy58q-python3.14-wasmtime-50.0.1-dist \
  /nix/store/kjks9jk04j5nx4ppbcdnhay1kmwwfx4q-wasmtime-50.0.1-dev \
  /nix/store/b3pdxg7wjs9ww6gx9x9w5fh5yli707pg-python3.13-itkwasm-image-io-emscripten-1.6.1-dist \
  /nix/store/h586l9zdm53a5aj88jfcsqrdbxy9frpx-python3.14-itkwasm-image-io-1.6.1 \
  /nix/store/q5abh70spw1sgyzjrfyiyd73yrpavc39-python3.13-itkwasm-downsample-emscripten-2.0.2 \
  /nix/store/7d0px9dhbwyimwgg17d77bfrx7m1a9j9-python3.14-itkwasm-image-io-wasi-1.6.1-dist \
  /nix/store/ijai6y48n0j32b2dv38pbnpmzjbfv7my-python3.13-wasmtime-50.0.1 \
  /nix/store/7rzpr3qwv4pjb9dnpfch8wq48is70s19-python3.14-itkwasm-downsample-2.0.2-dist \
  /nix/store/xs06xq1iqxz6axbl7i1q3daz6i1cq16k-python3.14-itkwasm-downsample-wasi-2.0.2-dist \
  /nix/store/x6m90rdpyg3wixn3iw9gs7z29gmq4lf2-python3.13-ngff-zarr-0.43.0-dist \
  /nix/store/mq5fdv9xm13jgn6svrsfr2jcrx6rf0mq-python3.14-itkwasm-image-io-emscripten-1.6.1 \
  /nix/store/6g84z6vzj61zlz6mh882w5yy7wgvxqad-python3.13-multiscale-spatial-image-2.1.0 \
  /nix/store/g69qib44ql87dh3s4glvzka84nk1cdrl-python3.13-itkwasm-downsample-emscripten-2.0.2-dist \
  /nix/store/sw5rmsx58k2i8gd1xdhq6y9bzmldqck9-python3.13-itkwasm-downsample-2.0.2-dist \
  /nix/store/7wxc1a9jl2abf8iq4l0j4fs0svpqzvrl-python3.13-itkwasm-1.0b201 \
  /nix/store/jrvb708sx237gqzgwkhahdaxn31x4jh5-python3.14-itkwasm-1.0b201-dist \
  /nix/store/kjw4n426825gcwhmkc2fvfwf00wprpmr-python3.13-itkwasm-image-io-wasi-1.6.1-dist \
  /nix/store/48hg41684y54kpz3zpdiri10zy4az888-python3.14-itkwasm-downsample-emscripten-2.0.2 \
  /nix/store/70dal4vac7sz70hyzbdw6bgaxrvy4gz8-python3.13-itkwasm-image-io-emscripten-1.6.1 \
  /nix/store/v3qfylpszlrbikdjqq7dc4nm2jfs2f75-python3.13-itkwasm-image-io-1.6.1-dist \
  /nix/store/8dhsp5f6rwk3jv4dk6ljhr1r0xl7flaz-python3.13-itkwasm-downsample-wasi-2.0.2-dist \
  /nix/store/dx0w7imj7j8a12had6x73r4yalk1nirf-python3.13-itkwasm-image-io-1.6.1 \
  /nix/store/kh9vs2pc7wc3hlp7clx7038px5jisyqj-python3.14-itkwasm-1.0b201 \
  /nix/store/nlw2l4v3xvmbzi69nih2h5z9ciy8i48s-wasmtime-50.0.1-lib \
  /nix/store/c24wif3svlazw6qingnimj6al4cg234w-python3.14-multiscale-spatial-image-2.1.0 \
  /nix/store/28szn2pj8lcr7byl391bbksb0h8vg7a7-python3.13-multiscale-spatial-image-2.1.0-dist \
  /nix/store/6jlb16ls3h4jz4b45vrghmclwzbxpamx-python3.14-ngff-zarr-0.43.0-dist \
  /nix/store/xqrds3nmgz87hdv5phcwj1cd4lw2kq87-python3.14-itkwasm-downsample-emscripten-2.0.2-dist \
  /nix/store/6clcxiwpsb75kccvgg52kmk7pi3plv50-python3.13-itkwasm-1.0b201-dist \
  /nix/store/5clv7yk0vdwm55mqhdyrpgdakwrw6a3f-python3.14-multiscale-spatial-image-2.1.0-dist \
  /nix/store/pskm6krv984b7dnkgj8lhd7axpj32zyx-python3.14-itkwasm-image-io-emscripten-1.6.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s8m8xczwkcjayj9crdxakxv28s05m3r8-wasmtime-50.0.1 \
  /nix/store/zcai4p3kdan386a3crlwg1j9vi6dddfx-python3.14-itkwasm-image-io-emscripten-1.6.1-dist \
  /nix/store/14rh8bj62gxf9vqzrdh6cfshd1z5l3h3-python3.14-itkwasm-downsample-2.0.2 \
  /nix/store/vwfc454hrlv47p72yaadwmaaqvif9qjx-python3.14-itkwasm-image-io-wasi-1.6.1-dist \
  /nix/store/dw411hrv7lx2a26c111sxksl45qkr1pd-python3.14-itkwasm-image-io-wasi-1.6.1 \
  /nix/store/g3siqqhn27idj0q2vrsgcrw2pyccgrq5-python3.14-itkwasm-downsample-emscripten-2.0.2-dist \
  /nix/store/zps9f54rx5jkvrjl9wwirn9gdczmcyyl-python3.14-wasmtime-50.0.1-dist \
  /nix/store/wbsyzrjniagkpa58xn4ysmy619nrcp21-python3.13-itkwasm-downsample-2.0.2 \
  /nix/store/c2sphc6xymy5190svlfqamrwgbkwmlqz-python3.14-itkwasm-1.0b201 \
  /nix/store/6k4ihbcgj9vqijpqhn8i0dpq8da4q9im-python3.13-itkwasm-downsample-emscripten-2.0.2-dist \
  /nix/store/mzvrkalw5qpdsf0vdcdfyvmn7gg3757b-python3.13-itkwasm-image-io-1.6.1 \
  /nix/store/5hm6q53dsijaqa9srxngjlxwbrqw3blg-python3.14-wasmtime-50.0.1 \
  /nix/store/ckm5sdqjc5p1rgiphl06gg4wznzk3xwq-wasmtime-50.0.1-lib \
  /nix/store/kyy9qg69n6hg32ksgc0wnzz24j2bxvsl-python3.14-itkwasm-1.0b201-dist \
  /nix/store/iqpwm0c4w5370bqbwylni2nqmzd9vlh9-python3.13-itkwasm-downsample-wasi-2.0.2 \
  /nix/store/54zsxhrb693yf0nq0mnhf6mqp0cagnn9-python3.13-itkwasm-1.0b201 \
  /nix/store/pz8gqvz219mb9fza9kpkb9xbqqanld2a-python3.13-itkwasm-1.0b201-dist \
  /nix/store/87xqpg3y7alfrw4j225j34fz24445ck2-python3.14-itkwasm-downsample-wasi-2.0.2 \
  /nix/store/dzs2a5a8hxrb8f6pxysdd31fpnmkxplc-python3.13-itkwasm-image-io-emscripten-1.6.1 \
  /nix/store/zs72pav6rh7pbmc779ysq5rkz8icfyc5-python3.14-itkwasm-image-io-emscripten-1.6.1 \
  /nix/store/d8clb5nk1jpxx9z9imafmcxywlwn99d9-python3.13-itkwasm-image-io-wasi-1.6.1 \
  /nix/store/v2iax3cryc722scm3zg01al5hivcwhi6-python3.14-itkwasm-downsample-2.0.2-dist \
  /nix/store/armiqmjvy91697vkwkaqbprx1pgqqy4b-python3.13-itkwasm-image-io-wasi-1.6.1-dist \
  /nix/store/xj7jl748nrsg4z7x4lbqvlnppsi0v2iv-python3.13-wasmtime-50.0.1-dist \
  /nix/store/zjazr2xkgkj176kiln67i98v5id89xg3-python3.13-itkwasm-downsample-wasi-2.0.2-dist \
  /nix/store/18f2s5rlj293y1jr5d4yckfxyi9lgg3s-python3.13-itkwasm-downsample-2.0.2-dist \
  /nix/store/ngsn41s5swyi2qhclywpg9xcq5c3jsn1-python3.14-itkwasm-downsample-emscripten-2.0.2 \
  /nix/store/gidzmbcbh9hgw289sb75x59620wh7z9v-python3.13-wasmtime-50.0.1 \
  /nix/store/wgjlmjrnk9634imqlrsqqlrj1pdy108z-python3.14-itkwasm-downsample-wasi-2.0.2-dist \
  /nix/store/wfn8q6i20jm0lisd6ra75h4da419zgmj-python3.13-itkwasm-image-io-emscripten-1.6.1-dist \
  /nix/store/irqsnf0n55z1v5d4rbwiab36a1qrnya5-wasmtime-50.0.1-dev \
  /nix/store/mdd5qmk3pnzzqa0yfxsh2n9pym8j66lp-python3.14-itkwasm-image-io-1.6.1 \
  /nix/store/59vgvn2w9wjjmc3fhkxna3ckz9jdig2g-python3.14-itkwasm-image-io-1.6.1-dist \
  /nix/store/digqjymzrwj3qgy702dzyr4wfww8idv5-python3.13-itkwasm-image-io-1.6.1-dist \
  /nix/store/y8ishq3r52iiwvdxd2nydy0y6jzqg5c8-python3.13-itkwasm-downsample-emscripten-2.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/28fccw33lg7y1jskvxhpw92nzajl418c-wasmtime-50.0.1 \
  /nix/store/1lnwl1929sninw6n3drdf36q56wbwgyv-python3.14-itkwasm-image-io-1.6.1-dist \
  /nix/store/xxwqbjxk7s0s6n9hqkagfzyyw2lif54r-python3.13-itkwasm-downsample-wasi-2.0.2 \
  /nix/store/lgaqk17dm4pzxix0mafwm7rxq9g3h7rj-python3.13-itkwasm-image-io-emscripten-1.6.1-dist \
  /nix/store/7l41lxc23v220h2998y31z3b4j35y6lv-python3.14-itkwasm-image-io-1.6.1 \
  /nix/store/x5k22slsq7rr3h45b8js5j7zbb8kr0m1-python3.14-itkwasm-image-io-emscripten-1.6.1 \
  /nix/store/blifvcanjpy3dxhmkplg1n2i5pfgvfa3-python3.13-wasmtime-50.0.1-dist \
  /nix/store/wwhh9ihwdccdcsflwjfrkzv4niv8hbac-python3.14-wasmtime-50.0.1-dist \
  /nix/store/smzk1ha7rd710pvmryvh4nn7d12jmw2q-python3.14-itkwasm-1.0b201-dist \
  /nix/store/8ad1g63va9jxmyckrrkg1kcsmqilk3xs-python3.13-wasmtime-50.0.1 \
  /nix/store/zzhapl4n2zxjcvrvkvyb59wj0n4caxil-python3.13-itkwasm-image-io-1.6.1-dist \
  /nix/store/h9gwalvr1zfraws4ny7i4r5l78562z45-python3.13-itkwasm-image-io-emscripten-1.6.1 \
  /nix/store/nibw9f1c1lnjskw6kwkcz81iy9c6mldv-python3.14-itkwasm-downsample-wasi-2.0.2 \
  /nix/store/qwr5a4j1nj4r6sa72h1cip988j3wxp16-python3.13-itkwasm-image-io-1.6.1 \
  /nix/store/8wy5cmvfys6fly9frgl3q0faflrvqv64-wasmtime-50.0.1-dev \
  /nix/store/6jvmin8aw4q8d47hf8rp0lzwq8m18mrm-python3.13-itkwasm-image-io-wasi-1.6.1-dist \
  /nix/store/zldsfqarv66l97srb9lnzlkha26894rc-python3.14-itkwasm-downsample-emscripten-2.0.2 \
  /nix/store/mbh4xxgdzk5a5pjn1n479dhmkbz9pszw-python3.14-itkwasm-downsample-emscripten-2.0.2-dist \
  /nix/store/fgyx1hflfkvi15yh3zfb7mrcmpjp09zr-python3.13-itkwasm-downsample-wasi-2.0.2-dist \
  /nix/store/lx7vx47lf9287vm9cqn9ksp6j7clkzvy-python3.13-itkwasm-downsample-emscripten-2.0.2 \
  /nix/store/zapawy9k3blj6agqdbqd1hkhz1bgpfzq-python3.14-itkwasm-downsample-wasi-2.0.2-dist \
  /nix/store/ha34y8j98yyhla0v2nyxk0hl31j244y1-python3.14-wasmtime-50.0.1 \
  /nix/store/9lhj1w96xfflq5qdg843n9yzi5r5px24-python3.13-itkwasm-downsample-2.0.2 \
  /nix/store/m16rq6jszy26vh2ry29awipz53mvnz9d-python3.14-itkwasm-image-io-wasi-1.6.1-dist \
  /nix/store/xl5cmwxq1y3sx3yls3nhr3m69sna38xy-python3.13-itkwasm-1.0b201 \
  /nix/store/asrfsdcs48f8v1z28pggya7f0n8gc7hj-python3.14-itkwasm-downsample-2.0.2 \
  /nix/store/maldnmgawvcbjwand3mbym3k90a57f26-python3.13-itkwasm-image-io-wasi-1.6.1 \
  /nix/store/l05i17yhpkp26mz96r3bxrlmb44inp5r-python3.14-itkwasm-image-io-emscripten-1.6.1-dist \
  /nix/store/ixnz82p7dzaw7d5fbxqvwm6s14ldgy24-python3.14-itkwasm-downsample-2.0.2-dist \
  /nix/store/vaijzps74f32qawxdd3h48n63zm18ag8-wasmtime-50.0.1-lib \
  /nix/store/qcwjjsv799faqz81vgrsq8qcmvc7b6id-python3.14-itkwasm-1.0b201 \
  /nix/store/4kn43xzl9f5vh65s6z64yzfr6kjalvpw-python3.14-itkwasm-image-io-wasi-1.6.1 \
  /nix/store/f6bd5mmvq9l4yanss0mjh82yifp3d6yv-python3.13-itkwasm-downsample-emscripten-2.0.2-dist \
  /nix/store/rh11npql8dhny839sxxs98l3d7ci7w01-python3.13-itkwasm-downsample-2.0.2-dist \
  /nix/store/l1dza53za42n8sm5p0xkq5wv1zij4rm2-python3.13-itkwasm-1.0b201-dist
```
---
### `x86_64-linux`

  :white_check_mark: 21 packages built:

- python313Packages.itkwasm
- python313Packages.itkwasm-downsample-emscripten
- python313Packages.itkwasm-downsample-wasi
- python313Packages.itkwasm-image-io-emscripten
- python313Packages.itkwasm-downsample
- python313Packages.itkwasm-image-io-wasi
- python313Packages.itkwasm-image-io
- python313Packages.wasmtime
- python314Packages.itkwasm
- python314Packages.itkwasm-downsample
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-image-io
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-wasi
- python313Packages.ngff-zarr
- python314Packages.ngff-zarr
- python314Packages.wasmtime
- wasmtime
- python313Packages.multiscale-spatial-image
- python314Packages.multiscale-spatial-image

---
### `aarch64-linux`

  :white_check_mark: 17 packages built:

- python313Packages.itkwasm
- python313Packages.itkwasm-downsample-emscripten
- python313Packages.itkwasm-image-io
- python313Packages.itkwasm-image-io-emscripten
- python313Packages.itkwasm-image-io-wasi
- python313Packages.wasmtime
- python313Packages.itkwasm-downsample-wasi
- python313Packages.itkwasm-downsample
- python314Packages.itkwasm
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-image-io
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-wasi
- python314Packages.wasmtime
- wasmtime
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-downsample

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 17 packages built:

- python313Packages.itkwasm
- python313Packages.itkwasm-downsample
- python313Packages.itkwasm-downsample-emscripten
- python313Packages.itkwasm-downsample-wasi
- python313Packages.itkwasm-image-io
- python313Packages.itkwasm-image-io-emscripten
- python313Packages.itkwasm-image-io-wasi
- python313Packages.wasmtime
- python314Packages.itkwasm
- python314Packages.itkwasm-downsample
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-image-io
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-wasi
- python314Packages.wasmtime
- wasmtime
