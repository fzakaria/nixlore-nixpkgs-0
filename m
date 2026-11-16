From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rope: 1.15.0 -> 1.15.2
Date: Mon, 16 Nov 2026 22:08:52 +0000
Message-ID: <589137.c6930861277@nixpkgs.nixlore.dev>
In-Reply-To: <589137@nixpkgs.nixlore.dev>
References: <589137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589137#issuecomment-6930861277
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589137`
Commit: [`1b6090c159ef091dc1d15eebbe677d50a6d12c5d`](https://github.com/NixOS/nixpkgs/commit/1b6090c159ef091dc1d15eebbe677d50a6d12c5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b6090c159ef091dc1d15eebbe677d50a6d12c5d..pull/589137/head))
Merge: [`40363e7ab052c821c9342766c26b6e1a98cf02f7`](https://github.com/NixOS/nixpkgs/commit/40363e7ab052c821c9342766c26b6e1a98cf02f7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43955630550/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4jp5hxrc2q0il6p48jyj8z0bbh3rmc8a-python3.14-pyls-memestra-0.0.16-dist \
  /nix/store/ixgd82gp2m2n3c9c7zkylz1w03w19yp3-python3.13-pyls-memestra-0.0.16 \
  /nix/store/80yk5rl872w2m3n81m95s3i5ccxlw9w2-python3.13-pyls-spyder-0.4.0-dist \
  /nix/store/hzb3s6cf01n81m60sbmf0ai78qqi02k9-python3.14-spyder-6.1.6 \
  /nix/store/bgj7pjdn1vz66rvbyyi91kkznx0qnjwd-python3.14-spyder-6.1.6-dist \
  /nix/store/5k8d2knqd57ck84sw3v8p7dmg0dwr69a-python3.14-spyder-6.1.6 \
  /nix/store/anb1qpfqpg3h8a1gv39kz1w18kc1ph2c-python3.14-python-lsp-server-1.14.0-dist \
  /nix/store/i6x71wra9yimhjzb3s5z4vav54hm72d7-python3.13-rope-1.15.2 \
  /nix/store/swsrm18b2n344mnq1gmj2s95vv00yqk2-python3.14-nixpkgs-pytools-1.3.0 \
  /nix/store/k58szkzh1yg8h147i78152l673nfdd76-python3.14-pylsp-rope-0.1.17-dist \
  /nix/store/55xbvzs91szha6gxaff91aij5hyl6ga4-python3.14-pylsp-mypy-0.8.0-dist \
  /nix/store/grmzrxws31rh181jdv4h3zhl41dcvy1j-python3.14-python-lsp-ruff-2.3.4 \
  /nix/store/cqwbigaqkyc42h9gvmrzb9y1r4d1k8jn-python3.13-pylsp-mypy-0.8.0-dist \
  /nix/store/zfa1dbi3a8g7vfnsizssgy54w5i2m0r7-python3.13-pyls-flake8-0.4.0 \
  /nix/store/ygqbshbw621q7k4z9hwm85w3cmzqadxx-python3.14-nixpkgs-pytools-1.3.0-dist \
  /nix/store/kms5q2g9310ylrfy3957n1kka8cnzmny-python3.14-spyder-6.1.6-dist \
  /nix/store/grwwrmdvmaqyb350p8h7qh1kb2fwdd1b-python3.14-pyls-isort-0.2.2 \
  /nix/store/0r1856c3vr18n1kanawdr7pnn53pnd8l-python3.13-pylsp-mypy-0.8.0 \
  /nix/store/glvgfdalxb3qs11a37sxrlp3bpggwrnf-python3.13-spyder-6.1.6-dist \
  /nix/store/n7fsykdr7r1miqbdcn51pgcizryixja2-python3.13-pyls-isort-0.2.2 \
  /nix/store/ph2xq3zcxygplgszr2zfxmvpdrr78bly-python3.14-python-lsp-ruff-2.3.4-dist \
  /nix/store/s915b0cq7xqw1nqz67sall83vjn2rlwn-python3.13-pylsp-rope-0.1.17-dist \
  /nix/store/rjgz7x6plk500w467840gwn7lrxp2327-python3.14-pyls-spyder-0.4.0 \
  /nix/store/kz8xkyd4ai4c21yjsv90gpqcz3jl2yz1-python3.13-pyls-spyder-0.4.0 \
  /nix/store/61cj4fpp2wia2mqmaaxd9h5ikbkj5wqp-python3.14-pyls-isort-0.2.2-dist \
  /nix/store/6zzcy09zcai7snxi0bn966csidxmhlpf-python3.13-rope-1.15.2-dist \
  /nix/store/agm63d3a04gwcsiypf2ga9ymvwv6vffk-python3.14-python-lsp-black-2.0.0-dist \
  /nix/store/8mv7cn6fpbbrhxixnyc8fx2vicv596lw-python3.13-nixpkgs-pytools-1.3.0-dist \
  /nix/store/hqx15jm3in8s8flcmdj9c540yzsrlax0-python3.14-nixpkgs-pytools-1.3.0 \
  /nix/store/ib1rh1w9kfb34kyw6ifs6lc29gayxkd5-python3.14-pylsp-rope-0.1.17 \
  /nix/store/sd661rvk3l9c0c80chp8aqpjkyz9znh1-python3.14-rope-1.15.2 \
  /nix/store/nqvdrjn9pzsax3fqd3i75b4fd71x7jjd-python3.13-pylsp-rope-0.1.17 \
  /nix/store/2lhdan5v724qzjkz7yhpbphr8gj9l30g-python3.13-python-lsp-server-1.14.0 \
  /nix/store/s5px8ga47sq5v0nkac13i3myl56cfmd3-python3.13-python-lsp-ruff-2.3.4 \
  /nix/store/3v0kw4zr2f4dbpdmir7q0wzbsm0ynl8v-python3.14-nixpkgs-pytools-1.3.0-dist \
  /nix/store/x1w6gglh7zahs4hkm5j5rnb09k017iqr-python3.13-python-lsp-ruff-2.3.4-dist \
  /nix/store/f62hbrhh3lxxzgsrkxx6bm7i283833r6-python3.13-python-lsp-black-2.0.0 \
  /nix/store/mrar72jxa7pfwa8bsa628kr9nlk5676m-python3.14-rope-1.15.2-dist \
  /nix/store/gq1svzqd7vf7d0m2mwnf4mihk1bmk8vm-python3.14-pyls-flake8-0.4.0-dist \
  /nix/store/gs0i6swwx9h8jjiv5nh8r0v5wplzy5vg-python3.14-pyls-spyder-0.4.0-dist \
  /nix/store/8nc0mjplajb97f4gg9srm758dil27a56-python3.13-python-lsp-black-2.0.0-dist \
  /nix/store/kraygzpr60r68qrm1j5qs8avlp569hr4-python3.13-nixpkgs-pytools-1.3.0 \
  /nix/store/52zgm7g32i25qylm8hgw8pbnlnff9jwb-python3.14-pyls-memestra-0.0.16 \
  /nix/store/dnqc2gs18h85ynpjgn26h7swl703rlbn-python3.13-pyls-memestra-0.0.16-dist \
  /nix/store/ayl77qva66knl77ijzzsajyrv0i3nsmx-python3.14-python-lsp-server-1.14.0 \
  /nix/store/khkpfmcpb72nnjbm2n682333q1cddzc6-python3.13-spyder-6.1.6 \
  /nix/store/88gqa2xfwjf4jirgwq6xllbdk12li2rf-python3.13-python-lsp-server-1.14.0-dist \
  /nix/store/q238qrr4ry5kpwy4v6lixj93w2ag27z6-python3.13-pyls-isort-0.2.2-dist \
  /nix/store/qws2lm47bmb0rrxwybkwmz0l17vfs06g-python3.14-pylsp-mypy-0.8.0 \
  /nix/store/wx58sp9klvski4kiqsp9wgwsmr81lsvv-python3.14-pyls-flake8-0.4.0 \
  /nix/store/40cxw5bvr8xckqx7v2vwdsq5ajlj7dw0-python3.14-python-lsp-black-2.0.0 \
  /nix/store/8xirpnc68yxw19rvk9mw1mk0gywj46ls-python3.13-pyls-flake8-0.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mg7lkwwx9igx8qii1qjhzis8d0bqbdil-python3.13-python-lsp-ruff-2.3.4-dist \
  /nix/store/8ymabk2xypwnns7384y5qayd4lbql31a-python3.13-spyder-6.1.6-dist \
  /nix/store/qbjsjkp6bqjva8ilpi9admqhl78izjd4-python3.14-pyls-memestra-0.0.16-dist \
  /nix/store/1rgdvjnk36ynv0n0cz0y6w61473mlc1a-python3.14-python-lsp-server-1.14.0-dist \
  /nix/store/hqn3h5i2xid1gd3pwhgc62pmmmn36h6h-python3.14-nixpkgs-pytools-1.3.0-dist \
  /nix/store/n56l07387r79lwcr3aqyycbxhfhbgrxd-python3.14-pylsp-mypy-0.8.0 \
  /nix/store/wkcph5fmqhy9scgxvfxpr0981i9ccblq-python3.14-spyder-6.1.6 \
  /nix/store/2pff5npickj3dhzdwrww5v434yyrbmd2-python3.14-python-lsp-ruff-2.3.4 \
  /nix/store/fkr9h7rdafn1y2ar0akg10bmznm5m6g5-python3.13-pyls-isort-0.2.2-dist \
  /nix/store/kdl7m9mj83is2hipkag7dkganki9qy2g-python3.14-python-lsp-black-2.0.0 \
  /nix/store/vi3ink1chynl2fvg5j4542s00yh5ld8l-python3.14-pyls-isort-0.2.2 \
  /nix/store/gf30253yz8cndmavq45cj05288gkfban-python3.14-pylsp-rope-0.1.17-dist \
  /nix/store/91lwfqh7wqagr5csia9gpmixlmfcgl1y-python3.13-pylsp-rope-0.1.17 \
  /nix/store/wfsn9hvpxp67k2z8h27gi9mwad2x1r19-python3.13-pylsp-rope-0.1.17-dist \
  /nix/store/akx98fhxdkzf7f5vwp6v4kfl55bys9cl-python3.14-spyder-6.1.6-dist \
  /nix/store/8p2rgvkazxwvfh1vr8iw7dz0hf1mr8p7-python3.13-rope-1.15.2-dist \
  /nix/store/m65zazpjl2ba1nbsix7d9hmpmivznj1m-python3.14-pyls-isort-0.2.2-dist \
  /nix/store/jyfs7cfnlaglswscb0nwk8qyzklm486n-python3.13-pyls-spyder-0.4.0-dist \
  /nix/store/120p9fnxrhj4awaka9v6mr8kkjmqgwn2-python3.14-pyls-spyder-0.4.0-dist \
  /nix/store/057pa86lmh1ld7x71ahq0ibs5gmaq247-python3.13-rope-1.15.2 \
  /nix/store/wlv66rgz3mjsiysq4gim11dkj1rbxzlz-python3.14-pyls-spyder-0.4.0 \
  /nix/store/wfbkgrvif4x73l7aw71kz6cl1az4vmxr-python3.14-pyls-flake8-0.4.0-dist \
  /nix/store/c4jsgvvzmwfa9x92plj5b8r223y39bi9-python3.13-python-lsp-black-2.0.0-dist \
  /nix/store/hswgmqkc6ax317p204qld16jq06cyzqb-python3.13-python-lsp-server-1.14.0 \
  /nix/store/kzacscmmzgpviaa9w2d77ry5x3ymm9hh-python3.13-python-lsp-ruff-2.3.4 \
  /nix/store/lkf7l5z3q8qgl9czvazkkshpi3585cqx-python3.13-pylsp-mypy-0.8.0 \
  /nix/store/az233rdvj8q7dplpfj3jr8aik90y29k6-python3.13-pyls-flake8-0.4.0-dist \
  /nix/store/81m3y9yfdv9xvzx8n7jvbnl6abr2v89z-python3.14-rope-1.15.2 \
  /nix/store/8hp236n6yrjhmvkafhzai4pldil2fg0d-python3.14-nixpkgs-pytools-1.3.0 \
  /nix/store/q2in6icsfgsihsfm48y3wg46i5flq48k-python3.14-rope-1.15.2-dist \
  /nix/store/bgb02y0h8b2zqminn3cmk3anra2rv41n-python3.13-python-lsp-server-1.14.0-dist \
  /nix/store/n78aakvmcy270h9bj2mq7anm01rckf75-python3.14-pylsp-mypy-0.8.0-dist \
  /nix/store/fz195yyardsp1cjis4rhrpnxlkikybbz-python3.13-nixpkgs-pytools-1.3.0 \
  /nix/store/r7rjzzawy4fbscp692c1ldxszwydz4ra-python3.13-pyls-spyder-0.4.0 \
  /nix/store/ka9dg0syd4q3z5s1rljy8zhssy628pjb-python3.13-pyls-isort-0.2.2 \
  /nix/store/sjw60iqqs3kyn1fdbv0q35s9mlj359by-python3.14-spyder-6.1.6-dist \
  /nix/store/a58m0jr8ksbfrhajc7rb0z9kg53mybz3-python3.13-pylsp-mypy-0.8.0-dist \
  /nix/store/xysss0x8sbchhhw1d8zz7j7a9bl9hc7i-python3.13-pyls-memestra-0.0.16 \
  /nix/store/n69kh189j0cyqayx1gxb1aj6sh9nr0m2-python3.14-nixpkgs-pytools-1.3.0 \
  /nix/store/jza74z5divha00fb0iy041ch19g7fc3w-python3.14-pyls-flake8-0.4.0 \
  /nix/store/p486nhjf5j0pakc1852ra55542siflzy-python3.13-pyls-flake8-0.4.0 \
  /nix/store/mfkakkm0ns40lmjnjjsxfmqn7wn7n52i-python3.14-spyder-6.1.6 \
  /nix/store/d4rkah8i92iyhr245b25lq4y56rrby87-python3.13-pyls-memestra-0.0.16-dist \
  /nix/store/dnppw88xyb54y9smag2zk8ksg804qsx3-python3.14-pylsp-rope-0.1.17 \
  /nix/store/x5vxqa6qx9ixvg7grpbanzm9w6z29mx0-python3.14-python-lsp-server-1.14.0 \
  /nix/store/d8c2ij2w96m7jlk72glyxbqpbi5wxd0v-python3.14-python-lsp-ruff-2.3.4-dist \
  /nix/store/ki3vnv0arllxa3igjd4dpxag0q7pksym-python3.13-spyder-6.1.6 \
  /nix/store/y2gz2ipbijxscav7yi6hk12v1l38l1dh-python3.13-python-lsp-black-2.0.0 \
  /nix/store/qp3kn5w9n8q7cyplwywkfbfikyvvkp9s-python3.14-python-lsp-black-2.0.0-dist \
  /nix/store/3q4f9mf9w95h18sdd80mfm5bb8sqw9fw-python3.14-nixpkgs-pytools-1.3.0-dist \
  /nix/store/iy5cnclhgn789g6r88yw8d06vzcb3z3n-python3.13-nixpkgs-pytools-1.3.0-dist \
  /nix/store/776hyjqb0axrsy44xj8b5vgcfwwbgn6j-python3.14-pyls-memestra-0.0.16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j8wijm5g1w892zy2n787sfdq20gs7q2r-python3.14-pylsp-rope-0.1.17 \
  /nix/store/czqc84js04li9hgxwb8bwy6h886l86iz-python3.14-python-lsp-server-1.14.0 \
  /nix/store/sdqylh2632fdxz1c1dvh6afdj7v8zkpi-python3.13-python-lsp-server-1.14.0-dist \
  /nix/store/jy9iacs4l6gmzhz262ps6a19ricvcnsr-python3.14-rope-1.15.2-dist \
  /nix/store/rad02raahm697pv1vswpgnbn26jz63vp-python3.14-python-lsp-ruff-2.3.4 \
  /nix/store/1h5s3ms2h25qvjivccllzqcbs3ay8q3q-python3.14-nixpkgs-pytools-1.3.0 \
  /nix/store/d9mx7zdnx5l6cyfafmibg7d9kzjsdm0j-python3.14-pylsp-rope-0.1.17-dist \
  /nix/store/xc7mhmkgvln2ba7gasiyjr4lcxi2lv5c-python3.13-pyls-spyder-0.4.0 \
  /nix/store/qjvq3mv02sq10yf55qdqs2srwib2vbqj-python3.14-pyls-flake8-0.4.0 \
  /nix/store/r0wphgb5h58k69s471lrp8mri0fin4k3-python3.13-python-lsp-black-2.0.0-dist \
  /nix/store/mjwwcgsrvbaccjkxs3b3w86rb8x8y15m-python3.13-nixpkgs-pytools-1.3.0-dist \
  /nix/store/qz5g9cwag3nh731062mlv3ccqz78qxbw-python3.13-pyls-flake8-0.4.0 \
  /nix/store/1y4i8ava5j92vmm3pjslc1zany3v3wqa-python3.14-pyls-spyder-0.4.0 \
  /nix/store/nv9382b0b6gpkrrdj1czywgcjycrfpah-python3.14-pylsp-mypy-0.8.0 \
  /nix/store/x3hm4f2id9zgiyhav5k9nzw1l5b5dzza-python3.13-pyls-memestra-0.0.16 \
  /nix/store/nm8wa3fc4jm3aqg0ci52pjv2gi27pm99-python3.14-pyls-memestra-0.0.16 \
  /nix/store/yr78wxhcnx0lr4f1g39zchq0lhw9pypk-python3.14-pyls-memestra-0.0.16-dist \
  /nix/store/m4pqyqs0mali371l90fgf20pm6d64l06-python3.13-python-lsp-ruff-2.3.4-dist \
  /nix/store/gn99xi0gffsv47r920hnwp3jqx2awvir-python3.13-rope-1.15.2 \
  /nix/store/9md2sdncnizxwsi4adyz3zaqd448p52n-python3.14-pyls-isort-0.2.2 \
  /nix/store/bwl4izk5zp5qjr4qsy4dsymrkvr7r38d-python3.13-python-lsp-server-1.14.0 \
  /nix/store/l1vcbmzzwx2zqsmvwxq35rbnqk32mcf1-python3.13-rope-1.15.2-dist \
  /nix/store/ky4wv294qb06klifk0l8mcdxr27qnk3s-python3.14-pyls-isort-0.2.2-dist \
  /nix/store/qvk99n9rwimjgxafz2vca7n5kvba48l0-python3.13-pyls-memestra-0.0.16-dist \
  /nix/store/lxqvkzb5yyky4x3v7va81la8w6scrawg-python3.14-pylsp-mypy-0.8.0-dist \
  /nix/store/gfv2i1rkm1v4vd797f015pv00hqc781i-python3.14-python-lsp-black-2.0.0-dist \
  /nix/store/93p0iqqhi3yxxzqqswc8281vycz7x4i2-python3.14-nixpkgs-pytools-1.3.0-dist \
  /nix/store/1a5zwqaj2qdjm7gc5cchbyh658swlw3m-python3.13-python-lsp-black-2.0.0 \
  /nix/store/rkzy050ircgwxj7rasgjz8k3f03z1ify-python3.14-python-lsp-ruff-2.3.4-dist \
  /nix/store/hs5a51giv3pjn9gb53qhvgabbyirhdy6-python3.14-pyls-flake8-0.4.0-dist \
  /nix/store/5c7yb8x3ma4wxrzy2jf2vxdg1jibgxl8-python3.14-nixpkgs-pytools-1.3.0 \
  /nix/store/nd7m5ymd91bx85cy70vj1icdm20m9pzv-python3.14-pyls-spyder-0.4.0-dist \
  /nix/store/hycy05b3k0bmkhnwmyaj09xsyl1dwhla-python3.13-pylsp-rope-0.1.17 \
  /nix/store/x1jfl09p5yvajqr07xa2i58fz433j593-python3.13-pyls-isort-0.2.2-dist \
  /nix/store/47qgcv4bv170c6zyk33hyckify4yqr8d-python3.14-nixpkgs-pytools-1.3.0-dist \
  /nix/store/fqhy584qwxgh22djk1j29f7hm0dyh77h-python3.13-pylsp-mypy-0.8.0-dist \
  /nix/store/fqgh5dwr0bv7wy47sbs04r9510j8l9yi-python3.14-python-lsp-black-2.0.0 \
  /nix/store/gc848jhsrl4gy8z1lxa84qiwp98rk6ad-python3.13-pyls-flake8-0.4.0-dist \
  /nix/store/27s0x5frz8ix73ppbnm2c9addrrxs7vj-python3.13-pyls-isort-0.2.2 \
  /nix/store/miypzi9azs16qclh96yq9h8dpfj88cf9-python3.13-python-lsp-ruff-2.3.4 \
  /nix/store/mpnal0j7y33vddf7fx5f4bal2x84hspm-python3.13-nixpkgs-pytools-1.3.0 \
  /nix/store/950wb4wq2n9xs98ppi551i19qrsv2rz6-python3.14-python-lsp-server-1.14.0-dist \
  /nix/store/481pz8cclsqn3x9vkmvsqqdqb3p326a3-python3.14-rope-1.15.2 \
  /nix/store/a3j5f4jnz3hvjfsqwjn8sh0rbvig4y40-python3.13-pylsp-rope-0.1.17-dist \
  /nix/store/s2hgjawki5vvs2fm1lklkp4zj7w63n1x-python3.13-pyls-spyder-0.4.0-dist \
  /nix/store/b9dv6yxglzj3qbi0k3wwdih7wlvnzdyr-python3.13-pylsp-mypy-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

- nixpkgs-pytools
- python313Packages.nixpkgs-pytools
- python313Packages.pyls-flake8
- python313Packages.pyls-spyder
- python313Packages.pyls-isort
- python313Packages.pylsp-rope
- python313Packages.python-lsp-black
- python313Packages.pylsp-mypy
- python313Packages.python-lsp-server
- python313Packages.rope
- python313Packages.python-lsp-ruff
- python314Packages.nixpkgs-pytools
- python313Packages.pyls-memestra
- python314Packages.pyls-flake8
- python314Packages.pyls-isort
- python314Packages.pyls-spyder
- python314Packages.pylsp-mypy
- python314Packages.pylsp-rope
- python314Packages.python-lsp-black
- python314Packages.python-lsp-ruff
- python314Packages.python-lsp-server
- python314Packages.rope
- python314Packages.pyls-memestra
- python313Packages.spyder
- python314Packages.spyder
- spyder

---
### `aarch64-linux`

  :white_check_mark: 26 packages built:

- nixpkgs-pytools
- python313Packages.nixpkgs-pytools
- python313Packages.pyls-flake8
- python313Packages.pyls-spyder
- python313Packages.pylsp-mypy
- python313Packages.pylsp-rope
- python313Packages.python-lsp-black
- python313Packages.pyls-isort
- python313Packages.python-lsp-server
- python313Packages.rope
- python313Packages.python-lsp-ruff
- python314Packages.nixpkgs-pytools
- python314Packages.pyls-flake8
- python314Packages.pyls-isort
- python314Packages.pyls-memestra
- python314Packages.pyls-spyder
- python314Packages.pylsp-mypy
- python314Packages.pylsp-rope
- python314Packages.python-lsp-black
- python314Packages.python-lsp-ruff
- python314Packages.python-lsp-server
- python314Packages.rope
- python313Packages.pyls-memestra
- python313Packages.spyder
- python314Packages.spyder
- spyder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 23 packages built:

- nixpkgs-pytools
- python313Packages.nixpkgs-pytools
- python313Packages.pyls-flake8
- python313Packages.pyls-isort
- python313Packages.pyls-memestra
- python313Packages.pyls-spyder
- python313Packages.pylsp-mypy
- python313Packages.pylsp-rope
- python313Packages.python-lsp-black
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-server
- python313Packages.rope
- python314Packages.nixpkgs-pytools
- python314Packages.pyls-flake8
- python314Packages.pyls-isort
- python314Packages.pyls-memestra
- python314Packages.pyls-spyder
- python314Packages.pylsp-mypy
- python314Packages.pylsp-rope
- python314Packages.python-lsp-black
- python314Packages.python-lsp-ruff
- python314Packages.python-lsp-server
- python314Packages.rope
