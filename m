From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.siphash24: 1.8 -> 1.9
Date: Thu, 22 Oct 2026 20:30:07 +0000
Message-ID: <562429.c6350633364@nixpkgs.nixlore.dev>
In-Reply-To: <562429@nixpkgs.nixlore.dev>
References: <562429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562429#issuecomment-6350633364
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562429`
Commit: [`750440e2883d8cf10aec45e2576c756511fc1dfb`](https://github.com/NixOS/nixpkgs/commit/750440e2883d8cf10aec45e2576c756511fc1dfb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/750440e2883d8cf10aec45e2576c756511fc1dfb..pull/562429/head))
Merge: [`a3d1dd0cca16d5212490ef84f7913dec045e0c07`](https://github.com/NixOS/nixpkgs/commit/a3d1dd0cca16d5212490ef84f7913dec045e0c07)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39834502233/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hk2i8b0hb4yd7c7c66b09saywq8qalgp-python3.14-siphash24-1.9 \
  /nix/store/avkszrknxvjdz4w80hgmyycydjixv84i-python3.14-genpy-2022.1 \
  /nix/store/2wcsvf1yrlgfk8y7r4iy2pq9v9hnpr0d-python3.13-genpy-2022.1 \
  /nix/store/h385fjig7mpbs7mp9xcpljb9xyxcj1zj-python3.14-loopy-2025.2-dist \
  /nix/store/zf4nm809211nh1zkd94m3bfv1fdchidl-python3.14-devito-4.8.23 \
  /nix/store/yf1rdq6wbr53vkhz03fg76wcvyfs9ysp-python3.13-pytools-2026.1.1-dist \
  /nix/store/869dmyg04846yr6jlmvry46vxi4fkinp-python3.13-pytools-2026.1.1 \
  /nix/store/v1s203cp65lsk2fl31hp9nxasq55k61w-python3.13-devito-4.8.23 \
  /nix/store/6ray893qrixxabss5wjryfc78sbnan8a-python3.13-siphash24-1.9 \
  /nix/store/695wgqjrax43zl9xh8axx7w7q80f049h-python3.14-loopy-2025.2 \
  /nix/store/0q154kzmz1sgiqragqfkasv2gzvkxx4i-python3.14-sasmodels-1.0.12 \
  /nix/store/w2spjd0x11varcyl3sg46ss52lyzip3j-python3.14-pycuda-2026.1-dist \
  /nix/store/zxlz522i1lh1vlvp0l8ckfav1z3bq4l4-python3.14-reikna-0.9.0-dist \
  /nix/store/nz95d1lkmjg946fvvpga76788hcjfk3j-python3.13-pycuda-2026.1 \
  /nix/store/klmwqhk04nz1lpab0i4kk6z8svaiwkii-python3.14-codepy-2025.1-dist \
  /nix/store/as50mvqal620irxvqk4p8nvnbfw8vwd1-python3.14-cgen-2025.1-dist \
  /nix/store/dph3llwp60finq8rb5kswmygwk6vqz9q-python3.13-loopy-2025.2-dist \
  /nix/store/kgcd20cnz4xnxn98mlywdr5l32v9xag2-python3.13-loopy-2025.2 \
  /nix/store/4bqnpxmalw9jk8b9qjw7c2c0jjajcdm7-python3.14-cgen-2025.1 \
  /nix/store/fn2jlyx9sk8vh4sjhp2hr8310pwwb77i-python3.13-codepy-2025.1-dist \
  /nix/store/qad7m3gdw6a2h01isq6v8shwfcdnc3r4-python3.13-pyopencl-2026.1.4-dist \
  /nix/store/gca5p2rx5gl7r0f7qr65cgwda1k2wflj-python3.13-pycuda-2026.1-dist \
  /nix/store/l2ablbkhnp6ifn7ccdj5jn171m6knkjf-python3.13-siphash24-1.9-dist \
  /nix/store/jixrfqfy842nkzcn917jzalk1pwr7l4p-python3.14-pytools-2026.1.1 \
  /nix/store/sy4h5lir9pzln1vbq1lhm82l8nc5rdq5-python3.14-sasmodels-1.0.12-dist \
  /nix/store/p48ndbpwdfs4pnm4nwcza32qpxahn6p3-python3.13-reikna-0.9.0-dist \
  /nix/store/560ia71mjp66wkf6kcq5g1p8xy3fsc90-python3.14-siphash24-1.9-dist \
  /nix/store/g0syjjcc0pz8g781dv5bcpn610551w5l-python3.13-pyopencl-2026.1.4 \
  /nix/store/l2nlasrbg2d3k5i3sxhpyhdixbb2sf17-python3.13-sasmodels-1.0.12 \
  /nix/store/l8qg5iwk6yfhqnxccyvqk1h1xisg8smp-python3.13-sasmodels-1.0.12-dist \
  /nix/store/nbxwlx6y06gfjqy5wnrv7whbadyksj86-python3.13-devito-4.8.23-dist \
  /nix/store/24g2221gkrn6bv6qcc3lkdq9cdz3gss7-python3.14-reikna-0.9.0 \
  /nix/store/p65my53k904mc4vjy2p9v1yhvf016wjp-python3.13-pymbolic-2025.1 \
  /nix/store/7g8bflfkp6y0g9aasm5ndizfi4scv37w-python3.13-cgen-2025.1-dist \
  /nix/store/db7idwffhn7ximjn3klbjr9mdfl15wiy-python3.14-devito-4.8.23-dist \
  /nix/store/qf7gksc6s9j7x2z0b7yyh1jywri94k4r-python3.13-cgen-2025.1 \
  /nix/store/i44s4xsrxlk91653ni55mr1mjlw0y1y4-python3.14-pyopencl-2026.1.4 \
  /nix/store/05ns55q3yr7hiwls9wr19ri70i2a0jrl-python3.14-pycuda-2026.1 \
  /nix/store/xgxvly2bimdzimryjrpgzkb06nmfyaa5-python3.13-genpy-2022.1-dist \
  /nix/store/ijxinb37zi124s21k0vffasgkk86p3vr-python3.14-pymbolic-2025.1 \
  /nix/store/yx04628lx48ib5a1q03vpz6mb2jsw904-python3.14-pytools-2026.1.1-dist \
  /nix/store/xibszvvlfw221jcmhcsc85l8zsr6g88y-python3.14-genpy-2022.1-dist \
  /nix/store/hwjq3240fskjq6q92w01xfj7jz48f01m-python3.14-pyopencl-2026.1.4-dist \
  /nix/store/v6brm49p0i1ymlzk6wm88c5h4nbham9h-python3.13-codepy-2025.1 \
  /nix/store/ybbqncbb2865b212kd7zn3rjxbcji5ns-python3.14-codepy-2025.1 \
  /nix/store/by76gdk4lrdz2jrm7l5qapgwhajjpw2l-python3.13-reikna-0.9.0 \
  /nix/store/68570xc73vjlvz2hsgx1zi175cxr82kc-python3.14-pymbolic-2025.1-dist \
  /nix/store/snyyrj4yaw2szvpgs9h3xm49ziarr81h-python3.13-pymbolic-2025.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4piyavbhpidfa1br11vv4ya3bj43sr4g-python3.13-pycuda-2026.1-dist \
  /nix/store/b5b3xfxxs921q4fd8vnl8pvmhz3wkifw-python3.13-devito-4.8.23 \
  /nix/store/sdq3mp96dld057pvaihjhdzdwi5rcycj-python3.13-codepy-2025.1-dist \
  /nix/store/9yyhp7qj5y64nzgx303y94y8qqy4c21q-python3.13-pycuda-2026.1 \
  /nix/store/l85a8x3s1pld65bnbailrx9apymr9qmq-python3.13-loopy-2025.2 \
  /nix/store/4nymrazc8p8jz733rl5q20dp57vca466-python3.14-loopy-2025.2-dist \
  /nix/store/xjavk3q9j68r4pqw35xj7k900608vb31-python3.14-pycuda-2026.1-dist \
  /nix/store/fz54c28yfw9y5fw5z78apqly1cw3lsik-python3.14-devito-4.8.23-dist \
  /nix/store/gpgh16si69xglixjak8whmgqd6bgnk83-python3.13-pyopencl-2026.1.4-dist \
  /nix/store/ckgiaxv1xgf14aghw5c328lvmqdv2gqm-python3.13-devito-4.8.23-dist \
  /nix/store/5pd4pyfwph91hb0jkf9w9h3pc64xany8-python3.14-pytools-2026.1.1 \
  /nix/store/6adx7ywqk86n8cl77j229wp1gpsq99ga-python3.13-sasmodels-1.0.12 \
  /nix/store/8ppj447rlsqp2w16mk9hsa0pwzh8yi8m-python3.13-sasmodels-1.0.12-dist \
  /nix/store/cizdac1j5459wyqxlq5djqzxhz0068vw-python3.14-reikna-0.9.0-dist \
  /nix/store/gnfb30294sc6fa8lw1jlvkx9gal53pgj-python3.13-pymbolic-2025.1 \
  /nix/store/9a3277vp2wxi6kbkmidfdn7br4h06pxd-python3.13-loopy-2025.2-dist \
  /nix/store/2qarzj1zdb4s7p7d63gb44n6wamh85c1-python3.13-reikna-0.9.0-dist \
  /nix/store/0vpm48iaw32420jl1f717p922khv9sgk-python3.14-pymbolic-2025.1-dist \
  /nix/store/gc05qkbix0k2zjwa7ql3gf35bpkzcv95-python3.13-pyopencl-2026.1.4 \
  /nix/store/bym4c7dnv99y37yzw7nbnr5nywdgdgh6-python3.14-pyopencl-2026.1.4-dist \
  /nix/store/8g0fd1xgy4c5lah2ikm3ldd8vdsrq033-python3.14-codepy-2025.1 \
  /nix/store/d5kqkyi2g30cdxpnbdfavr9r2f8h97z5-python3.14-sasmodels-1.0.12 \
  /nix/store/a6chh26p0f42ddc9paijn091yanlnk2n-python3.14-loopy-2025.2 \
  /nix/store/bwbksqdhknb2b4xsqlc1b8gxhn34kfvx-python3.13-pytools-2026.1.1 \
  /nix/store/lwad65z0qazkjg5qsnf0zz6v12vnphpr-python3.14-genpy-2022.1 \
  /nix/store/ijy4lc3qchl6lvw1004ld0fcpxf6vk4r-python3.13-siphash24-1.9-dist \
  /nix/store/s7r3jmjpnwmsfmjx1incn4i5sd4vxvg1-python3.14-siphash24-1.9-dist \
  /nix/store/4bsh1x9y9s8msb821by1ki7skyy5mz17-python3.13-cgen-2025.1 \
  /nix/store/s5gpz3dqwxv245lg5hws0gv57bwdxc59-python3.13-genpy-2022.1-dist \
  /nix/store/nfh0qbcdxhp72j14sqpmw8sawz3dl709-python3.13-codepy-2025.1 \
  /nix/store/p6b8vjjyfckw1lrkab3bgyrgb7cwlfcs-python3.14-pycuda-2026.1 \
  /nix/store/vhagyw9qa33qsjjwhawql0cfm1vdhs8x-python3.14-reikna-0.9.0 \
  /nix/store/5jin5m301g49axsy4p81vxs1rrdiy052-python3.14-pymbolic-2025.1 \
  /nix/store/7nhdy5kjf62rba993zks2yxpf9qdxbj1-python3.13-pytools-2026.1.1-dist \
  /nix/store/zaq931p22l4j7jzvjcpazh6bzby5giki-python3.14-pyopencl-2026.1.4 \
  /nix/store/llxg0by1v3wlsx2dhry9bhizqbil3ylm-python3.13-reikna-0.9.0 \
  /nix/store/zr30mjc615byxcjj7nzvy6cxw84gnmfs-python3.13-pymbolic-2025.1-dist \
  /nix/store/in6isad0plxcgh5nfxk2q0lzg1fpf35r-python3.14-pytools-2026.1.1-dist \
  /nix/store/swzddy19piqqcsmbxpyp57smgd6farcz-python3.13-siphash24-1.9 \
  /nix/store/402kvnsznrawyjrdd9wd0a8kkql9dqqy-python3.14-siphash24-1.9 \
  /nix/store/dd55d5c70g8bg5n66rns0a2848c7sla6-python3.14-cgen-2025.1-dist \
  /nix/store/mvwvxm7h8wxkybrwb3kiazg8and6pnr8-python3.14-sasmodels-1.0.12-dist \
  /nix/store/9lgibkgsns0fvf7rc5nxwa6zkpcqgs52-python3.14-codepy-2025.1-dist \
  /nix/store/dn2mz85c8gi49fsws45zlz8p3a68wg00-python3.14-devito-4.8.23 \
  /nix/store/g06g5avqk3g119gdms98ppmv49c3yl8j-python3.14-genpy-2022.1-dist \
  /nix/store/5djlmnx8axxfihf779sb63cpn76w7l77-python3.13-cgen-2025.1-dist \
  /nix/store/h8g26ch7vmsvzjv49jvayrj4abvslxqj-python3.14-cgen-2025.1 \
  /nix/store/sc5lkx0nj95141jx78r68k6cygpwvhs2-python3.13-genpy-2022.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kvz3va5ji267sxhv4h2ja8b0kc5h9dmb-python3.14-pytools-2026.1.1-dist \
  /nix/store/iw63bjqxjx33c37ra9yfbd38dk31sww8-python3.14-reikna-0.9.0 \
  /nix/store/rnd6clz37mxdmdrfn2q51h26q4lfc27c-python3.14-pymbolic-2025.1-dist \
  /nix/store/f2j9avy7y5p0nwc2ppvg8r6fa5v4q3sq-python3.13-pymbolic-2025.1-dist \
  /nix/store/k9lqjbladqm4bcm75li7ryf73rxgy3kc-python3.14-codepy-2025.1 \
  /nix/store/i2ybhvi2w5ga2n65vl5dg7zhmqg09igg-python3.13-siphash24-1.9 \
  /nix/store/sdygza6db88ny85ascifh6v8sa3v184z-python3.13-reikna-0.9.0 \
  /nix/store/2y1b90c0rk6jb9qpkhis4s4f1abscp1k-python3.14-codepy-2025.1-dist \
  /nix/store/93bksf8ikg90y7j547lml922i84aly17-python3.13-sasmodels-1.0.12 \
  /nix/store/llyjm58pbxvb2391v1fgwfgnn6w25x20-python3.14-pytools-2026.1.1 \
  /nix/store/la3shxkkvc6b7bbz4yn3jbfrcjwb9g2n-python3.13-codepy-2025.1 \
  /nix/store/a1rsqy0i0axcysy09n5vb27yqzf3nn6h-python3.13-siphash24-1.9-dist \
  /nix/store/5w8jicxrqlxws6v5dl1wwv0x5fmpv0df-python3.14-sasmodels-1.0.12-dist \
  /nix/store/m0z2bdaic4w1d2q4fx5f7czfzknqaqr7-python3.14-loopy-2025.2-dist \
  /nix/store/1pr4q8qh9si5hxwd9v0bqx9hazchgnp6-python3.13-codepy-2025.1-dist \
  /nix/store/p0rykvwf6mw9ddhrvi9jqaq1bsn86kn7-python3.14-sasmodels-1.0.12 \
  /nix/store/i2gfnj2kkz1pp7bacbk6p61g0wak9bnf-python3.13-genpy-2022.1-dist \
  /nix/store/15iksd6rfkd8vmwsdr4ysnqaj5dlpzvk-python3.13-genpy-2022.1 \
  /nix/store/j746ngw3n0krj7d7c1g2qs6gg5lz6v8d-python3.14-siphash24-1.9-dist \
  /nix/store/hljswm12lniahbifzqvafxz7l8177lfc-python3.14-siphash24-1.9 \
  /nix/store/i99lx1c5nmf5k2gimjrji1z6gsdbdzss-python3.13-cgen-2025.1 \
  /nix/store/19c2kxvwh0prlcrxjh11g5kkjpnz4kvq-python3.13-sasmodels-1.0.12-dist \
  /nix/store/18af5gz086hd1lc0rp9nlynbr9f17jws-python3.14-pyopencl-2026.1.4 \
  /nix/store/xabndh7w2wsf3353svfchhxx4ljg6d1n-python3.13-pytools-2026.1.1 \
  /nix/store/g7k2da4axnrmsxcivw2y2yqpyjbz7dw1-python3.14-loopy-2025.2 \
  /nix/store/dr8jhrn624ksvv453k58zh45xvagbahi-python3.13-pymbolic-2025.1 \
  /nix/store/apjhsm5pjdncadkxbzql1s6q3v2bjw6g-python3.13-reikna-0.9.0-dist \
  /nix/store/myv7jrp6hx32wxq8ncdhszsbfdff07xz-python3.13-firedrake-2026.4.1-dist \
  /nix/store/g3byj4c7sm4cx34610y5nylm8av201ff-python3.13-devito-4.8.23 \
  /nix/store/gwhcm4balsff80xpv9nvq68nbabqzldr-python3.13-devito-4.8.23-dist \
  /nix/store/s5acjnmqdp1cyvz4ds8n4yn7dwxv2073-python3.14-firedrake-2026.4.1-dist \
  /nix/store/lcp2mlyxbykn3vj2141vn832ypvimfa5-python3.13-cgen-2025.1-dist \
  /nix/store/kxkihnhl171ak8imr645pfvhil08ijmz-python3.14-devito-4.8.23 \
  /nix/store/mn96pqpa5f4vlrd9x48h54awlagyh5kj-python3.14-firedrake-2026.4.1 \
  /nix/store/69dc1kcxpjq10ab4cm68p6kgbyrdcg6c-python3.13-firedrake-2026.4.1 \
  /nix/store/y2sdbs1vqdjfs2nbrd0rix1nmw0qmx19-python3.13-pytools-2026.1.1-dist \
  /nix/store/qv3ariyjdbs67zmp2d6qjx5bjiiw19z8-python3.14-pymbolic-2025.1 \
  /nix/store/5xym9aa5zc5kf9yzf30jrwb98qfx0ni0-python3.14-genpy-2022.1 \
  /nix/store/5sap8wi84lz37y6i8kldi8gz13vbwsmh-python3.13-pyopencl-2026.1.4 \
  /nix/store/dk1c56bdiq42vlkk68l2sxdjq4267vss-python3.14-cgen-2025.1-dist \
  /nix/store/8ganv5dfxh6yr5k9j29qnxry5rvv4aff-python3.14-devito-4.8.23-dist \
  /nix/store/zlcpl95dxr4p1m0jikfvzm3933s2jqyp-python3.13-pyopencl-2026.1.4-dist \
  /nix/store/y0z1xq84mkarifml66xyi00rayc820zn-python3.14-pyopencl-2026.1.4-dist \
  /nix/store/6k6i7p6q66nxa4ypb4aaanm0szkz2nf2-python3.14-cgen-2025.1 \
  /nix/store/jf5bvv6gaiwqi13sxa7xlrdnyqbr2rx9-python3.13-loopy-2025.2-dist \
  /nix/store/v20py9zfim2s7c0wh1czs2a86xz901l9-python3.14-reikna-0.9.0-dist \
  /nix/store/mwpl6qxp4p9g25lkwkq5kd1s7wq9ng1d-python3.13-loopy-2025.2 \
  /nix/store/d1p2hw8fwghlcpdqxixkxccdjkxh5pvj-python3.14-genpy-2022.1-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.firedrake
- python314Packages.firedrake
- sasview
- xpraWithNvenc

  :white_check_mark: 24 packages built:

- python313Packages.cgen
- python313Packages.codepy
- python313Packages.genpy
- python313Packages.loopy
- python313Packages.pycuda
- python313Packages.pymbolic
- python313Packages.pyopencl
- python313Packages.pytools
- python313Packages.reikna
- python313Packages.devito
- python313Packages.siphash24
- python314Packages.cgen
- python314Packages.codepy
- python314Packages.devito
- python314Packages.genpy
- python314Packages.loopy
- python314Packages.pycuda
- python314Packages.pymbolic
- python314Packages.pyopencl
- python314Packages.pytools
- python314Packages.reikna
- python314Packages.siphash24
- python314Packages.sasmodels
- python313Packages.sasmodels

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python314Packages.firedrake
- python313Packages.firedrake
- sasview
- xpraWithNvenc

  :white_check_mark: 24 packages built:

- python313Packages.cgen
- python313Packages.codepy
- python313Packages.genpy
- python313Packages.loopy
- python313Packages.pycuda
- python313Packages.pymbolic
- python313Packages.pyopencl
- python313Packages.pytools
- python313Packages.reikna
- python313Packages.devito
- python313Packages.siphash24
- python314Packages.cgen
- python314Packages.codepy
- python314Packages.devito
- python314Packages.genpy
- python314Packages.loopy
- python314Packages.pycuda
- python314Packages.pymbolic
- python314Packages.pyopencl
- python314Packages.pytools
- python314Packages.reikna
- python314Packages.siphash24
- python313Packages.sasmodels
- python314Packages.sasmodels

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 24 packages built:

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
- python313Packages.sasmodels
- python313Packages.siphash24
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
- python314Packages.sasmodels
- python314Packages.siphash24
