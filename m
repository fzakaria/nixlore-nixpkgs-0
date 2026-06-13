From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytools: 2026.1 -> 2026.1.1
Date: Sat, 13 Jun 2026 19:09:20 +0000
Message-ID: <531205.c4699504173@nixpkgs.nixlore.dev>
In-Reply-To: <531205@nixpkgs.nixlore.dev>
References: <531205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531205#issuecomment-4699504173
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531205`
Commit: [`8d99da066bd54c5ead98e9879715b3ef46c5dc50`](https://github.com/NixOS/nixpkgs/commit/8d99da066bd54c5ead98e9879715b3ef46c5dc50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d99da066bd54c5ead98e9879715b3ef46c5dc50..pull/531205/head))
Merge: [`4f5f5bd4666998d109e618997fc8412e018a6947`](https://github.com/NixOS/nixpkgs/commit/4f5f5bd4666998d109e618997fc8412e018a6947)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27473109151/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zh8wvwjs2dany9v2bv12qfnlq9kcmxgb-python3.13-loopy-2025.2-dist \
  /nix/store/7my7scsv1fh1cis00airy8ypa0wpf0h4-python3.13-reikna-0.9.0 \
  /nix/store/i6gg6m2hykz979bhv0naj98ps2n2399q-python3.13-pycuda-2026.1-dist \
  /nix/store/0drxk9v29hjdraqysnzijs0bhqmlj2h4-python3.14-loopy-2025.2-dist \
  /nix/store/yfk9j1yyrvnr5f0p7l2nwhf7ihgvqd7a-python3.13-pymbolic-2025.1-dist \
  /nix/store/miszwxvcrpc9b4wd3259n008zvyry314-python3.14-genpy-2022.1-dist \
  /nix/store/hag45gd17vjnk8gpzizq6pkdkd18p8bh-python3.14-pyopencl-2026.1.2-dist \
  /nix/store/7cadppq8r11cwb23vp281c0rqm6a1ji2-python3.13-codepy-2025.1 \
  /nix/store/gyj00jv4i1kwnwa8zlb667icy90a3c79-sasview-6.1.1 \
  /nix/store/3d5qxnxcpcsgvwpdd99921ldivc5a1gq-python3.14-firedrake-2025.10.3 \
  /nix/store/zr2cy02dslvyxjwnpp3lbx6h8ydrdarp-python3.14-pyopencl-2026.1.2 \
  /nix/store/jgfq2c5msl0skhgs4q326anmfhv7412j-python3.13-cgen-2025.1 \
  /nix/store/vy3pv1mb9qmcmxzp8l82wjfy19yz6f64-python3.13-genpy-2022.1 \
  /nix/store/3kr4nplkldb6dslr2wbbzxm3wj1i7ih4-python3.13-pytools-2026.1.1-dist \
  /nix/store/szxlp9a4q01b1s94f0qldbfa75jjs9dw-python3.14-genpy-2022.1 \
  /nix/store/79anvvd3czaqxsbzxw6lva5aama2l2cq-python3.14-devito-4.8.21-dist \
  /nix/store/as9qmr0c3lw8j405pl4ldnmwc63v8963-python3.13-pyopencl-2026.1.2 \
  /nix/store/k9pbx29hr7qiwrrjqsszq5xrl3r30zz2-python3.13-loopy-2025.2 \
  /nix/store/4swp6mjp0b8bsys69kbhhg8mj2s47vzp-python3.13-devito-4.8.21-dist \
  /nix/store/m8851r4dzgwr4xw497bajrvmzzpss0l6-python3.14-cgen-2025.1 \
  /nix/store/30dbjvww7vh5sn49qd5pj0cxwhv78hmw-python3.13-cgen-2025.1-dist \
  /nix/store/fax7kvs2a9y0252lpyx2ld02wmrlbn88-sasview-6.1.1-dist \
  /nix/store/nhzwa30zxf0dsij04n98299g93mc0rms-python3.14-pymbolic-2025.1-dist \
  /nix/store/cddmj5ch0dhk4f9z84gvfnrcj7niv5v6-python3.14-reikna-0.9.0 \
  /nix/store/5mbm9kb6jbj3dkqr5zn0mah22yad3gvg-python3.14-codepy-2025.1 \
  /nix/store/2ds17bx5h7jghfp1bzbw34zf5ccxqadr-python3.14-pytools-2026.1.1-dist \
  /nix/store/192rd16inwjj8jnl6p24fh67qgky911a-python3.14-codepy-2025.1-dist \
  /nix/store/jrijafyws1g4ssqdf96yvrf1zb28ljqx-python3.13-codepy-2025.1-dist \
  /nix/store/5db1gh7i39vzkrdxhjsaj3hjqibbmpfq-python3.14-cgen-2025.1-dist \
  /nix/store/2vd5g3ym5carlkrqqxk4ka31iwpc69a4-python3.14-pymbolic-2025.1 \
  /nix/store/0xcsj4c4mnk71zjr1f0fr1mrqyk3zw6g-python3.14-firedrake-2025.10.3-dist \
  /nix/store/qp483v9gbaxr24qx6bx9gky6qygh16j3-python3.13-firedrake-2025.10.3 \
  /nix/store/bsqvkl520wy83l6fgwmibrkp4frr1sqd-python3.14-pycuda-2026.1-dist \
  /nix/store/cl3dj6381h0skng84hm0zkicc9rm1ns2-python3.13-pymbolic-2025.1 \
  /nix/store/005jv4wyjzim781aaclnhyf9nmbm4632-python3.13-pyopencl-2026.1.2-dist \
  /nix/store/6wg3hrxdl8bg2c3vd6na3kcy2m0nrskj-python3.14-devito-4.8.21 \
  /nix/store/584b6x8ig7c3m42qdwhf1sjbpw0cp0gd-python3.13-devito-4.8.21 \
  /nix/store/591mwp03nn50sy3jy9lbbzl42j7jr7l1-python3.14-reikna-0.9.0-dist \
  /nix/store/syplz4nhlz5ksqjlqwg93d7daahh7ygz-python3.14-pytools-2026.1.1 \
  /nix/store/6a2rh40wcw444iwbvv54pl7hk9g2bkn4-python3.14-pycuda-2026.1 \
  /nix/store/49dh635ji0b7dnp14qcdbnjzg3ccrl1g-python3.13-pytools-2026.1.1 \
  /nix/store/k684rabygrh14znw70cprrw3psjy9p3c-python3.13-pycuda-2026.1 \
  /nix/store/vsjpcgba6wzsz51d1hjcdrxav4b3i76k-python3.14-loopy-2025.2 \
  /nix/store/94z9bmg12wjqn2d64i6vd3sh3v5fg3gv-python3.13-genpy-2022.1-dist \
  /nix/store/6n89xikn0k3sf7qky1pkjk1jizq3bwc1-python3.13-firedrake-2025.10.3-dist \
  /nix/store/6628r33w01h6xcww6s5k39411x04gpb3-python3.13-reikna-0.9.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kyq14wjrz5w7vrr8whddwk004h78jrqb-python3.14-firedrake-2025.10.3 \
  /nix/store/ssm88ns89bw8j70k3wj7g0vkrgqdp97b-python3.13-pycuda-2026.1-dist \
  /nix/store/zg4z32qaxi86xl36wy2sc3vgbfl9jvia-python3.13-pymbolic-2025.1-dist \
  /nix/store/8r53q124z71fx10h7anappps2r67ylyg-python3.14-pycuda-2026.1-dist \
  /nix/store/bzkbljnhskzq9aiwfnz1krnmqddrfcjc-python3.14-genpy-2022.1 \
  /nix/store/ivbl987qqn31b4pnflbif3v69d1ika7f-python3.13-genpy-2022.1-dist \
  /nix/store/kl78nbl0vbirk6za34f5y2ljzalrxqd2-python3.13-loopy-2025.2-dist \
  /nix/store/sacrl9m7ngdgs5rr7b7s3cb90fhcy9gr-python3.13-cgen-2025.1 \
  /nix/store/pyx9fnfhdmrdlqd45ynyb8av6qm2h7d3-python3.14-pyopencl-2026.1.2 \
  /nix/store/swhp6vxrysmww7qvzrr0nqr889z5nh4w-python3.13-reikna-0.9.0 \
  /nix/store/mcpwai6bw4c4a75z8678lgdxwwfljhpv-python3.13-pytools-2026.1.1 \
  /nix/store/67p3s4ry935a8xkbn3xw5526i6j2n7f7-python3.14-pymbolic-2025.1-dist \
  /nix/store/fi6i6i4vgz3514d736k2d3hk8flr3i27-python3.14-pytools-2026.1.1-dist \
  /nix/store/2ah7b3z74blrcnbzgynwsdq00h3v2m2f-python3.14-codepy-2025.1 \
  /nix/store/hkwiwmr3b1vnwqrz2zbqnh8rbjfd3rnl-python3.14-cgen-2025.1-dist \
  /nix/store/c2nva08sbgqdcq657bm9cpfdzl5idr1b-sasview-6.1.1-dist \
  /nix/store/w60wn2684rkk27vyj0xnx3pwz7aji5rb-python3.13-pymbolic-2025.1 \
  /nix/store/3f7yydi9nnynp7vjg5m02vrbdh3hn8jm-python3.14-pymbolic-2025.1 \
  /nix/store/5h5d8mll19hddsyhyhxwi9755qjc5iyj-python3.14-codepy-2025.1-dist \
  /nix/store/hf1r22yac3y2gpprcpq75bgbf6x4ahh5-python3.13-reikna-0.9.0-dist \
  /nix/store/f9i33bj8w66gwhs75x78pfa59bcx9qlp-python3.14-reikna-0.9.0 \
  /nix/store/r24bfx59pbp9f26c08fa816zdyifwssd-python3.14-pyopencl-2026.1.2-dist \
  /nix/store/4fw6flsrx7f4i1wcp8sdiqm9lj6silhg-python3.13-cgen-2025.1-dist \
  /nix/store/m7c7h2m6y2ky2dis0qbdw49ybjik49am-sasview-6.1.1 \
  /nix/store/aifskk210sw8ldy5kqk9ylg56sn326yy-python3.14-reikna-0.9.0-dist \
  /nix/store/af5p0mkgq95f88scjrpl2y5v6gvrdsxg-python3.13-devito-4.8.21 \
  /nix/store/8ddz8bc8jipyk24diipi4b0nqs317xy0-python3.14-pycuda-2026.1 \
  /nix/store/kad94scngl6rzr3gcd8fb1cfqr4v25aa-python3.13-pycuda-2026.1 \
  /nix/store/k7w2d09k7ddlnbj46lqx32mds3qbwaiz-python3.14-firedrake-2025.10.3-dist \
  /nix/store/a2jqmq8cilyjpr120pnzdr7nrykkxpq5-python3.14-loopy-2025.2 \
  /nix/store/sn6jck1nxinxz3c92bn2j40hh9x3d2ac-python3.13-firedrake-2025.10.3-dist \
  /nix/store/3wx44j2f7496b8samlm3pcqhjjqlabw2-python3.13-pytools-2026.1.1-dist \
  /nix/store/b6ap9igvkr8b7n2w9l821bbbd6py5dwn-python3.13-genpy-2022.1 \
  /nix/store/0hz7jkmcy6jj362d5rd050rhw69z6lq0-python3.13-codepy-2025.1 \
  /nix/store/nd2h8dwcjfcyxhaah841cqicgrgj2k0l-python3.14-pytools-2026.1.1 \
  /nix/store/3ng53sbrvd238hjn56qd3i4jp43rld68-python3.14-genpy-2022.1-dist \
  /nix/store/b98gfrmxisgg4gpkh3xgvz2z8bik7a88-python3.14-devito-4.8.21 \
  /nix/store/8d3wmvcpz56y2yk8g41b2m5sgcl4hys7-python3.13-pyopencl-2026.1.2-dist \
  /nix/store/xbm6dwmjh4g5jvcwxnj9r9csglc0l38p-python3.13-loopy-2025.2 \
  /nix/store/jqiqw5iz4ql6dhc54v144bm2i2hjnv4g-python3.14-devito-4.8.21-dist \
  /nix/store/88z3n3cn35sfsa8fdc5mmpqgx1aj6hwm-python3.13-devito-4.8.21-dist \
  /nix/store/q4fdwm6xx26gfkwn4kzhmy2fnr1hpwg9-python3.13-firedrake-2025.10.3 \
  /nix/store/nzgkcq7jywavyzj9hgg5aqzp7k4dvhz6-python3.13-codepy-2025.1-dist \
  /nix/store/x3y8lwks3mli5mgzs28zw0jfgbalvbl9-python3.13-pyopencl-2026.1.2 \
  /nix/store/n5fmci18z1w3wl1ph9811k8g833f9jlk-python3.14-cgen-2025.1 \
  /nix/store/gmc0b6bgmbr98ji1k92bbpjb00525fav-python3.14-loopy-2025.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/k7w303zq70y46a2yf70jm2h8ff1z2qr4-python3.13-reikna-0.9.0-dist \
  /nix/store/04lahd6brmwzqzjq63yqszfagqajbp6h-python3.14-pytools-2026.1.1 \
  /nix/store/l7vaicvja21ayv8a198r5r7cpnc97d5c-python3.14-genpy-2022.1 \
  /nix/store/daj8570n3m9ld2wm7bgqkmvk4zln93vs-python3.14-reikna-0.9.0 \
  /nix/store/c6vz8vsb7gnqjnjs1a1kln4rgiajig07-python3.13-loopy-2025.2 \
  /nix/store/ggp9vrlb2iz7v5b94a3hkw0db9z5p9dc-python3.13-devito-4.8.21 \
  /nix/store/pcvd8888zmn5gcaxqc24cmby8s7q57z5-python3.13-pytools-2026.1.1 \
  /nix/store/7hyig14jj7cs5kmnawia1nv6qld3dydf-python3.13-codepy-2025.1-dist \
  /nix/store/fj4ak4i5p8ynzw2lvbi5y17yb3zragw8-python3.14-pyopencl-2026.1.2-dist \
  /nix/store/q55m7f4jl5q4ga1cy0whh4wn0r4cmlli-python3.14-devito-4.8.21-dist \
  /nix/store/5asf078kimxxxymxllrkymz5y4cb8d45-python3.14-pymbolic-2025.1-dist \
  /nix/store/29359bix64lqk61a9sdhhihksjgd9msh-python3.13-cgen-2025.1 \
  /nix/store/35bgvls43amlchsqnh680h62a93fasxi-python3.14-cgen-2025.1-dist \
  /nix/store/0697s4fyjgy0a98x9fvhkh34l1h8wy1c-python3.13-codepy-2025.1 \
  /nix/store/cdgq8x5xrpfzn2n1p1ib8s1c43aky1kd-python3.14-cgen-2025.1 \
  /nix/store/7gx2aw0ngjqfym49khzvj0l9iif8nn3q-python3.13-pymbolic-2025.1 \
  /nix/store/31q4kxxk2y6hgn92s0fv4007bhl2qs5g-python3.13-pyopencl-2026.1.2-dist \
  /nix/store/0r29gpnb8g8qjcgc66xh6ilpv0f3gy6g-python3.14-codepy-2025.1-dist \
  /nix/store/54hs4cm6w824j6m636qr5i7p3k25wf4d-python3.14-pyopencl-2026.1.2 \
  /nix/store/b34fgnabjhh25smk098wq7whr3mrf6zp-python3.14-loopy-2025.2 \
  /nix/store/3rx7yg12w7nzikd71ahr74fda9i5l4vj-python3.13-pymbolic-2025.1-dist \
  /nix/store/i6byi9r40r4za9a9i73k83vdl6f97cl1-python3.13-reikna-0.9.0 \
  /nix/store/wrk2ask892279f5jahrhy425n4v7d5q4-python3.14-loopy-2025.2-dist \
  /nix/store/ibq6pldn9kw6mldz07k94iyc0z2jc24z-python3.13-pytools-2026.1.1-dist \
  /nix/store/1ka23mjfp476il87gqk2m10apy40h0ni-python3.13-genpy-2022.1 \
  /nix/store/sr9yj6h6j7c44pfkjpxh91r6psz42pi8-python3.14-reikna-0.9.0-dist \
  /nix/store/4ssjsnxmh5wbfc59kh6syn9d4sxj3nc3-python3.14-devito-4.8.21 \
  /nix/store/h8xw9xry1yhvpn8r34s6m9np87zn7693-python3.14-genpy-2022.1-dist \
  /nix/store/j6f352apz0ksvsqm2lbsdx88mqk72whh-python3.14-pymbolic-2025.1 \
  /nix/store/r5ky2xli09xg5ajqcn2a9iycr0sqqsnq-python3.13-genpy-2022.1-dist \
  /nix/store/k8xdq1rpgyapwl6i7snxf484d360bp63-python3.13-pyopencl-2026.1.2 \
  /nix/store/j8z6f6ypylf42m22fzx86k7ngb0062y0-python3.13-loopy-2025.2-dist \
  /nix/store/x15p89s1hb5a72jmcrfnw89w12kpx5hh-python3.14-pytools-2026.1.1-dist \
  /nix/store/qs81ax4hvjby6yr1k5ngyzg5xk59cvpm-python3.14-codepy-2025.1 \
  /nix/store/wvsbzqq57mkkpa548662aibaqp30qd8x-python3.13-devito-4.8.21-dist \
  /nix/store/hk7ml42kxzzxiskgm8l0vid9i1pdk7zl-python3.13-cgen-2025.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4y19vxgx24j19wqpdq2zy5nmx2zfjgnx-python3.14-pytools-2026.1.1-dist \
  /nix/store/9nkl5vn8h1xc035znjh7p3h7ir1jfqk7-python3.14-reikna-0.9.0 \
  /nix/store/gn5scg494yz25dyf5j2x572kag28gpf9-python3.14-pymbolic-2025.1-dist \
  /nix/store/1yp3sv96ppxr7mig2jnc7l7h32ckp2pn-python3.13-pymbolic-2025.1-dist \
  /nix/store/d9cajd1dwlca68x6ahyrdjdilybwh1vb-python3.14-codepy-2025.1 \
  /nix/store/xc8k637ngbr620r24mrz0kznwg1bmzsp-python3.13-reikna-0.9.0 \
  /nix/store/iywrbkzang2zfdjvm4hqsgjp7hi2cp00-python3.14-codepy-2025.1-dist \
  /nix/store/v4f21yd452bhhdvf705pc1xviprvx03h-python3.14-pytools-2026.1.1 \
  /nix/store/l5idn37vjizgxwqpadapd2inacdqp2bl-python3.13-codepy-2025.1 \
  /nix/store/85qgisl8zawiiqm4fsp0wcsdxb3pcykr-python3.14-loopy-2025.2-dist \
  /nix/store/shdn6100mzc0khvpngnv7gmb7yfwx53f-python3.13-codepy-2025.1-dist \
  /nix/store/46ccgb2jgn4v06841hpmsfbvrzrd15c4-python3.13-genpy-2022.1-dist \
  /nix/store/z9r3d5jazw784jmqrlda535rmqapcpa5-python3.13-genpy-2022.1 \
  /nix/store/dc63sjkkn4gflkdi4cx400m1xfczw0rk-python3.13-cgen-2025.1 \
  /nix/store/xw0vnxb1vhznywafwy4x9nvq2pnk6q68-python3.14-pyopencl-2026.1.2 \
  /nix/store/jz3fqsa3yaq2fcr9h83a7ci7kda0y1wq-python3.13-pytools-2026.1.1 \
  /nix/store/pk1dijr1gha61yrxwwsivkyng7wdkpyi-python3.14-loopy-2025.2 \
  /nix/store/pfa44m6k2nrvnddshhiy084kc0w051ba-python3.13-pymbolic-2025.1 \
  /nix/store/gb4xqmlb3g6r631dxb41cpi2cfwmifrb-python3.13-reikna-0.9.0-dist \
  /nix/store/p8mbd777sm5kvd1c6qmkv2bak5xknl0l-python3.13-firedrake-2025.10.3-dist \
  /nix/store/im5i3w7bh2hag6jvf62b3jvjkn8mkd3r-python3.13-devito-4.8.21 \
  /nix/store/3rz37gnjl3g2pz5jq18jm5l5ifw9cffa-python3.13-devito-4.8.21-dist \
  /nix/store/mww8mgywjx2brjjna9pc42n2gf72wfjk-python3.14-firedrake-2025.10.3-dist \
  /nix/store/2pj7zhgm88l80lpz8sny3ljzq9rshhyr-python3.13-cgen-2025.1-dist \
  /nix/store/qd1y71xk67z7k1k94glydmi2zpiixvn3-python3.14-devito-4.8.21 \
  /nix/store/hhm5003qlvg2b6k1mlmknmikjh5z1vbj-python3.14-firedrake-2025.10.3 \
  /nix/store/ba53j6bbsm7rfbqca9x30xm70809km8z-python3.13-firedrake-2025.10.3 \
  /nix/store/vbz1hf7cfhdab3iyv93cxfgrql3133bi-python3.13-pytools-2026.1.1-dist \
  /nix/store/gwmrdbhhy5rldfj6k6lhb2414a2vpii8-python3.14-pymbolic-2025.1 \
  /nix/store/klf4cfjb1xfz0pj8707vvgwlx6y7d2zr-python3.14-genpy-2022.1 \
  /nix/store/09j2zxrp0ni2fz55lmxl22mj9cnirb30-python3.13-pyopencl-2026.1.2 \
  /nix/store/4jhw0626s4ln55f6l7m534hcjfp11p52-python3.14-cgen-2025.1-dist \
  /nix/store/447djqjrlwwgiafkn11h4xwqaxkf3gas-python3.14-devito-4.8.21-dist \
  /nix/store/zzzkqys03xig30hdv9cpjxv2h470yfkn-python3.13-pyopencl-2026.1.2-dist \
  /nix/store/n2dj7q8vlxs2dwn4hdidlc153vrbwcda-python3.14-pyopencl-2026.1.2-dist \
  /nix/store/dachrx160ax49cxjcalrmgj8fa00ixrf-python3.14-cgen-2025.1 \
  /nix/store/fbd3ags4dvf36g7rh13b68mf8lvmk0ks-python3.13-loopy-2025.2-dist \
  /nix/store/rhcjkzh3dqnnld49c38qkyq1hw3py3i0-python3.14-reikna-0.9.0-dist \
  /nix/store/rkly87h8z33pxgn9c6phr2gmh07sx1ic-python3.13-loopy-2025.2 \
  /nix/store/lrcsw7pclmwfhlszqy9342rllc5kr6hd-python3.14-genpy-2022.1-dist
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- xpraWithNvenc
:white_check_mark: 23 packages built:

- python313Packages.cgen
- python313Packages.codepy
- python313Packages.devito
- python313Packages.firedrake
- python313Packages.genpy
- python313Packages.loopy
- python313Packages.pycuda
- python313Packages.pymbolic
- python313Packages.pyopencl
- python313Packages.pytools
- python313Packages.reikna
- python314Packages.cgen
- python314Packages.codepy
- python314Packages.devito
- python314Packages.firedrake
- python314Packages.genpy
- python314Packages.loopy
- python314Packages.pycuda
- python314Packages.pymbolic
- python314Packages.pyopencl
- python314Packages.pytools
- python314Packages.reikna
- sasview

---
### `aarch64-linux`
:x: 1 package failed to build:

- xpraWithNvenc
:white_check_mark: 23 packages built:

- python313Packages.cgen
- python313Packages.codepy
- python313Packages.devito
- python313Packages.firedrake
- python313Packages.genpy
- python313Packages.loopy
- python313Packages.pycuda
- python313Packages.pymbolic
- python313Packages.pyopencl
- python313Packages.pytools
- python313Packages.reikna
- python314Packages.cgen
- python314Packages.codepy
- python314Packages.devito
- python314Packages.firedrake
- python314Packages.genpy
- python314Packages.loopy
- python314Packages.pycuda
- python314Packages.pymbolic
- python314Packages.pyopencl
- python314Packages.pytools
- python314Packages.reikna
- sasview

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 18 packages built:

- python313Packages.cgen
- python313Packages.codepy
- python313Packages.devito
- python313Packages.genpy
- python313Packages.loopy
- python313Packages.pymbolic
- python313Packages.pyopencl
- python313Packages.pytools
- python313Packages.reikna
- python314Packages.cgen
- python314Packages.codepy
- python314Packages.devito
- python314Packages.genpy
- python314Packages.loopy
- python314Packages.pymbolic
- python314Packages.pyopencl
- python314Packages.pytools
- python314Packages.reikna

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- sasview
:white_check_mark: 20 packages built:

- python313Packages.cgen
- python313Packages.codepy
- python313Packages.devito
- python313Packages.firedrake
- python313Packages.genpy
- python313Packages.loopy
- python313Packages.pymbolic
- python313Packages.pyopencl
- python313Packages.pytools
- python313Packages.reikna
- python314Packages.cgen
- python314Packages.codepy
- python314Packages.devito
- python314Packages.firedrake
- python314Packages.genpy
- python314Packages.loopy
- python314Packages.pymbolic
- python314Packages.pyopencl
- python314Packages.pytools
- python314Packages.reikna
