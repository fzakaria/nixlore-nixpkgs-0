From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-whiskers: 2.9.0 -> 2.10.0
Date: Tue, 24 Nov 2026 05:44:04 +0000
Message-ID: <592269.c7123222966@nixpkgs.nixlore.dev>
In-Reply-To: <592269@nixpkgs.nixlore.dev>
References: <592269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592269#issuecomment-7123222966
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592269`
Commit: [`1da3bc4817eb076e1d448a80f056f7fc87625516`](https://github.com/NixOS/nixpkgs/commit/1da3bc4817eb076e1d448a80f056f7fc87625516) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1da3bc4817eb076e1d448a80f056f7fc87625516..pull/592269/head))
Merge: [`d49b15693402daa36d0961449d7cf41dde8d6ae8`](https://github.com/NixOS/nixpkgs/commit/d49b15693402daa36d0961449d7cf41dde8d6ae8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45334334703/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3948i2cq0k0jjf7r9kbzvngsk4wkzkr5-catppuccin-cursors-2.0.0-latteMaroon \
  /nix/store/8j9p38rpfcr0x6v6jch2yg1kl2qva441-catppuccin-cursors-2.0.0-frappeFlamingo \
  /nix/store/g01hwx16ja0ffsam6y9zqpvnnwmaldbs-catppuccin-cursors-2.0.0-macchiatoMaroon \
  /nix/store/07i53im4i5nv097pyhin54rm4g2xz5w8-catppuccin-cursors-2.0.0-mochaTeal \
  /nix/store/xflymrv56vwjmzyjjm7r4dbd98jx5wvm-catppuccin-cursors-2.0.0-lattePeach \
  /nix/store/iz0hidjpn9ij5dhavnjiav2pkzg3s42b-catppuccin-cursors-2.0.0-mochaMauve \
  /nix/store/7722n8ag48yfjbh8x2y1s5l0xxha4iqy-catppuccin-cursors-2.0.0-latteRosewater \
  /nix/store/6m6w0adrk6yr04375wa71hd9hssw3dl3-catppuccin-cursors-2.0.0-frappePeach \
  /nix/store/6x8m37psmfqg80n3nk6gqgad1hj2ddb3-catppuccin-cursors-2.0.0-frappeMaroon \
  /nix/store/xbfsydm6lzchq87svm0bijzfs6n1d5rw-catppuccin-cursors-2.0.0-mochaMaroon \
  /nix/store/6khhga51vjn6g3b2pv2vapxhybi0wdci-catppuccin-cursors-2.0.0-macchiatoMauve \
  /nix/store/mxrxxlzj4ry2yw05ili5i0d7nlq6ngvx-catppuccin-cursors-2.0.0-latteFlamingo \
  /nix/store/80pfrc80jz3lxwg5vs43hj67h2if06jv-catppuccin-cursors-2.0.0-macchiatoRosewater \
  /nix/store/r0clrai6j00pw0lyxdp52sl1lw308bhz-catppuccin-cursors-2.0.0-latteSapphire \
  /nix/store/kagddmqk1izz1wsmyivjhzkzlahcm5id-catppuccin-cursors-2.0.0-latteSky \
  /nix/store/y9qhy01y1lwxn0magsdqfavd2rlxqy63-catppuccin-cursors-2.0.0-macchiatoBlue \
  /nix/store/dks2kqqq3idd1csk2wji86bnlc2zy6cq-catppuccin-cursors-2.0.0-macchiatoPink \
  /nix/store/ksxxpjznb2r0syrx4c9x6409ag07w9bc-catppuccin-cursors-2.0.0-frappeYellow \
  /nix/store/wycsjfbrzir3c2adziq71rxq4c2vrkwr-catppuccin-cursors-2.0.0-latteRed \
  /nix/store/f7i308f80zk7awi9w8na5mm07s4nx934-catppuccin-cursors-2.0.0-mochaLight \
  /nix/store/6br8svmjik5c0ykpnz5c9ldbf6j44v9n-catppuccin-cursors-2.0.0-frappeLavender \
  /nix/store/pnz99i47rfgbwq3fikhbpygmxyf58j09-catppuccin-cursors-2.0.0-macchiatoFlamingo \
  /nix/store/jyvxhj9nv771fg98xy0j5b839f6cg7wk-catppuccin-cursors-2.0.0-latteGreen \
  /nix/store/r2k040x7ik2n4q4ikg5byl48xidwky56-catppuccin-cursors-2.0.0-macchiatoLavender \
  /nix/store/immhmm5k45x0paybl8kp56wyn70vvix2-catppuccin-cursors-2.0.0-mochaPeach \
  /nix/store/73sd61c6mzw1whskz8wrm16y88kj8lpn-catppuccin-cursors-2.0.0-mochaLavender \
  /nix/store/7fhn1mwjzqimrpdcyil6w257qinry5hi-catppuccin-cursors-2.0.0-frappeRed \
  /nix/store/7wninf1idfqlmnglxykrkrx92vjjkidl-catppuccin-cursors-2.0.0-latteLight \
  /nix/store/14frh6d103h82spmqq1pidrj5646g30q-catppuccin-cursors-2.0.0-macchiatoRed \
  /nix/store/z7b3f192almvrlbrv62nga5bfkcybr8d-catppuccin-cursors-2.0.0-lattePink \
  /nix/store/a94r0ghsviyf1mmhf3qmv0dw1f627dc9-catppuccin-cursors-2.0.0-latteDark \
  /nix/store/blzq77xcr34lilc96kfbv0cbrnq92vdb-catppuccin-cursors-2.0.0-mochaRosewater \
  /nix/store/4wj5qiqfq59kcgkh9fx5fxykdw7pdvv5-catppuccin-cursors-2.0.0-frappeLight \
  /nix/store/gam6dyvybzsvibd0410ggjy9xxhi1zmw-catppuccin-cursors-2.0.0-macchiatoGreen \
  /nix/store/1pa36gbhqsjmybzj46h2d842h16c0kpq-catppuccin-cursors-2.0.0-mochaGreen \
  /nix/store/zi23jj1912dlx0h0vdfkzs99h0r1gb3v-catppuccin-cursors-2.0.0-mochaSky \
  /nix/store/q1r4k1gpf9qxfanz5ybwl58qj4l4nsj6-catppuccin-cursors-2.0.0-macchiatoSky \
  /nix/store/4xajbgd4qjv086lbzyhnrp70zr3f8c6f-catppuccin-cursors-2.0.0-frappeSky \
  /nix/store/cp9lkw722dqlzb9pdxzjkrps2m0z3h7d-catppuccin-cursors-2.0.0-frappeMauve \
  /nix/store/fcriv3254z0rkmni24p1nng89b9zm7n1-catppuccin-cursors-2.0.0-frappeGreen \
  /nix/store/k109jfnchmwv3v9ngfvrymrvc8bb8cyl-catppuccin-cursors-2.0.0-mochaYellow \
  /nix/store/3zl0kk0mzkbal7vkdzjz8mx5fb47gr9b-catppuccin-cursors-2.0.0-macchiatoSapphire \
  /nix/store/77761bs5bf7sg7fkp1fkh945gscx1fbj-catppuccin-cursors-2.0.0 \
  /nix/store/ah2gmhyayz8c4v41bp2apkyksbf9wfnx-catppuccin-cursors-2.0.0-mochaDark \
  /nix/store/wmf40s8z7z7ddmxjfg1whnfnz873pv9s-catppuccin-cursors-2.0.0-mochaRed \
  /nix/store/9z9dbp31rzpmjqq3fnx0i9aln46jgcdq-catppuccin-cursors-2.0.0-frappeDark \
  /nix/store/a7brnxg9f1zx6w0jcmg7m2qspr7il9np-catppuccin-cursors-2.0.0-mochaPink \
  /nix/store/63lffrb9vk85c55f0frs2c4bd2j3wxdy-catppuccin-sddm-1.1.2 \
  /nix/store/gk5ld29nr69kamh0cskfi0zki3nmw3vr-catppuccin-cursors-2.0.0-latteYellow \
  /nix/store/9npyq5abhma1zcsil3qmzdj7gj799csw-catppuccin-cursors-2.0.0-frappePink \
  /nix/store/rq2600a1piksqaqsm61ihns79s3fx03d-catppuccin-cursors-2.0.0-macchiatoLight \
  /nix/store/5rs1f0dhprfx2bg2cl0a43j1s30sk2np-catppuccin-cursors-2.0.0-mochaFlamingo \
  /nix/store/69lhcv3yn9sqgwgfginc7ff4v8163j7q-catppuccin-cursors-2.0.0-macchiatoDark \
  /nix/store/ph9nvkhghy783x5kzb6ds2iz992mqqxi-catppuccin-cursors-2.0.0-macchiatoTeal \
  /nix/store/v0ws1fys4paax7gqs01725yg6hbwskh3-catppuccin-cursors-2.0.0-mochaSapphire \
  /nix/store/qixlw97178pip16ii1sgf277mrhqxhpf-catppuccin-cursors-2.0.0-frappeRosewater \
  /nix/store/72nx13r3f3aaz22q56ww6j7zc0wxz5ra-catppuccin-cursors-2.0.0-latteLavender \
  /nix/store/h0qcz2zgmdkl1g676lgng3fir8dp3dy7-catppuccin-cursors-2.0.0-latteBlue \
  /nix/store/w2980kslajb8iy7iicq521iq8zph65mm-catppuccin-cursors-2.0.0-macchiatoPeach \
  /nix/store/snqi5qlhimshfylqz94b3wbr26v2q5zx-catppuccin-cursors-2.0.0-frappeBlue \
  /nix/store/aiqn68as4qx80v9gy3xl9myp6qijbjkw-catppuccin-cursors-2.0.0-latteTeal \
  /nix/store/3q1k1s9f4sh6bdyrgwkz9d2wxa8r4rkw-catppuccin-cursors-2.0.0-frappeSapphire \
  /nix/store/z4y3ijzya5wssw7zpan2whwrmrbc5p21-catppuccin-cursors-2.0.0-frappeTeal \
  /nix/store/c94iwpp1png0f38fqic1b0pknlj08brk-catppuccin-cursors-2.0.0-mochaBlue \
  /nix/store/pslzvmqqmdwp56bxq0860bipwraqiyx8-catppuccin-cursors-2.0.0-macchiatoYellow \
  /nix/store/rkf1flc1vc49ypsir9pvmwqayxshf2bk-catppuccin-cursors-2.0.0-latteMauve \
  /nix/store/slhsv48n5hvqi59vmbjfz57b7fps1020-catppuccin-whiskers-2.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3whsw781zhwdwxm319d11339n95i2brw-catppuccin-cursors-2.0.0-latteTeal \
  /nix/store/xq96rhnrf8ddf6d8dcqmvv2f1q8jqcwi-catppuccin-cursors-2.0.0-macchiatoYellow \
  /nix/store/1cy26k8xnblfxyav7mwym74543zrykjy-catppuccin-cursors-2.0.0-frappeTeal \
  /nix/store/h6ladav9mi0x76bkr6hvpwwksbgvaxzw-catppuccin-cursors-2.0.0-mochaDark \
  /nix/store/06y26h9i986c2dx67xm8wvyy0mhmk0m6-catppuccin-cursors-2.0.0-macchiatoRed \
  /nix/store/mnbq6qaa4b7ma8xa9nf9sqix8fcb2zil-catppuccin-cursors-2.0.0-latteSky \
  /nix/store/91m076w07bi6wlaf47yg9g0hkzl9v3lk-catppuccin-cursors-2.0.0-frappeSapphire \
  /nix/store/0cags005kcpk79zmlzx3c7mm929mvc98-catppuccin-cursors-2.0.0-mochaYellow \
  /nix/store/kiynfzf7azd7ssg1c0k1vnwvps0hih7x-catppuccin-cursors-2.0.0-frappeLight \
  /nix/store/km4n3mg0r0jb4ncg8zrcli0vqlln7vj6-catppuccin-cursors-2.0.0-frappeFlamingo \
  /nix/store/kc58cs2kd8yki62p0hbwxyv3sgcpwf3s-catppuccin-cursors-2.0.0-macchiatoBlue \
  /nix/store/m85a68mc536v9fv3a1qv1vcwlmg1xyl8-catppuccin-cursors-2.0.0-macchiatoTeal \
  /nix/store/79i9wb119sc750qw0g6i2160rglzcbq9-catppuccin-cursors-2.0.0-frappePink \
  /nix/store/l86g2z7k60pigjpxjdjhdgshcw1lbcnl-catppuccin-cursors-2.0.0-frappeLavender \
  /nix/store/dslqmhzmi0j77rw2iw59bsh17dcvmhb6-catppuccin-cursors-2.0.0-latteMaroon \
  /nix/store/1i96gpzi0456id8f1ljyq16r80lkyjbl-catppuccin-cursors-2.0.0-macchiatoFlamingo \
  /nix/store/cq1nwm40q5v5npa5ff7rm1i8xbrkv12f-catppuccin-cursors-2.0.0-macchiatoGreen \
  /nix/store/d1zi9m1mgpp8fnank4xshv0da7gc9f33-catppuccin-cursors-2.0.0-mochaSky \
  /nix/store/6rkxvny66wx6idrzdf4vzm0mpmp6x5ph-catppuccin-cursors-2.0.0-latteSapphire \
  /nix/store/bi8z9ln4f8j3b7bfh6xrr8ljic6v3zf0-catppuccin-cursors-2.0.0-latteRed \
  /nix/store/qnc8a0kkg7zkgv1ighbjmspq1fhi5csf-catppuccin-cursors-2.0.0-macchiatoLavender \
  /nix/store/aambbk9zck8gchfn3gx99rbnv1xsghk0-catppuccin-sddm-1.1.2 \
  /nix/store/j40yl05lbalwplj2mm65sa9hh0vxpr8b-catppuccin-cursors-2.0.0-mochaRosewater \
  /nix/store/lzwzi3za12s1nbnfy837j3rg0zxzhbb8-catppuccin-cursors-2.0.0-frappeRed \
  /nix/store/rj742q0q18wmzlc6pi5bj97ljs2ybwv7-catppuccin-cursors-2.0.0-macchiatoPeach \
  /nix/store/2zji31y24gl3hhspyx85dlvr8hwgpf0x-catppuccin-cursors-2.0.0-latteDark \
  /nix/store/4bq761qm68dy7yxh067qgxc1zl4d15p4-catppuccin-cursors-2.0.0-frappeMaroon \
  /nix/store/9b73gwryr924gxgnq5aci0b2qf7ymgyr-catppuccin-cursors-2.0.0-frappeGreen \
  /nix/store/c4h5lcra96bn1gvxvr4mjnjgz27xrfbh-catppuccin-cursors-2.0.0-lattePink \
  /nix/store/a6a1gkbclq3ixmxcvmhial5fnh0si429-catppuccin-cursors-2.0.0-frappeYellow \
  /nix/store/ch742k1vcxf25ff3ngjlrq14jiklwg1c-catppuccin-cursors-2.0.0-latteBlue \
  /nix/store/hicfri6kdi3q7zkas4yvjqxi3ln2azr5-catppuccin-cursors-2.0.0-macchiatoMaroon \
  /nix/store/99lbxyd227j1hlry6zd85ggsvl7l2hzg-catppuccin-cursors-2.0.0-mochaMauve \
  /nix/store/8xpm3xix1v40fq1flgj9jnq72f9avcrm-catppuccin-cursors-2.0.0-macchiatoSapphire \
  /nix/store/xhj0bh85hmaa98zx3lik976hpjp3217l-catppuccin-cursors-2.0.0 \
  /nix/store/xsr6baci18s2gb9hjl47lvq3sjsy06iq-catppuccin-cursors-2.0.0-mochaPeach \
  /nix/store/kl2ldq2wlnjpgq9bx5bq6vf3maxsb77y-catppuccin-cursors-2.0.0-latteLavender \
  /nix/store/dc5q8x26qmq986av9js316z91ky05hk8-catppuccin-cursors-2.0.0-macchiatoLight \
  /nix/store/rd4pc5kfsxxw2wgc3n5r0pdxvdq79kjj-catppuccin-cursors-2.0.0-mochaLight \
  /nix/store/pdnsynl42iihajhrnq1rh85ra3skd3hj-catppuccin-cursors-2.0.0-macchiatoRosewater \
  /nix/store/0rbp077xlhmrmdlg815lqrcaqd58qbhj-catppuccin-cursors-2.0.0-frappeRosewater \
  /nix/store/0x7nqa76l57r1xia19k2d6zv72pbavng-catppuccin-cursors-2.0.0-latteMauve \
  /nix/store/k95f0f2q40y36kivm89bm1dwqdvkfmjx-catppuccin-cursors-2.0.0-mochaSapphire \
  /nix/store/5drwwl3z4rjdjz72k43krkxvgb6q8v8l-catppuccin-cursors-2.0.0-mochaRed \
  /nix/store/dfcbh9716biway4mywh5xxagkhk5rvh0-catppuccin-cursors-2.0.0-latteFlamingo \
  /nix/store/aykpj4wvkhxc1sk94sa73h84n6fzrsvm-catppuccin-cursors-2.0.0-mochaMaroon \
  /nix/store/9gy3n2bz0c7k0nllvy2inpwjb29xlgvp-catppuccin-cursors-2.0.0-lattePeach \
  /nix/store/yvglb169wv3vb7807i68f0w4p7biw26a-catppuccin-cursors-2.0.0-mochaLavender \
  /nix/store/pqs5sk2jx98ip2qqy7fgsf6cz6vzvs68-catppuccin-cursors-2.0.0-frappeDark \
  /nix/store/jv0cdaw2x25xhy3an2pf66rf7j7rjqnc-catppuccin-cursors-2.0.0-macchiatoDark \
  /nix/store/55xwhfk6iymr6qwfkf90p58a8skvmm35-catppuccin-cursors-2.0.0-latteYellow \
  /nix/store/pd4l42fs28aqfmc4r7m1hhcla5dkmcp9-catppuccin-cursors-2.0.0-macchiatoMauve \
  /nix/store/2505g8cb02i4ndsk5vz5pd0ryass0hr5-catppuccin-cursors-2.0.0-frappeBlue \
  /nix/store/q3zgkjwkq1j5iz3g89ryh93m4zsky98f-catppuccin-cursors-2.0.0-mochaPink \
  /nix/store/iryjcz3l35cgy2ysc0r4y4dx9if70hll-catppuccin-cursors-2.0.0-latteRosewater \
  /nix/store/ckbq201bzhlia032s81r6g19inaxbz5q-catppuccin-cursors-2.0.0-frappePeach \
  /nix/store/l2kjavpx0mbgg9im268zn3jq9z2i4s41-catppuccin-cursors-2.0.0-mochaTeal \
  /nix/store/p8i471yy1w8980ims7gici1dy0fhwn63-catppuccin-cursors-2.0.0-mochaGreen \
  /nix/store/66zsw98ni5r9ixmbx07figm4rgv4rmxi-catppuccin-cursors-2.0.0-frappeMauve \
  /nix/store/kyrgli2q54qbssyh2pr6csn1189fmkll-catppuccin-cursors-2.0.0-macchiatoPink \
  /nix/store/p009q9ibvzwh2k3av7l7k99fxg79grh2-catppuccin-whiskers-2.10.0 \
  /nix/store/ywhy7rfghfsqdnkzfivc64rmij729yzx-catppuccin-cursors-2.0.0-mochaBlue \
  /nix/store/643ai5bzkzf53581gi3p5s27hadidfql-catppuccin-cursors-2.0.0-mochaFlamingo \
  /nix/store/fwzdn2mm7bdfaz4xn7l8lnhbg6akp26s-catppuccin-cursors-2.0.0-frappeSky \
  /nix/store/j5p3mwk98a38n9p1ilgf89j95fik9las-catppuccin-cursors-2.0.0-macchiatoSky \
  /nix/store/6h8h8iia9ly9343a1fnfncl866qq32hg-catppuccin-cursors-2.0.0-latteGreen \
  /nix/store/cs48a9rmpgxn0n6d6nvvsp8fazvma3d3-catppuccin-cursors-2.0.0-latteLight
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rkwrc11j9mjr358a8vyzhm9nclzh79cq-catppuccin-whiskers-2.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- catppuccin-whiskers
- catppuccin-sddm
- catppuccin-cursors

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- catppuccin-whiskers
- catppuccin-sddm
- catppuccin-cursors

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- catppuccin-whiskers
