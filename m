From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.petl: 1.7.29 -> 1.8.0
Date: Mon, 30 Nov 2026 03:13:49 +0000
Message-ID: <578678.c7267703209@nixpkgs.nixlore.dev>
In-Reply-To: <578678@nixpkgs.nixlore.dev>
References: <578678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578678#issuecomment-7267703209
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 578678`
Commit: [`7b64eeb347fc894df02916eeca26b9761a8db7ca`](https://github.com/NixOS/nixpkgs/commit/7b64eeb347fc894df02916eeca26b9761a8db7ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b64eeb347fc894df02916eeca26b9761a8db7ca..pull/578678/head))
Merge: [`734a4334e8923db582f289822a44451458f17919`](https://github.com/NixOS/nixpkgs/commit/734a4334e8923db582f289822a44451458f17919)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46330524409/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x39swxc8jmww74vvm4kqrdbi5b0gv4xw-python3.13-manifest-ml-0.1.9-dist \
  /nix/store/4n0gpwzqkmnfbvbczzxr5zhnra80h9nn-python3.14-fava-dashboards-2.0.2 \
  /nix/store/4jj64mwqf9jv0gfqnhp6dbzqpl8avykn-python3.14-phonemizer-3.4.0-dist \
  /nix/store/ghnm6vrwywxg8d7vbjys35gcy60md9c6-python3.14-frictionless-5.19.0-dist \
  /nix/store/rbann2l36z5rg1lgg8h5f8kyqgh5ws0c-python3.14-fava-investor-1.0.1 \
  /nix/store/m59gxyjhp5xs5d8hi6cg9m7myfdc2gk4-python3.13-manifest-ml-0.1.9 \
  /nix/store/y92i4sgmg7vqxgawvlpsapb2d48vqhyz-python3.13-daft-0.7.26 \
  /nix/store/bschn725vb1xyv69c5xm3k3r6snw1x1z-python3.13-beancount-periodic-0.2.1-dist \
  /nix/store/7ghy6k8gf9a9svdwqc64wxcsp68zlz97-python3.14-svgdigitizer-0.16.0 \
  /nix/store/gxmx9wdx67ysx2aqqw1nc9lsym45rzry-python3.13-csvw-3.7.0 \
  /nix/store/ajlvd0p1r15x9599s9yklkgih69pfw67-vectorcode-0.7.20-dist \
  /nix/store/dnxnb5v52cifln6sdf11wi30c5bx787r-python3.14-langchain-huggingface-1.2.3 \
  /nix/store/y2as0j80cklkfwa79gvkr2hac6lbr1qf-python3.14-llama-index-embeddings-huggingface-0.9.0-dist \
  /nix/store/hfq3yxl9i9bwxmwxy8d8j3z7ps3zx71c-python3.14-beangulp-0.2.0-dist \
  /nix/store/q9pjlbmsf35740608p59chx1qavbjfkg-python3.14-phonemizer-3.4.0 \
  /nix/store/x4571361d70amyzy964fl0i851wxrb1g-python3.14-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/5rsccdn8a2v0fizkdchs77vvbi4y6191-python3.13-fava-investor-1.0.1 \
  /nix/store/g915gxwjhqp1fv7b024hx7kb0i7jdl1x-python3.13-csvw-3.7.0-dist \
  /nix/store/60q0ilknc6f0qk6igf2qbrjk0sr38mcj-python3.14-fava-dashboards-2.0.2-dist \
  /nix/store/kdbn7mb5hr65m8rwsprp8iqwsndkyl6n-python3.13-kokoro-0-unstable-2025-06-16 \
  /nix/store/4qniglss09mrz0jrkphhx862jyd98q4m-python3.13-fava-portfolio-returns-2.4.0 \
  /nix/store/ginv3ggmqidrhwg0qm154wr20jhz445f-python3.14-daft-0.7.26 \
  /nix/store/4hiir13s3v5mmm32g2skwy50srnavcly-python3.14-segments-2.4.0 \
  /nix/store/k2i9j31c892lffbvb08pgsl36ysakz40-python3.13-llm-sentence-transformers-0.3.2 \
  /nix/store/589by0n2kz9pmna1652xk0q0vvha89db-python3.14-fava-1.30.16 \
  /nix/store/5dzjzx710gr6ghrd00ckx9gdp045gdjk-open-webui-0.13.4-dist \
  /nix/store/lamgr0rp0cq2m7di7f0rzhsz2cg8s16q-python3.13-petl-1.8.0-dist \
  /nix/store/snkxk542gk165vqbgd731jajicwrk9ym-python3.14-langchain-huggingface-1.2.3-dist \
  /nix/store/rvx7ag065n2wlb42arm254bgvxi3fl7v-python3.13-phonemizer-3.4.0 \
  /nix/store/nkldq1j6glpj9anppyv84yxp5m296q4s-python3.13-llama-index-embeddings-huggingface-0.9.0 \
  /nix/store/y3fw1njpsz7f1y80ay8kxzqscisrx7jd-python3.13-segments-2.4.0 \
  /nix/store/m4il524gmf47kyhqdriqv400di0v8qcr-python3.13-beangulp-0.2.0-dist \
  /nix/store/a5ya7lz9r7s96mvmakr02faqlck4gvzq-python3.13-pandera-0.33.1-dist \
  /nix/store/fbwwdw7zsmv994030rax4mpn5vr921yy-python3.13-daft-0.7.26-dist \
  /nix/store/lwqlnipav619j1rgf9rv460jbf9ld4b4-python3.14-fava-portfolio-returns-2.4.0-dist \
  /nix/store/6hmnrd6m0ha2i0qdcjd47rrrfdsm3xa6-python3.14-manifest-ml-0.1.9 \
  /nix/store/zdshskwr4p1imn9i4myrb299jqdxf7vw-python3.14-kokoro-0-unstable-2025-06-16 \
  /nix/store/h9756bz4z1rxn4jnv3rjw2i6fjcgnbd0-python3.13-fava-1.30.16 \
  /nix/store/hrb4z9axp8ndfxj5gp6a1rlw6hkbiyyx-python3.13-frictionless-5.19.0-dist \
  /nix/store/sygx3hllga91azi8jpdjnq6dwrhlkpfk-python3.14-misaki-0-unstable-2025-06-16-dist \
  /nix/store/vfpwrdx8crpk9hz3213kaj6463sxckww-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/pabf6h0dbips6rihby9ryh639hclrcf2-python3.13-llm-sentence-transformers-0.3.2-dist \
  /nix/store/ryd59dhd5zymjyqpxkds0g7q8j6yh89x-python3.14-csvw-3.7.0-dist \
  /nix/store/3m35jxf460pqlqmcp60ysrnyy6wz8pwb-aider-chat-help-0.86.1-dist \
  /nix/store/jzqqzbf4lhdandswmp6bwv1ixh0579yf-python3.13-svgdigitizer-0.16.0 \
  /nix/store/dmmj022dr9jdg2a08jxfl89nn9jpkja3-python3.13-fava-dashboards-2.0.2 \
  /nix/store/4c2hxqzz1nfp82nafg8sl6lyi3vw2jb2-python3.13-phonemizer-3.4.0-dist \
  /nix/store/yk0pp7ilyis28ywy035mhkidkcd5ka3r-python3.14-sentence-transformers-6.2.0-dist \
  /nix/store/phdr8r9m050gqbp87plf9b088sq72pax-python3.14-fava-investor-1.0.1-dist \
  /nix/store/65iscylb9knf860i50nn4zdd9nkm59rw-python3.13-langchain-huggingface-1.2.3-dist \
  /nix/store/p61qyk7i3agv79rn20jkj7ma6njn3z76-vimplugin-vectorcode.nvim-0.7.20 \
  /nix/store/2nflhbcr7vsc4vw2ln3na8z9447ry016-python3.13-langchain-huggingface-1.2.3 \
  /nix/store/k4x9lfh5rz67mhq1wcal2k97qrjjnbh6-python3.14-frictionless-5.19.0 \
  /nix/store/illn4xf36l5ssk9mb2k8xd5lmg82m1kq-python3.13-beangulp-0.2.0 \
  /nix/store/d850z49ls44pvrrvfxdk63h5fpcag21y-python3.13-fava-investor-1.0.1-dist \
  /nix/store/00xrx3l6y8s4bigigbvqbpfwhk7gd069-python3.13-llama-index-embeddings-huggingface-0.9.0-dist \
  /nix/store/yp5yd6k8vd5km6zg9azfkwb1h82fxl6n-python3.14-fava-1.30.16-dist \
  /nix/store/z5xcavklqmmajd0kafb4qb4b9l7p2xw0-alpaca-9.2.5 \
  /nix/store/p8im5pm17x9w9xza9j9zlz46kgv2y20s-python3.13-sentence-transformers-6.2.0-dist \
  /nix/store/vg5rdd995hdklg47adsc47rnkiklbwgj-python3.13-misaki-0-unstable-2025-06-16 \
  /nix/store/nxads1fxfrqc2m22xj84zbagqv2pdfyx-python3.13-sentence-transformers-6.2.0 \
  /nix/store/488q6ymf16jx7zflgjkqjpcdxcjmaf9a-python3.14-svgdigitizer-0.16.0-dist \
  /nix/store/55dylsgm1lccnj66fb3jxmi1csm12721-paperless-ngx-3.5.1 \
  /nix/store/q118y5k6f6zm8hg09c2gba7ylzcdkazy-python3.14-fava-investor-1.0.1-dist \
  /nix/store/1rcx3cdky973nm6yzx5wg6vqw2nk1dl0-python3.13-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/28mk2hga1dvjamhk45b6p1jsqh5jh7g6-aider-chat-help-0.86.1 \
  /nix/store/b70wqw5qic4zha21si710zhina7fnqqp-paperless-ngx-3.5.1-dist \
  /nix/store/haddlzqjl6sj86zxsn3qvalim2x06pmq-python3.13-fava-dashboards-2.0.2-dist \
  /nix/store/snk820fx03z66pcfbvych3w8cr519nn1-python3.14-phonemizer-3.4.0 \
  /nix/store/1sihwl4lzdzd07d492wn7151rsydic0j-python3.14-phonemizer-3.4.0-dist \
  /nix/store/si0hy2drd0bl8v11lq4b7mvalfjzq5jx-python3.14-fava-portfolio-returns-2.4.0 \
  /nix/store/z5ja53ypai3lqdw1ga9v3b375l488qar-python3.14-daft-0.7.26-dist \
  /nix/store/36xd1vl70chpfhjcb6ihsgjq2ds50q5z-python3.14-manifest-ml-0.1.9-dist \
  /nix/store/nz95a733390r4s11bsj1jp8lmfv4yq9d-python3.14-beancount-periodic-0.2.1-dist \
  /nix/store/pi0s5055sf3xccpvacxffxl5vpnmggxm-python3.14-fava-1.30.16-dist \
  /nix/store/fm0r05a2hjjdqcla38asry2r7fihdr0s-python3.14-petl-1.8.0-dist \
  /nix/store/i6hm7qbbjwpb65x8h2kf39z1q9r5kbaa-python3.14-pandera-0.33.1-dist \
  /nix/store/42s27sb04x5y5khdsx0pk8bvkh1n4vva-python3.14-fava-investor-1.0.1 \
  /nix/store/2as9mvx3hj63y74hpa3rkl7ig57s4mvw-python3.14-petl-1.8.0 \
  /nix/store/gi87icpyw1s6cgj8rcd9pydahpkfnk9m-python3.13-svgdigitizer-0.16.0-dist \
  /nix/store/v27ikxbys5faixy6v1b73s5hx5nlh9g4-python3.13-misaki-0-unstable-2025-06-16-dist \
  /nix/store/wmxcpcqldj7fcs9zmg10sdch0yl8c22k-python3.13-beancount-periodic-0.2.1 \
  /nix/store/abnmspxwb3m9sl05g989m8ssjsas3rcs-python3.13-frictionless-5.19.0 \
  /nix/store/bizx1iv7hp3cbrcw2nbjd0cd1p8hq3ya-python3.14-misaki-0-unstable-2025-06-16 \
  /nix/store/bzikx97f6whw9xfyqkqdbycqfmlmr4qi-python3.13-fava-portfolio-returns-2.4.0-dist \
  /nix/store/qizb0a4wwl6pbbkgikppni0j3xbr0jym-python3.14-llm-sentence-transformers-0.3.2 \
  /nix/store/wq5ql6p0217fjqgzmfabrmq3ybmq2aj4-beancount-ing-diba-1.1.0 \
  /nix/store/zv30mmbdp6b28xdmnhjzqnvb1wh2a842-python3.13-pandera-0.33.1 \
  /nix/store/gbzm0sy4c5q01h0vjphsnslqdk8cvkmz-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/cbwb13lc6i9wiblsldi71j7w4pc9k46q-vectorcode-0.7.20 \
  /nix/store/8ynk20xfgf51k8zmwz3nip70nsqhhndr-python3.14-csvw-3.7.0 \
  /nix/store/lxkxfak1fbzn4dnnfgjadfcggkr4l5g1-python3.14-pandera-0.33.1-dist \
  /nix/store/c5rb73bvg7wljc41dk1lv9jpfi1xl4l7-python3.14-beancount-periodic-0.2.1 \
  /nix/store/p097jr8mcrp2mn4rs35831xzmx5a2c1h-python3.14-fava-1.30.16 \
  /nix/store/f4c725zkl6xixs4pvl2wn3mnb0f7n9dh-python3.13-fava-1.30.16-dist \
  /nix/store/g36kp18rfhzj5m2sf1mbqvnxd588z0g5-python3.13-petl-1.8.0 \
  /nix/store/iqxpj05lywp0kwa6h615scpdszfkxwwa-python3.14-llama-index-embeddings-huggingface-0.9.0 \
  /nix/store/f3ydcvccxk1yg08rslycj5yv4pj94k49-python3.14-pandera-0.33.1 \
  /nix/store/fs1yjaj4ddw9nkak3l9hy1r2wjkckxpy-python3.13-segments-2.4.0-dist \
  /nix/store/xsc46snzh1qla1ji96mfg3rw1l1bxbpy-python3.14-segments-2.4.0-dist \
  /nix/store/clb3lzv2znjnk4nxx6d9yr3jqyd9xvar-python3.14-beangulp-0.2.0 \
  /nix/store/rf0ih7rkp65h7kqg8gwb49956rpfcg4v-open-webui-0.13.4 \
  /nix/store/g1aq6v7vw8z3ja6xabbb5fm73s8z7ph0-python3.14-llm-sentence-transformers-0.3.2-dist \
  /nix/store/p9x6byq57y3pkp6w7cc50xri9a0rsrxr-python3.14-sentence-transformers-6.2.0 \
  /nix/store/wy6c19lynqkk4pimsm5cf6nym1ak2s7g-beancount-ing-diba-1.1.0-dist \
  /nix/store/5vkv58a02d5v7ww2l12a60in71sgp5hq-python3.14-pandera-0.33.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cn2kdc8bl3w0mdhcxalr7axjn22khm2g-python3.14-fava-investor-1.0.1 \
  /nix/store/zw4dqdilmvwf1mxy5s5qgh450jw8grk2-python3.14-fava-investor-1.0.1-dist \
  /nix/store/cb1dmsjpkjbvp1gd25la8wg2vgh5p58q-python3.13-fava-portfolio-returns-2.4.0-dist \
  /nix/store/v781ada71a4izs39rmlv14x97z36i4ag-python3.13-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/4lf3n6w06c569plkmdp7h595aky217vc-python3.14-fava-investor-1.0.1 \
  /nix/store/fxajap2g8kjc3975ni4lmp7lkazgs3f4-python3.14-sentence-transformers-6.2.0-dist \
  /nix/store/hx5df359jr240fx9wnda3nkgrar39sm0-python3.14-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/b23z0hm38d8zig4l84c6q12fh8zxqm29-python3.14-sentence-transformers-6.2.0 \
  /nix/store/q5k43zpd8dsya41qxhifwmjarb1kl5r0-python3.13-llama-index-embeddings-huggingface-0.9.0 \
  /nix/store/rj9w26lmz56s22cvbiwj10ch66xz34jd-python3.14-llama-index-embeddings-huggingface-0.9.0-dist \
  /nix/store/zvxhagrj9yn0xr8jf5fv1sg0i1pi9km4-python3.14-manifest-ml-0.1.9 \
  /nix/store/737imsw71xgv8gkzwikgf1i8d6x2nxlr-python3.14-daft-0.7.26 \
  /nix/store/56n9ivbw07b292fk07qsfl1m2pnz89qd-python3.13-kokoro-0-unstable-2025-06-16 \
  /nix/store/mbs9qf0r6hvfdzgp9jw8hfl6w02nlhc7-python3.13-segments-2.4.0 \
  /nix/store/c0a20axy6bsw9r89gr4a80mgb25sii6k-python3.13-fava-dashboards-2.0.2 \
  /nix/store/7ifngs0bcaz15yy23n168fqbgyn6bs4w-python3.13-svgdigitizer-0.16.0 \
  /nix/store/g8wpkbi1phkbmmkifbf28r6dh0ajv8pk-python3.13-manifest-ml-0.1.9-dist \
  /nix/store/df8kj0g31hfh95ss0amfsnmnnb66z519-beancount-ing-diba-1.1.0-dist \
  /nix/store/va1gq6i0pqzx5n5mxwmml8j4ydb5sh80-python3.13-sentence-transformers-6.2.0-dist \
  /nix/store/vms8b0mrj4jb1xayp0sbjm4nwijxj5mm-python3.14-misaki-0-unstable-2025-06-16-dist \
  /nix/store/v004skw03i693fbq1dxsfidhzvh8q6zb-python3.13-fava-investor-1.0.1 \
  /nix/store/wn2g0hm58wsvpa4k4rnr0d2sxcijlhs1-python3.13-pandera-0.33.1 \
  /nix/store/w7lxxvzf8g2m96g5vmvy20rqliv3053v-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/ap6q6jx7s2w23aas877saffkq15pf5mj-python3.14-csvw-3.7.0-dist \
  /nix/store/z2d1phgq79sjn3djm48bs99jpz1b3f8y-aider-chat-help-0.86.1-dist \
  /nix/store/7k05ipvh1fk717rvzadv80q3fwc9mrc5-python3.13-csvw-3.7.0 \
  /nix/store/mpgv4y2pjpn6plvvxwcn07pfsk5l5fhr-python3.13-llama-index-embeddings-huggingface-0.9.0-dist \
  /nix/store/slrr502m6a9pgq26qd0x3dxa44ygx7ip-python3.14-fava-investor-1.0.1-dist \
  /nix/store/6k0qvn2vqmzdjbq080bl1sfayx3rm1r6-python3.14-fava-dashboards-2.0.2 \
  /nix/store/d8aapq5zx7cw95iqyldx8505jawbjwfz-python3.14-manifest-ml-0.1.9-dist \
  /nix/store/ldzr9al44ybdpyrbl4ckim7mq7n7qf58-python3.13-llm-sentence-transformers-0.3.2-dist \
  /nix/store/zldad38sja980qzzlpck2n0gwc67vf2y-python3.14-langchain-huggingface-1.2.3-dist \
  /nix/store/b3qpyrvpv366n1j5l23821b4kcacwb7c-python3.14-fava-dashboards-2.0.2-dist \
  /nix/store/0mafxy26y33n9d7zdhnxbf0f36is235k-python3.13-langchain-huggingface-1.2.3 \
  /nix/store/9k9ax5p49mf32qi571mc7bj1q1s898l6-python3.14-llama-index-embeddings-huggingface-0.9.0 \
  /nix/store/vxkv70c9q91laxwpg27x5a4cykm8mpr4-python3.13-beancount-periodic-0.2.1-dist \
  /nix/store/pwrj098g2qi4fq0j4fiabmp7wzkwnh2k-aider-chat-help-0.86.1 \
  /nix/store/0g5zfbqqnsz0k09vmjd1s9d6js1fbzry-python3.14-petl-1.8.0 \
  /nix/store/0m0ha85gagn2klikib4yamif0hk7sq70-python3.14-fava-1.30.16-dist \
  /nix/store/0gm28s73wpia96234zy1nkrji9dvpmp7-python3.14-svgdigitizer-0.16.0 \
  /nix/store/jblphpw4zjbgbl41kaxcl4xbvn4xxkp7-python3.14-phonemizer-3.4.0-dist \
  /nix/store/c328vwf4ng8vx4sy8jbwxxvzvh3kbycv-paperless-ngx-3.5.1-dist \
  /nix/store/krl08l1vg8jb9siybxr2qfcil4ih5zz8-python3.13-langchain-huggingface-1.2.3-dist \
  /nix/store/ci30y7c3wd6ahybci9lh8a21salnm45f-python3.14-beancount-periodic-0.2.1-dist \
  /nix/store/w6wiinbfqgl8m6hg0x6jh2mcjn6kd1d0-python3.14-pandera-0.33.1-dist \
  /nix/store/d3j21yri3s080r3pz9ff8psbw4ih3j7r-python3.13-beangulp-0.2.0-dist \
  /nix/store/zl47bmaf7xdyibjgdz3xc6j2xpl550a7-python3.14-csvw-3.7.0 \
  /nix/store/f2iks81fiqd4vk8am1j8lc2mm3ss6ark-python3.14-beancount-periodic-0.2.1 \
  /nix/store/q81zhsr7b08qd3innzmn9ak7xrqajmsa-python3.14-pandera-0.33.1 \
  /nix/store/4v725vxi655yhvi5dr28ma9pzaxza73v-python3.13-frictionless-5.19.0-dist \
  /nix/store/rlymhqnc2xnga9nj6q4mkq7h3mjx7rll-python3.13-phonemizer-3.4.0-dist \
  /nix/store/r8bwkylgi36qdd3drb3gd6v45fmcxicp-python3.14-beangulp-0.2.0 \
  /nix/store/w1pmbi8s8imz8z11rdvqvpfvd48gg6sn-python3.13-beancount-periodic-0.2.1 \
  /nix/store/pnwr737v22rfa9x8bhhhm04pjsz7arlz-python3.13-beangulp-0.2.0 \
  /nix/store/xm173rkwb89n0fy1m0j6mjscldv1xk4p-python3.14-fava-1.30.16 \
  /nix/store/a79d44a1v3nzv2byyjl9ns6irhm7v9x6-python3.14-beangulp-0.2.0-dist \
  /nix/store/cmcvhbgkmhzgazkpk7xcyhvvlwkm9d6q-python3.14-kokoro-0-unstable-2025-06-16 \
  /nix/store/2mwkdxjr674h216y625516hycsj1nnn6-python3.14-langchain-huggingface-1.2.3 \
  /nix/store/cvhykawyhfkyfwdsnkzk9g55l2dyjg07-python3.13-frictionless-5.19.0 \
  /nix/store/qa74zzgq9p17gvvmx18gxxs7hcm27f60-python3.14-frictionless-5.19.0-dist \
  /nix/store/qk3q86bmz3q6zg5gf1daajc69q7rxl84-python3.14-pandera-0.33.1-dist \
  /nix/store/67ynqw8r7q9ixlrvpiz48njdwx7n6zmn-open-webui-0.13.4-dist \
  /nix/store/3287mxijcxwy79240f3qs9k8abk87p87-python3.13-llm-sentence-transformers-0.3.2 \
  /nix/store/xbk0i4lp9afaqzqw5w26xvqj0dvzvd0w-python3.14-daft-0.7.26-dist \
  /nix/store/229daxvsmwkspjsms8wyp79l8r0igbxw-python3.13-svgdigitizer-0.16.0-dist \
  /nix/store/1aghg2165cil3c9kzq49f2r69limr82f-python3.13-misaki-0-unstable-2025-06-16 \
  /nix/store/8cv3n0fb1ids0k1msxmvmbzi8ccg0pf9-python3.13-daft-0.7.26-dist \
  /nix/store/5fv5r6xj130p0gjqcmfmdxs4xyfndbqj-python3.14-fava-portfolio-returns-2.4.0-dist \
  /nix/store/9dbx1ikja32p56mg9d2mivdrncnrbqkw-python3.13-sentence-transformers-6.2.0 \
  /nix/store/whl2zwdp47v06wwkl41sq3829c5q2g6i-python3.13-fava-dashboards-2.0.2-dist \
  /nix/store/pd8k0nr6xyfsc0a82qhg2mp7ylln7hx5-python3.14-segments-2.4.0 \
  /nix/store/s7gidx52lilxw5andqf1j490zyvx4xck-python3.13-fava-1.30.16-dist \
  /nix/store/05c2hyxi36904mivjdw5lcbnf2jj029p-python3.14-fava-1.30.16 \
  /nix/store/byzj3qp9lw085x45sv7qxi5wdck7c409-python3.14-petl-1.8.0-dist \
  /nix/store/17ds3mfbvxzqwb93hxg1sip3z2951hjj-python3.14-frictionless-5.19.0 \
  /nix/store/1cdym16mgg7zmcx8j6wisl6n06kp4170-python3.13-fava-portfolio-returns-2.4.0 \
  /nix/store/z1hg8fz7fgd5vfxvn9n9xx4807ack01d-python3.14-segments-2.4.0-dist \
  /nix/store/ypygwd8n83mf8lfsygjv5zq5pkzzdhbj-python3.14-fava-1.30.16-dist \
  /nix/store/f5hnair8xb5qkcw4dvgxskzi7d01qhzr-python3.14-fava-portfolio-returns-2.4.0 \
  /nix/store/g9445bx49a6yvs80wkcg96ifvixm7r1x-python3.13-csvw-3.7.0-dist \
  /nix/store/xfhbgp0vnjfkj4xid5yi9xfzwh9az4hg-alpaca-9.2.5 \
  /nix/store/kxz4a7ik1pspkakl2ca62g36xv7piqhk-python3.13-manifest-ml-0.1.9 \
  /nix/store/jyw4xb2kj4y56sd9piv27k709s6pnqnm-open-webui-0.13.4 \
  /nix/store/2m1xbkiknn0rvbiyh1f060prb588kwg2-python3.14-phonemizer-3.4.0-dist \
  /nix/store/g4dc428y9mih9izy8hkvf67aw5vrhq4w-python3.13-segments-2.4.0-dist \
  /nix/store/kcx9722yz8ya243xnlf853ca4ckkdcqk-python3.13-fava-1.30.16 \
  /nix/store/l3gbl6zk7lbyby1q4na8lj058bfl7sb9-beancount-ing-diba-1.1.0 \
  /nix/store/hwq67diagwlgkmaagivxj1ly9xcjym6l-python3.14-pandera-0.33.1 \
  /nix/store/nqyw7q05b0xj4c32w4z0gr2j6b12g6aa-python3.13-fava-investor-1.0.1-dist \
  /nix/store/g30gbmlr4zgn8f2vn9whc1jfw8j3wp4i-python3.14-misaki-0-unstable-2025-06-16 \
  /nix/store/1y5fw769fcjsz0m2x10l7m15smi4jf18-python3.13-petl-1.8.0 \
  /nix/store/s3622q93fdml59c7vfwd7kigg9hjz79p-paperless-ngx-3.5.1 \
  /nix/store/ljzzg0z4vyakl95ihcmd4yd6w4sjlfk3-python3.13-phonemizer-3.4.0 \
  /nix/store/nndzmyscbz0jb9cimybr9w9ylmg4fjsm-python3.14-phonemizer-3.4.0 \
  /nix/store/f2jccqwfbyx0ijmpprzdihl8fx2rc09d-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/8fq3n6px6fhqkjg63h35whjqsfx4cr8d-python3.14-llm-sentence-transformers-0.3.2 \
  /nix/store/hxqxlrbbmzy1b31j19m66277lwn41l9b-python3.14-llm-sentence-transformers-0.3.2-dist \
  /nix/store/lcgqhv22jp0vgd7fd9slkk0zj0avw5xm-python3.13-daft-0.7.26 \
  /nix/store/3bqqqrv6xjpmr8978lxia332v1d15w29-python3.13-misaki-0-unstable-2025-06-16-dist \
  /nix/store/9040q0h2ym94yxd49snknijjilhazza6-python3.13-pandera-0.33.1-dist \
  /nix/store/dglh7lm8k7i0s6ygn6ksisiaqilvhwm7-python3.14-svgdigitizer-0.16.0-dist \
  /nix/store/86rka6z6p2nbmzvnvblmlv1ri8628fvi-python3.13-petl-1.8.0-dist \
  /nix/store/66vzbq6ys948ggfdi3nisba1v4f0r5k4-python3.14-phonemizer-3.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nfd24iv3mqydndapclpn2yp3f3gvrwii-python3.13-llm-sentence-transformers-0.3.2 \
  /nix/store/5niizdlcb9kyj6cay6m9r8b6rp8cccbw-python3.14-daft-0.7.26-dist \
  /nix/store/dfj0h162ifgbffiy602i9axmysscyrdd-python3.13-llm-sentence-transformers-0.3.2-dist \
  /nix/store/4kxwdihcw6kwxchj3gkwqidr24ksclmq-python3.13-phonemizer-3.4.0-dist \
  /nix/store/8b3nzwi8i97w4xr7c1asqbmn4cvdr2qa-vectorcode-0.7.20-dist \
  /nix/store/xl6wxaxqzv6wsw3pkz8cv9dmfm7fywlm-python3.14-llama-index-embeddings-huggingface-0.9.0 \
  /nix/store/gallbwflmii17si0lly17z04a1bp27z5-python3.14-misaki-0-unstable-2025-06-16 \
  /nix/store/5al8lffgg2dwfig05ws1ilcnym04zw94-python3.14-sentence-transformers-6.2.0 \
  /nix/store/6mmhzvrlg2gi437arslz1qky4dl54v3a-python3.14-fava-1.30.16 \
  /nix/store/hwanjslgi3m7bng29bs9jg671pcgambh-python3.13-petl-1.8.0-dist \
  /nix/store/jrv1nw07nii10g7j4l567ry14ng6v0ax-python3.14-phonemizer-3.4.0 \
  /nix/store/ix2h9cbffqspsj1nib4917zrmdayghj7-python3.14-fava-1.30.16-dist \
  /nix/store/wkkgz0gm2xf7zmmcjminp6rd5czhkb4z-python3.14-beangulp-0.2.0 \
  /nix/store/zizka0m6wn3bimhvy4mrfk6cdj0j4bnd-paperless-ngx-3.5.1 \
  /nix/store/cn6c69vs8xxmcxxj4r7g0w1059w0b6fc-python3.13-fava-portfolio-returns-2.4.0-dist \
  /nix/store/k4hqk72ywsngv4ganr0bcv0pl379s0jl-python3.14-csvw-3.7.0 \
  /nix/store/f2narbavsri8mg88m32wqgwpdhi31j13-python3.13-fava-dashboards-2.0.2 \
  /nix/store/a8jfn8mgs2mrrdq8p7ci2sd7zgsj5yyx-python3.14-sentence-transformers-6.2.0-dist \
  /nix/store/gc7yb960fkpyb471k76cdq6g7hfrqfh5-python3.13-manifest-ml-0.1.9 \
  /nix/store/cm4swxamf8gdy16d1kf882cz7rm1r1nw-python3.13-misaki-0-unstable-2025-06-16 \
  /nix/store/zw9w256f7310kcxmah8xbm9i7xiv2wbk-vimplugin-vectorcode.nvim-0.7.20 \
  /nix/store/hn2ld9r09zs5bwwnvcf2c7vk0wxcc5zb-python3.13-fava-dashboards-2.0.2-dist \
  /nix/store/mwi8mljmpxdkv65kdl1a5ay2gbmif3fi-python3.14-phonemizer-3.4.0-dist \
  /nix/store/1spa1a1jgyvmrw04hpjldl9kcg47lbml-python3.13-segments-2.4.0 \
  /nix/store/7f2i2gj4cy9kmcl8sinib4krwpjnxjdl-python3.14-manifest-ml-0.1.9 \
  /nix/store/z6pcqahjsk8yhgln6w4vlyja5afczg1a-python3.14-petl-1.8.0 \
  /nix/store/kvm2kbgii888c3rk02a3s3v2djd1s85j-python3.14-phonemizer-3.4.0 \
  /nix/store/6vpam77i0rx98whrgyhnvfzsna0iznvn-python3.13-sentence-transformers-6.2.0 \
  /nix/store/da29xv2brj9ayvd2c7nm64c042mwvldj-python3.14-langchain-huggingface-1.2.3-dist \
  /nix/store/013ydqvpcgfdan81pb8a0mafsim1220f-python3.14-fava-1.30.16-dist \
  /nix/store/394i5mrwy96jhv325lb7sl84xca75sa2-python3.13-fava-1.30.16-dist \
  /nix/store/rb284dkmkdlwbfpv8s0chyysn69qy17p-python3.14-daft-0.7.26 \
  /nix/store/wljy72s1kvdcy3zpchfn6v9s8hc59s7f-aider-chat-help-0.86.1-dist \
  /nix/store/cs0ja9v3sr97gylk6clxc2snrk50c3cc-python3.14-pandera-0.33.1-dist \
  /nix/store/w0hrmmgwc578g2r7gnbw79dk6727nap6-python3.14-svgdigitizer-0.16.0 \
  /nix/store/cg6y967fdjz6y7gk6phzn41rj1xc5v48-python3.14-petl-1.8.0-dist \
  /nix/store/psw1saibvr71crryaayvd54ymxqgjfvi-python3.13-frictionless-5.19.0 \
  /nix/store/w0myqjw6cg0b56h8rnc67ilp0c92fmcz-python3.13-daft-0.7.26-dist \
  /nix/store/wjgfq8k8ll2fj0p8id8ql09vs55hc92j-python3.14-fava-1.30.16 \
  /nix/store/n8mw01qcipabs42k1zikvw3v0d8132gl-python3.13-fava-portfolio-returns-2.4.0 \
  /nix/store/wasyq0h8xyhzlmn105vbfg33472jr3k4-python3.14-fava-portfolio-returns-2.4.0-dist \
  /nix/store/50i33s7l0ij8w3hc9fgddax621cn697d-python3.14-beancount-periodic-0.2.1 \
  /nix/store/0slhl6l83dkpccscbn2jfr1yp8wkhy15-python3.14-llama-index-embeddings-huggingface-0.9.0-dist \
  /nix/store/n07x0ka8xbnv8wvy6mgq2255yzhqyfli-python3.14-fava-portfolio-returns-2.4.0 \
  /nix/store/206cv51h4ycjd40gkbp7cddc98df7kmg-python3.14-fava-investor-1.0.1 \
  /nix/store/6rsnd0lixyvgd2knjp8jbx7znrmlg0y8-python3.13-misaki-0-unstable-2025-06-16-dist \
  /nix/store/9aan8anbg1w8kza464x5j7hbyxk4mgj5-python3.14-pandera-0.33.1-dist \
  /nix/store/ryixh248jx4rsmzsnz5r95wni8dxq4fi-python3.13-llama-index-embeddings-huggingface-0.9.0 \
  /nix/store/3wyccxbkwsymzl4nmqw8f2v2ch6absfb-python3.13-fava-investor-1.0.1 \
  /nix/store/4zfqa9yi0iwrsfpihsyxc462jpcvhk3x-python3.14-manifest-ml-0.1.9-dist \
  /nix/store/pgfyyz20358l65zyynm1dmq8f2iiclgl-python3.14-fava-investor-1.0.1 \
  /nix/store/9ipr3kwa8cikxflk5fkhl9r1n51bvj7r-python3.13-csvw-3.7.0 \
  /nix/store/zhkd4ggn6bisihqcvd6flk73ih50c0m0-python3.14-fava-investor-1.0.1-dist \
  /nix/store/02809lh6xv3q6b792lzms6k1hljz5rsm-headroom-0.44.0 \
  /nix/store/a705j5jf8r2q0lqrg87rpva17gflmxd2-python3.13-pandera-0.33.1 \
  /nix/store/w77i4qwlfrn61yiii2r4lbv01hn85azj-python3.13-fava-1.30.16 \
  /nix/store/ih5xjkaixgbw5yl7hwfmsbm364fqjc4l-python3.13-svgdigitizer-0.16.0 \
  /nix/store/ndbfga1zk13skjnpbnypmrp1slw9sd4r-python3.13-langchain-huggingface-1.2.3-dist \
  /nix/store/a14bdwk4b9vwlfril6manvsm9fa30djd-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/ajrfa8pfi2h0160ayzlawv5052xki40z-python3.13-pandera-0.33.1-dist \
  /nix/store/l96rbby1hy0zgan4nxjf7l66rawpc0mb-python3.13-segments-2.4.0-dist \
  /nix/store/q8zamwm5da71737i22n31pbw7drx0jza-python3.13-svgdigitizer-0.16.0-dist \
  /nix/store/j6w78zb2wb465xidz1c295mdm9zjnima-paperless-ngx-3.5.1-dist \
  /nix/store/31qlg6jr632160r3kpsqrb3yaa9z8c25-python3.14-segments-2.4.0-dist \
  /nix/store/z5vql3zm8wnhadi7x74s0mpw0l005p4d-python3.13-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/p7q7r22j2jz3q994fg86xwkf0azlchpl-python3.13-beancount-periodic-0.2.1 \
  /nix/store/ka48nk6p2xa08ggrdhg6vzhs8jrk0sk6-python3.14-llm-sentence-transformers-0.3.2-dist \
  /nix/store/g88jn7hdydqsdnfz7gin2jj4mpg229ka-python3.14-frictionless-5.19.0-dist \
  /nix/store/z3mwqxbrmsiw11sryaw3i8jbn8ws61pz-python3.14-llm-sentence-transformers-0.3.2 \
  /nix/store/dygrfbp6pa8dvyan4sc5rkx62kry07y2-python3.13-beancount-periodic-0.2.1-dist \
  /nix/store/5inr2zmsg21k0a8h8pzfm402wjbd80qb-python3.13-csvw-3.7.0-dist \
  /nix/store/8mzxgad303kddcbk3v7a3ynahdcipywv-python3.13-beangulp-0.2.0 \
  /nix/store/41pyf668ih8advghkcahm0jnv7vhx0bv-python3.14-frictionless-5.19.0 \
  /nix/store/n3c2q7dpjxqpxhy1xd14vbb52m6maj5k-python3.13-llama-index-embeddings-huggingface-0.9.0-dist \
  /nix/store/c4lfaag43w9p22fcwdza5jfyzs7s3lzh-python3.13-langchain-huggingface-1.2.3 \
  /nix/store/dw8rchwnsly6a2cxks6rs3xpl23miq7w-python3.14-phonemizer-3.4.0-dist \
  /nix/store/7kp1dp6sdvab3xc0hjmplf05cbxhjgv8-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/fyllwkm6kwh5rwcjp37fc1vzdivksm36-vectorcode-0.7.20 \
  /nix/store/6vfwpa7kjgz6qgvbzyp5ac4b3srhwkcb-python3.13-frictionless-5.19.0-dist \
  /nix/store/m5m0f01dxbkzq5q01ls570h7i0adp6jh-python3.13-sentence-transformers-6.2.0-dist \
  /nix/store/s8idgsc1mrhfw2bycmz3cr85ylvx1pvb-python3.14-pandera-0.33.1 \
  /nix/store/67gikn99hg0r46n3bfgz1zw02b7w5dv8-beancount-ing-diba-1.1.0-dist \
  /nix/store/vgk6543s9b91w0539zxs3yml0rv74c43-open-webui-0.13.4 \
  /nix/store/j7dw7lrw96jqjhk9xs1akpv3ahbzz78g-python3.14-csvw-3.7.0-dist \
  /nix/store/j3sc1fdnd0ms8hbypzqkma0wvfmrv160-python3.13-manifest-ml-0.1.9-dist \
  /nix/store/2p2yvcxayy2fp5w8rszbdwliwb84ng9k-python3.14-kokoro-0-unstable-2025-06-16 \
  /nix/store/cg2wmc1pjl3f7j9y6bavllffb7wa77s2-python3.13-daft-0.7.26 \
  /nix/store/fh6ara9w72p9p56bchx3l549ql9n0qm6-python3.14-fava-investor-1.0.1-dist \
  /nix/store/v07na1nbn29dq0gxcsjl65008crl9fb9-open-webui-0.13.4-dist \
  /nix/store/lkr5in79irzmzazp43hjpics3qcixn7q-python3.14-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/wp2wrima6i5lwp2k3qa94wz5ccw07pa5-headroom-0.44.0-dist \
  /nix/store/45ik0nm7301pr80nl824j0fqnji578mg-python3.14-svgdigitizer-0.16.0-dist \
  /nix/store/2bvj6x0051f2hr0lcrmd8myars4drwij-python3.14-pandera-0.33.1 \
  /nix/store/hnbmsvmkksl4bz78pmmdyqd6wzlcvzzr-python3.13-petl-1.8.0 \
  /nix/store/2jhgivvk8kcf4m75dnzwyanxq1bvb8c8-beancount-ing-diba-1.1.0 \
  /nix/store/qyhazs2yj4bcxnajhk0mq1iwd34wkv22-python3.13-phonemizer-3.4.0 \
  /nix/store/fkbaall70g2y5c5bac69il9svfrqvydz-aider-chat-help-0.86.1 \
  /nix/store/p2vzwlz49d6ik4mbrfb0qmcy6f1npakz-python3.14-beangulp-0.2.0-dist \
  /nix/store/f3h85x1sc62d1vn8vcbrjnx3vr5877aw-python3.13-beangulp-0.2.0-dist \
  /nix/store/3g76w3d91lkq8kl5z9sas6g9fb3831k9-python3.14-fava-dashboards-2.0.2 \
  /nix/store/lvr71v18qyd8q5wsyrqjnrh3c3jl5vrm-python3.14-segments-2.4.0 \
  /nix/store/qlfafkfc2szhf6f96dka5xw3b3mlm0iv-python3.14-fava-dashboards-2.0.2-dist \
  /nix/store/mic778mvadfai7m9hci32gili68ymqkw-python3.13-kokoro-0-unstable-2025-06-16 \
  /nix/store/ayq2v3h3xlbkl2825qif9341br7kwhx7-python3.14-beancount-periodic-0.2.1-dist \
  /nix/store/qq2ak3i6dnw3sgbw2m10xxwdhhdmyjj8-python3.14-misaki-0-unstable-2025-06-16-dist \
  /nix/store/kcy824g3ccc8wdd866vbz08ymh38l8iv-python3.13-fava-investor-1.0.1-dist \
  /nix/store/q27rxkq84rzdsqx4jx2an3214gis8rrv-python3.14-langchain-huggingface-1.2.3
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- headroom

  :white_check_mark: 54 packages built:

- aider-chat-full
- beancount-ing-diba
- fava
- aider-chat-with-help
- fava-investor
- alpaca
- pandera
- open-webui
- phonemizer
- python313Packages.beangulp
- python313Packages.beancount-periodic
- python313Packages.csvw
- python313Packages.fava
- python313Packages.fava-dashboards
- python313Packages.fava-investor
- python313Packages.fava-portfolio-returns
- python313Packages.frictionless
- paperless-ngx
- python313Packages.daft
- python313Packages.kokoro
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.misaki
- python313Packages.langchain-huggingface
- python313Packages.petl
- python313Packages.phonemizer
- python313Packages.segments
- python313Packages.sentence-transformers
- python313Packages.llama-index-embeddings-huggingface
- python314Packages.beancount-periodic
- python314Packages.beangulp
- python314Packages.csvw
- python313Packages.pandera
- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.fava-investor
- python314Packages.fava-portfolio-returns
- python314Packages.frictionless
- python313Packages.svgdigitizer
- python314Packages.kokoro
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.misaki
- python314Packages.pandera
- python314Packages.petl
- python314Packages.phonemizer
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.svgdigitizer
- python314Packages.daft
- python314Packages.langchain-huggingface
- vectorcode
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux`

  :white_check_mark: 52 packages built:

- aider-chat-with-help
- aider-chat-full
- beancount-ing-diba
- fava
- fava-investor
- pandera
- open-webui
- alpaca
- python313Packages.beancount-periodic
- python313Packages.beangulp
- phonemizer
- python313Packages.csvw
- python313Packages.fava
- python313Packages.fava-dashboards
- python313Packages.fava-investor
- python313Packages.fava-portfolio-returns
- python313Packages.frictionless
- paperless-ngx
- python313Packages.kokoro
- python313Packages.daft
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.manifest-ml
- python313Packages.misaki
- python313Packages.pandera
- python313Packages.petl
- python313Packages.phonemizer
- python313Packages.segments
- python313Packages.sentence-transformers
- python313Packages.svgdigitizer
- python314Packages.beancount-periodic
- python314Packages.beangulp
- python313Packages.llm-sentence-transformers
- python314Packages.csvw
- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.daft
- python314Packages.fava-portfolio-returns
- python314Packages.frictionless
- python314Packages.fava-investor
- python314Packages.kokoro
- python314Packages.llama-index-embeddings-huggingface
- python313Packages.langchain-huggingface
- python314Packages.manifest-ml
- python314Packages.misaki
- python314Packages.pandera
- python314Packages.petl
- python314Packages.phonemizer
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.langchain-huggingface
- python314Packages.svgdigitizer
- python314Packages.llm-sentence-transformers

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 54 packages built:

- aider-chat-full
- aider-chat-with-help
- beancount-ing-diba
- fava
- fava-investor
- headroom
- open-webui
- pandera
- paperless-ngx
- phonemizer
- python313Packages.beancount-periodic
- python313Packages.beangulp
- python313Packages.csvw
- python313Packages.daft
- python313Packages.fava
- python313Packages.fava-dashboards
- python313Packages.fava-investor
- python313Packages.fava-portfolio-returns
- python313Packages.frictionless
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.misaki
- python313Packages.pandera
- python313Packages.petl
- python313Packages.phonemizer
- python313Packages.segments
- python313Packages.sentence-transformers
- python313Packages.svgdigitizer
- python314Packages.beancount-periodic
- python314Packages.beangulp
- python314Packages.csvw
- python314Packages.daft
- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.fava-investor
- python314Packages.fava-portfolio-returns
- python314Packages.frictionless
- python314Packages.kokoro
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.misaki
- python314Packages.pandera
- python314Packages.petl
- python314Packages.phonemizer
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.svgdigitizer
- vectorcode
- vimPlugins.vectorcode-nvim
