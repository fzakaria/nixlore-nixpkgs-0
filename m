From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.configargparse: 1.9.0 -> 1.10.2
Date: Wed, 18 Nov 2026 23:04:12 +0000
Message-ID: <589775.c6994223020@nixpkgs.nixlore.dev>
In-Reply-To: <589775@nixpkgs.nixlore.dev>
References: <589775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589775#issuecomment-6994223020
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589775`
Commit: [`bd9a91812f3994107381b903e11423ce0c721287`](https://github.com/NixOS/nixpkgs/commit/bd9a91812f3994107381b903e11423ce0c721287) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd9a91812f3994107381b903e11423ce0c721287..pull/589775/head))
Merge: [`2ec33de8f76d3c36084f6a7425cd7404f64d0768`](https://github.com/NixOS/nixpkgs/commit/2ec33de8f76d3c36084f6a7425cd7404f64d0768)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44386959862/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3xlp52hn72zs2vrp1vawvq6i030a8xfq-fprettify-0.3.7-dist \
  /nix/store/wbx9gdjfssc2ngykas5rfsij8vhkjcld-python3.14-configargparse-1.10.1-dist \
  /nix/store/x6pp821pfvf360bv9ppbjdn2ff789jw2-python3.14-snakemake-interface-logger-plugins-2.1.0-dist \
  /nix/store/6vjw0xmjnmg08270ggngl3064m0b2dp6-aider-chat-0.86.1 \
  /nix/store/0raj0ab7g4aazkxq2iqpvhbbf8sm798h-python3.14-xml2rfc-3.35.0-dist \
  /nix/store/fghbak6x7rms1x80p57mcs1vyyl4clfy-awscurl-0.45-dist \
  /nix/store/lx49gk2a0vgn8nyv8952vnx1k5fryww7-python3.14-snakemake-interface-common-1.23.0-dist \
  /nix/store/zb0g3ddlks3dgyds2yafh0ga4qr355a2-python3.14-snakemake-interface-storage-plugins-4.4.1 \
  /nix/store/0q06haqmbpax299w5aiz96p5lkmh8klm-snakemake-9.27.2 \
  /nix/store/in0gri2cwyrqwgg6n6pajcjb1j7pxj6n-aider-chat-playwright-0.86.1 \
  /nix/store/537q36kzr24xspxk9x0x8xxy8snghg38-rofi-rbw-1.7.0-dist \
  /nix/store/fqfnjdi1jgdfpsxfpdzfbzyzx5y2n4v8-python3.13-snakemake-logger-plugin-rich-0.5.2-dist \
  /nix/store/qcnyn4f0mdqy7nh9a4y0mx9m1qzmdsqd-python3.14-locust-cloud-1.30.0 \
  /nix/store/cr06c0ar93s8zbcvlib7h49wparb7pkl-python3.13-snakemake-interface-storage-plugins-4.4.1-dist \
  /nix/store/9z6gwghmd78lkmsj5a7rklqfngq1r13z-python3.14-libagent-0.16.1-dist \
  /nix/store/ln6yi60hi06ahhwksqwqwfwqi7shyz82-rofimoji-6.9.0 \
  /nix/store/r8yj96q6m9szvds9dwq9kzr7drf87llz-vm-test-run-testers-lychee-link-check-run \
  /nix/store/gb55j51mj3kch7rxfidjgsj5x64bkvl1-python3.14-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/ay5zw1s7a72i4jh0ag8i84miy3y1l5b7-python3.14-snakemake-interface-executor-plugins-9.4.0-dist \
  /nix/store/r2cv000519h1fhg905xfhgizxjwvzh26-yle-dl-20261002 \
  /nix/store/z99dpdl2hpwfsvhdlb4fj2lap42v0wji-python3.14-xml2rfc-3.35.0 \
  /nix/store/0fxxpbrymxks8lcjlgdkqqw986ps1h31-python3.14-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/i39mv749w0l1hgl7cyzgm5py1n9c4vc9-python3.14-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/drpcf5791vnm97q171i44sk11f30pa8p-python3.13-snakemake-interface-common-1.23.0-dist \
  /nix/store/r9bgr299whkld3v6yq0q0rfzaa4c1hyz-python3.13-snakemake-interface-report-plugins-1.3.0-dist \
  /nix/store/4iarskipq9wrda1y4d9w4y5c2d5zdzxr-python3.14-trezor-agent-0.13.0-dist \
  /nix/store/6bh01ybl099c5df0mmqbw15mxl1drjna-checkov-3.4.5 \
  /nix/store/lh2sr45awdd9a7nch806vq8p52pf4vyg-aider-chat-help-0.86.1-dist \
  /nix/store/frh34qmv4kzvv2k5xawxa53hs5r4bbwg-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/j0wjim0bzckblc30nqhdpjlnpwcbyzhp-python3.13-xml2rfc-3.35.0-dist \
  /nix/store/7cfs6ks6myjl6anif2gc40m6pw2nlik7-python3.14-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/x02s6hnaxs0smza7v255lkimvz6a8scj-awscurl-0.45 \
  /nix/store/kvpvipv573pq3a28zksmvnanj43vm06c-python3.13-snakemake-interface-common-1.23.0 \
  /nix/store/75vl4nvj5d4fpi0p6a7kx1nya2p86m1g-python3.13-snakemake-interface-scheduler-plugins-2.0.2 \
  /nix/store/9jrc3sm0knx1zj246b0qppvqqdlc31r2-python3.13-snakemake-interface-executor-plugins-9.4.0 \
  /nix/store/kva8k80gwmdr1xrirvc7a8a52fj39y0h-python3.14-snakemake-logger-plugin-rich-0.5.2 \
  /nix/store/r9jvb0vkqb7vycx1lgqa44s0bc5jhank-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/6fkr7nw2sjmqxycpgw9i79wrkdxplzq3-python3.13-snakemake-interface-logger-plugins-2.1.0 \
  /nix/store/c8j980ffci08c7dapkdv3xy312snq99g-aider-chat-bedrock-0.86.1 \
  /nix/store/j5i89hckafd08wvvl59dvabzzlga6p6m-python3.14-snakemake-interface-executor-plugins-9.4.0 \
  /nix/store/ag5mvg21vdlg3s29b7lxrwihbp5jvsx5-coursera-dl-0.11.5 \
  /nix/store/54iwg6dcf62ar4022rfv6dm9qrpxm2ix-python3.14-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/c2ckqh0ng5s2lwrr6ppg8yx5a8xrrhjz-python3.14-snakemake-interface-logger-plugins-2.1.0 \
  /nix/store/xm1qm2mfigcc201b9knmwrxzdx88qnvn-python3.13-snakemake-storage-plugin-xrootd-1.2.0 \
  /nix/store/hcl415dxfrrczwdzl3wqjx8hr1ahxq0b-fprettify-0.3.7 \
  /nix/store/3saxbnnv07hr66nn430kbwbbzrhyrvfg-python3.14-mace-torch-0.3.16 \
  /nix/store/w8h628vnw070bsljdxhz8rhjwmw2n7j8-acpilight-1.2 \
  /nix/store/aj54xd74fsnwss830znnb27yc7f396fb-python3.13-locust-2.47.0 \
  /nix/store/518ibmq10aqyhabsih0kxnn1vdw0p7dh-snakemake-9.27.2-dist \
  /nix/store/7278ykc7j5a74hshi5fii7y54lqlb7fv-python3.14-configargparse-1.10.1 \
  /nix/store/jp7l3a70by9zzxyz3pr8r9zf9msl9y1s-python3.14-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/wqrcnwq38dvk676z49637cqbhidg3yk5-python3.13-xml2rfc-3.35.0 \
  /nix/store/wvdipl6pddbk6zlj4jiasicwz9a6w98d-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/vlzpw7mw92dsvbvnkphn16n55hakyga0-marge-bot-1.3.1-dist \
  /nix/store/fxc86ipnr8ac2060ld4s5pbykj2z27wn-coursera-dl-0.11.5-dist \
  /nix/store/9qy2w64sypk7wr23pqqsbggxn5kffz8f-aider-chat-browser-0.86.1-dist \
  /nix/store/dv1fmz1r8bsms0s7r9q710wkaik5447c-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/26zmz9ivb8123kg80zf6xvfpxbykgf27-rofimoji-6.9.0-dist \
  /nix/store/xg3g3i8ywg4nigl123cc4dfvh14p3kd0-gixy-0.1.21 \
  /nix/store/zh39gr5diq8icvdzr1k3k4670r78rsnn-python3.13-snakemake-interface-storage-plugins-4.4.1 \
  /nix/store/1wqp99dpx3qsksb80w426pw0x8z3fzv7-python3.14-snakemake-interface-common-1.23.0 \
  /nix/store/hdf9himjfyk5nd68aqyg543c8pk1a7g8-python3.13-mace-torch-0.3.16 \
  /nix/store/h97j775psdj0bbiib1icb1686xymd5k9-aider-chat-browser-0.86.1 \
  /nix/store/0p8p8qwc354hvs2627lf3r7gvsv7cw7x-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/c42c03glx7j52sp6a266461577djkz2b-snakemake-9.27.2 \
  /nix/store/9lrhxk4r1vmppy1q8scjylxrw9dgkr08-python3.14-snakemake-interface-scheduler-plugins-2.0.2 \
  /nix/store/my9byz8zhr62glykkz1qf8r1xjqg8pxc-python3.13-libagent-0.16.1-dist \
  /nix/store/5qwi4xdajpihsy8slizvhl528lr1n365-python3.13-libagent-0.16.1 \
  /nix/store/w0n8bmkq38j61z0mpw7ilzr6nml4hbs4-python3.13-snakemake-interface-logger-plugins-2.1.0-dist \
  /nix/store/blsg85v4a43lz2fnakl25dgpv14fbvjb-aider-chat-playwright-0.86.1-dist \
  /nix/store/fvsy1kz68m0pxxdiccq8y67dcnw5273v-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/ad00591fc831ssmv7yqs5bk3bim4rzhh-python3.13-snakemake-storage-plugin-xrootd-1.2.0-dist \
  /nix/store/m1hin0jvpzyjhp6lgr62d9h3dmsm18zm-python3.14-snakemake-interface-scheduler-plugins-2.0.2-dist \
  /nix/store/65cln5cwaiiyyw88q1x3gaqms9gifa5x-python3.14-snakemake-interface-report-plugins-1.3.0-dist \
  /nix/store/6r7mh20gypvkzlk0qr8kvynhx3w2579n-python3.13-trezor-agent-0.13.0-dist \
  /nix/store/9kq6d4lvkj69ib40bx39n53r18041sc3-python3.14-snakemake-interface-report-plugins-1.3.0 \
  /nix/store/9qcp127nsh9aabhr2b130pvfcj4qp53i-python3.13-configargparse-1.10.1 \
  /nix/store/78m8i34w09086v7y197k3gra6hy2p4m4-python3.14-locust-cloud-1.30.0-dist \
  /nix/store/9nb16ccy804ykixzcq38zwzhbp1f3bk1-yle-dl-20261002-dist \
  /nix/store/r8a15qxks3379vbdn7gpmi5d0l6aaf46-python3.13-snakemake-interface-report-plugins-1.3.0 \
  /nix/store/7h8sxcaawr55m4zmkvh8jm9hqfxmngiz-python3.13-trezor-agent-0.13.0 \
  /nix/store/1sacpnv9qljr1y2wi13i152vzk90myrz-snakemake-9.27.2 \
  /nix/store/qp7h1yc59idq8ppzqskm6yr79kic01h5-snakemake-9.27.2-dist \
  /nix/store/9d2llb9ilcrvhz8mdflg8bxf2c60v0mw-python3.13-snakemake-interface-executor-plugins-9.4.0-dist \
  /nix/store/icann1xywbdqwzzx2dhsfbfs05fqf2mf-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/k1qmyr6ywkds28k1dxjh3dkma6wc9l1f-python3.13-locust-cloud-1.30.0-dist \
  /nix/store/rxwpdakhbdnkm67zkb5i2acwlg9jirgz-gixy-0.1.21-dist \
  /nix/store/as6ffl8ydqflkzg9xc47vhgqwilnpny8-checkov-3.4.5-dist \
  /nix/store/khzzr5xc9sg5p87v0li4vs5qr5x9s45y-python3.13-mace-torch-0.3.16-dist \
  /nix/store/242fvs5hm7lr5kyl4icilsxx7zw6i2w7-rofi-rbw-1.7.0 \
  /nix/store/86nfdq029d16gvf88klgjmyj0pyk2ax5-python3.13-configargparse-1.10.1-dist \
  /nix/store/3vdgmmra25z5d1mpg81cm0xknwll6fa4-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/snz7nqiz4sy14i1p36613r80apcbbg94-python3.14-libagent-0.16.1 \
  /nix/store/0r3ipz6w41jzd2xi7hs569i7bxgf3la0-python3.14-snakemake-storage-plugin-xrootd-1.2.0 \
  /nix/store/wddxpdl5qj4rgimw7maxwafmh6zdlgy9-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/hbs7j19v4r6shsvc8dirlwsxbiyj53jk-python3.14-snakemake-logger-plugin-rich-0.5.2-dist \
  /nix/store/17wsw68ka0mklyhp0gc8q00mnxda39d3-python3.14-locust-2.47.0-dist \
  /nix/store/krj6swmi4kjnlvv7xwp0zrdksp2rdzah-aider-chat-bedrock-0.86.1-dist \
  /nix/store/0pa82g6y2yhmgpcwpg1jk6vf5b6qqqny-python3.14-locust-2.47.0 \
  /nix/store/6dgpr4d8fd23m746msk3ra8pfvdxpr5f-rofi-rbw-1.7.0 \
  /nix/store/3kiwcj85a39pmsmnssy60x63pcbv1kb7-python3.13-locust-2.47.0-dist \
  /nix/store/laqylrql1jc6wxn3k2v8gk078m9x3bzp-snakemake-9.27.2-dist \
  /nix/store/ikpgg9fb61ixkrm3zjd6cb8hbg8dcjsa-rofi-rbw-1.7.0 \
  /nix/store/z3pdrx4p4n7iq23lbcq3xzsyrz54j045-python3.14-mace-torch-0.3.16-dist \
  /nix/store/0blhvdk1hj56yifkh0gmpxl0x6ap10r6-python3.14-snakemake-storage-plugin-xrootd-1.2.0-dist \
  /nix/store/fq99yn2bmzhfmg2ja2q5gkrjkynxa26d-python3.13-snakemake-interface-scheduler-plugins-2.0.2-dist \
  /nix/store/zq2yjf1fz7hzsjpgznk5an4wprl78f0v-marge-bot-1.3.1 \
  /nix/store/g13lg9a94556vnqsc0fdd7k4wpv2sa6i-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/3ss74jqg0p5mixr9apl709rhih3a4x5b-rofi-rbw-1.7.0-dist \
  /nix/store/1hmqxp54xk2jncp1mxscnv454f4xbp9c-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/1a12iy1q006x6nlgllkapvvck8arp22b-python3.14-xml2rfc-3.35.0-dist \
  /nix/store/2jy8qa84jsniqbq58myr53pkyzi3ffnh-python3.13-locust-cloud-1.30.0 \
  /nix/store/nrkyml2khkfl0d0xpls7rrf95b572hsc-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/x77kp7082bx9vn6wfr3rhspfqibaaxvy-aider-chat-0.86.1-dist \
  /nix/store/d1s0ckqhzkaf65j8bn5f983hba9ynicb-rofi-rbw-1.7.0-dist \
  /nix/store/0aj9a952z6cmci72sj4qjrvmrgzi0x6z-python3.14-xml2rfc-3.35.0 \
  /nix/store/xziq7my6r1bxjaq42pzflrrf2zzn768y-aider-chat-help-0.86.1 \
  /nix/store/8kk6c3k75dlnipr5jaw69gb0w509sqgp-python3.14-snakemake-interface-storage-plugins-4.4.1-dist \
  /nix/store/76a81cxz1dai2k2yb7ciilihrlmsh620-python3.14-trezor-agent-0.13.0 \
  /nix/store/x6pf1q77h423qvcm1d2bmc3ph9qpzxai-python3.13-snakemake-logger-plugin-rich-0.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8igfhg66hwwg7lpxqqxii0aqm26gk6wg-acpilight-1.2 \
  /nix/store/4mvhwj14cv5ajixn9d581lnipabaxjb2-python3.14-snakemake-interface-report-plugins-1.3.0 \
  /nix/store/lhdzk2bw6bs94zc1lfhflb6w1m2wmjxk-gixy-0.1.21 \
  /nix/store/fgr1xj270iajy7zwk1v72c43iz4ay78l-python3.13-snakemake-interface-scheduler-plugins-2.0.2 \
  /nix/store/nwwbsijgb567m2ibavx3mrrljrrsrwdz-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/n1rv44j5vdjh8n1j51m739h16krk3y5d-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/d5l35z4jfjw4vpyaypiba302c05afb94-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/pvikv3wymgmin4x2fssypf37ig1kfw95-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/d5fikw0cqh02k12zxmcz75c63iw8kxba-python3.14-locust-2.47.0-dist \
  /nix/store/9w2j827lbbzjbywsm0yligbfc7nppizg-python3.13-locust-2.47.0 \
  /nix/store/hyqkbffs85sr7kghmxjvdyxavnmcr1am-python3.14-snakemake-interface-storage-plugins-4.4.1 \
  /nix/store/bg91g46r5vlpjyzlbhc77r414hawzfq3-awscurl-0.45 \
  /nix/store/7ljpnrq40p7rq2rm86ibmrgcqcxhrna7-python3.14-snakemake-logger-plugin-rich-0.5.2 \
  /nix/store/1rc3zwl46h9vp01xlkbpflpmzfc81p7j-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/k6fjdp358djgzwih8gxmiw3bi5x6hazb-python3.13-xml2rfc-3.35.0-dist \
  /nix/store/j48pjywvyalk2mlkxvkgdf9q0jinyxlb-python3.14-mace-torch-0.3.16-dist \
  /nix/store/clzqj0z2kph9s9662jwm67rqf08q54da-python3.13-configargparse-1.10.1-dist \
  /nix/store/7j16b7j1jz8jqb4baqvir8pgv8b3y5v7-python3.14-snakemake-logger-plugin-rich-0.5.2-dist \
  /nix/store/gnab2hggqvkmxksg7wikkvlaxsv054yn-python3.14-snakemake-storage-plugin-xrootd-1.2.0 \
  /nix/store/w2h8q9h6mrzm2zwn4srjz7w5ly6h54bl-python3.13-snakemake-interface-common-1.23.0 \
  /nix/store/zqia544zwkq22mjbrxwnkvl806qf3zhv-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/h7nw3i834jzfhbpm0p2bym53cc3503ab-python3.13-snakemake-interface-storage-plugins-4.4.1 \
  /nix/store/w0wm8fwf89ckrqk4rd15bsfw5224a7lv-python3.14-xml2rfc-3.35.0-dist \
  /nix/store/fnpai09sy4w3yw67jhhgs498ivsvz9bn-aider-chat-playwright-0.86.1 \
  /nix/store/v8c12wzrkgk1v4cjvdcw7fv1z92pndhb-aider-chat-bedrock-0.86.1-dist \
  /nix/store/l4m1s8vp6q1m20y2z32svw6k8c6hw1s3-aider-chat-bedrock-0.86.1 \
  /nix/store/9j42m7kkdmqk60syycf0lclh078hw6n4-python3.14-snakemake-interface-scheduler-plugins-2.0.2-dist \
  /nix/store/pd5kys8hlvblb9clmrpxl018v3yqwvxg-yle-dl-20261002 \
  /nix/store/0jh514ngyp4v9rwahxczl6nhbr05xyfp-rofimoji-6.9.0-dist \
  /nix/store/yin2m463q5l2a67awggj4x9q98lzivvw-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/901hnf03y6rl39s55ylw4zpdsl0yky1z-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/3bdh8w8966flbkq0v791g4ggkx6hpzas-python3.13-snakemake-storage-plugin-xrootd-1.2.0-dist \
  /nix/store/hhrni6qhhp0w551iwnidf5fw7gdnyakf-python3.13-snakemake-interface-logger-plugins-2.1.0-dist \
  /nix/store/jym3hxvxd39xqgifzhb9a8xn427b56zf-python3.14-locust-2.47.0 \
  /nix/store/39r51d1fnv3qb96gpmah1nraipkqqjcc-rofi-rbw-1.7.0 \
  /nix/store/sfpir6asf6c5skbqcgg7na9sy7ra06xd-python3.13-snakemake-interface-executor-plugins-9.4.0-dist \
  /nix/store/dfvbyzanh3x8xg62x2x7m6p6ipf34jax-marge-bot-1.3.1 \
  /nix/store/gywhllrg3q6rhh3vsi7b9a1p7haqklj9-rofi-rbw-1.7.0-dist \
  /nix/store/xi8f0fqdn5s4qysnqwg66s4iwmhcvwgc-aider-chat-help-0.86.1 \
  /nix/store/kjvapw96in073s85ifnqjsczb9yvk3lr-python3.13-snakemake-logger-plugin-rich-0.5.2-dist \
  /nix/store/rci8m25swvwisdwmdshyw596isn1fg29-aider-chat-0.86.1-dist \
  /nix/store/38p3h243h4hfz3wizba4j5fjpijqvvlg-rofi-rbw-1.7.0-dist \
  /nix/store/fhhwd1yx4a0klflrsw4w16vk0s4hxsbi-python3.14-locust-cloud-1.30.0-dist \
  /nix/store/3micf7r3j5qq6z6zrzwl7vfgqazdw64c-aider-chat-0.86.1 \
  /nix/store/gkqi84mjbx3ccnd8c9y7vpjfzj5rsw1s-python3.14-configargparse-1.10.1-dist \
  /nix/store/ngxdqvcs825fndccflazaslmwlbkfnbd-python3.14-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/wylfz1r3z24k9ad8js5my4v9gic0g361-python3.13-xml2rfc-3.35.0 \
  /nix/store/vl17q9znd4mcidax3w97vyzf86qmaxj2-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/rpf076y8iaagvkz3airm7i9xa5v9xqfc-marge-bot-1.3.1-dist \
  /nix/store/4gjl193hpgqshp1fr4n06r15bcf7bg9p-python3.14-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/hwxmjv9knaxj67iqm07vh62m3pja5d2d-python3.14-snakemake-interface-report-plugins-1.3.0-dist \
  /nix/store/g8dql6wd5zcs5jljqv2jjz5bcyv8q4q9-checkov-3.4.5 \
  /nix/store/7s6mbh7p8lsirixzw2w13sjycha30frw-fprettify-0.3.7-dist \
  /nix/store/nmy4yq71wwxq3mkj54cjwp8h4lz366r5-python3.13-mace-torch-0.3.16-dist \
  /nix/store/sh30jmk6zr7mmcjn6wapj8z3w6aj7x23-python3.13-snakemake-interface-report-plugins-1.3.0-dist \
  /nix/store/74qwkdcyfxpfl07dklqrvb07bv42iahw-python3.14-trezor-agent-0.13.0-dist \
  /nix/store/2580s9c0xg9rbqlgy6ibl7mvlzci95w4-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/vngkbyf472aggmd0xml552jy4kqrkwkq-python3.13-snakemake-interface-report-plugins-1.3.0 \
  /nix/store/d28i3zzvr9h36ycx84fi5wgb29vir58k-python3.13-mace-torch-0.3.16 \
  /nix/store/x12nf1y9al2nqxi3ynv87d43428mz7si-python3.14-snakemake-interface-scheduler-plugins-2.0.2 \
  /nix/store/ykrf5hqyf7b1jjcf1jazb64x2bmrfkzv-python3.14-snakemake-interface-common-1.23.0 \
  /nix/store/x2mbnicdwrp872l57ir1dqab40vs7qpz-python3.14-xml2rfc-3.35.0 \
  /nix/store/c96iwz7d2k7j6307fa0zkc2069n1g5d1-python3.14-libagent-0.16.1-dist \
  /nix/store/x0agny4k6wgn7zzyprjv77a7m3bmfyhd-python3.14-snakemake-storage-plugin-xrootd-1.2.0-dist \
  /nix/store/n1pq5dh9rnzkyjlgk171bql9smwzzcfi-python3.14-mace-torch-0.3.16 \
  /nix/store/72jf0fslb16gqdwcl3glp5v4mgcz3pb0-snakemake-9.27.2 \
  /nix/store/qgnv49vxydlhc9l1his7z6q4ylcmchvs-python3.14-snakemake-interface-common-1.23.0-dist \
  /nix/store/kmz06jwhch34hy9bih4w1akc6dc4x153-snakemake-9.27.2 \
  /nix/store/3g9305yzb8r631dkpk1hpd2kd3m62jx2-coursera-dl-0.11.5-dist \
  /nix/store/jnr1kw6lrl9z10az73dw3kvl29z6c8li-python3.14-xml2rfc-3.35.0-dist \
  /nix/store/i8x7c8yy1fnryfjc97slci6gaiqz1f0r-python3.13-configargparse-1.10.1 \
  /nix/store/6gs298qhch2di73sjwdaif5z6bijpcws-snakemake-9.27.2-dist \
  /nix/store/0ydsw5zq3hvc3bb18287gqkqqfr8wfvj-python3.13-locust-cloud-1.30.0 \
  /nix/store/y05yn9d0kg2bdp8qka8blw1n9mlgl9gh-python3.14-locust-cloud-1.30.0 \
  /nix/store/xl7c0207dlr62k5inmjwh4vhg7ab8ykm-aider-chat-browser-0.86.1 \
  /nix/store/qijsj1ixl1wwbh0i3sc9229h7z8np6js-checkov-3.4.5-dist \
  /nix/store/lyhz5xynrlkj71l8fsplirkq3z7pjvaa-snakemake-9.27.2-dist \
  /nix/store/gc1kjnarlibvblmnpdzyr99rk48nahi8-python3.13-snakemake-interface-common-1.23.0-dist \
  /nix/store/fqy947mlv1dyv47vcxpfl9iaqbfrrc0a-python3.14-trezor-agent-0.13.0 \
  /nix/store/yv0j0pc3i2c16vniqqa0hh7iw3gvdl5a-snakemake-9.27.2 \
  /nix/store/brr856xndgp38247jkrrkvrajs4kl8jg-python3.14-libagent-0.16.1 \
  /nix/store/jlwbv0288s579p1h10yrjkwhqrf80al7-aider-chat-browser-0.86.1-dist \
  /nix/store/adr3zfq4y9k7p22zqrj8d3vdz3qlvc7s-python3.14-snakemake-interface-logger-plugins-2.1.0 \
  /nix/store/a5sk28k3nk1kj27mbx4sx38m64xpfi3j-rofi-rbw-1.7.0 \
  /nix/store/32rf49z9sdhglvrfvxwjgh44qbvw5mn5-python3.14-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/s1ixwkvx460khjm0fmngp6ag2wkpznxw-python3.13-libagent-0.16.1-dist \
  /nix/store/8zs4aj53nbnys8yciina00ngvniwpqdz-python3.13-libagent-0.16.1 \
  /nix/store/z905xrp99ddv3zmz74rs8n4nnjw6qwlf-python3.14-configargparse-1.10.1 \
  /nix/store/lnr5cwxg0q9bwwjifnz10583znkcg027-aider-chat-help-0.86.1-dist \
  /nix/store/3l70mhb444faqb095g5gydcpip9195mr-python3.14-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/7b7l5h70q3jxmv24zszsbjl547c50s6m-gixy-0.1.21-dist \
  /nix/store/9x4vy1xic9c4w1cj4l73lsi4rh4dddcv-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/xshw6cl5i10kh7399p3w3rjvv6w1il5l-aider-chat-playwright-0.86.1-dist \
  /nix/store/6hf822jracsgl267g2ixy6qfrg9qkiq0-python3.13-trezor-agent-0.13.0-dist \
  /nix/store/hmjlphqrd44af58nyg0dwh1dmpf2skll-python3.14-snakemake-interface-logger-plugins-2.1.0-dist \
  /nix/store/hnc3fsc5xxl8qib76ayjmsdvb4q2wdnb-rofi-rbw-1.7.0-dist \
  /nix/store/lb6jdic8v1brg7a2n2j02ny6p2vnna2f-rofi-rbw-1.7.0 \
  /nix/store/lrf3bdgvwfngljplk0vk26m537cspq58-python3.13-locust-cloud-1.30.0-dist \
  /nix/store/08mr9jk7rk00kjk2crhcdsnzdpgf3fa8-rofimoji-6.9.0 \
  /nix/store/j0vspzgi7qzxl84azvg47m8dzcdvja51-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/4r0d13ms6y5dnmrygs6v8qzrcwwr4a5b-awscurl-0.45-dist \
  /nix/store/a7bklq21p7cyn5500w588blfia0jk4yp-python3.13-trezor-agent-0.13.0 \
  /nix/store/pwknjx7x8kxffdlf6ja5n8vvmhrafpzx-yle-dl-20261002-dist \
  /nix/store/l1bdk4mbg9nrmh4hbzswg96hc19f632v-python3.13-snakemake-interface-storage-plugins-4.4.1-dist \
  /nix/store/qgr2ilw5dr7hs3hgkh5p3n720kf66zgc-python3.13-snakemake-interface-executor-plugins-9.4.0 \
  /nix/store/r3q0psmxvq135846bvgbfpa5mpd88bmx-python3.14-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/vx9vkfplcws1xdvdijkbvh0zj2i495sk-python3.13-snakemake-interface-logger-plugins-2.1.0 \
  /nix/store/s1ilh1kygdmw8axck19bqk95rfjf4a9k-python3.14-xml2rfc-3.35.0 \
  /nix/store/7mrv9g16msdaj0ar06kskkbs6nb25nkl-python3.14-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/pm70ci81849b3vkibwczfmdb3grqwwfb-python3.13-snakemake-storage-plugin-xrootd-1.2.0 \
  /nix/store/v6x17qibqqkgrxplirja9m9kzzlv625a-coursera-dl-0.11.5 \
  /nix/store/c5ygjdz093qaybzcinfsh86j3nsbxqw2-fprettify-0.3.7 \
  /nix/store/9ib38abnfaj6709gsv647gdbq6jwgs3b-python3.13-locust-2.47.0-dist \
  /nix/store/b945zhwb9zbkn2wqsyigcvcml8f3yqci-python3.13-snakemake-logger-plugin-rich-0.5.2 \
  /nix/store/p9gv9dq6cfhj5q00kpnkmn2ngzsbj386-python3.14-snakemake-interface-executor-plugins-9.4.0 \
  /nix/store/ysi5z92743mqc9l9rzbhzslrsydx7add-snakemake-9.27.2-dist \
  /nix/store/s671na2jc3xhgnpyhxmx5q0v5h14yanb-python3.14-snakemake-interface-executor-plugins-9.4.0-dist \
  /nix/store/9nvmygvmi6k8bd106nyxynii5yaf5msm-python3.13-snakemake-interface-scheduler-plugins-2.0.2-dist \
  /nix/store/00v26yrwkhqwvlp5hxs4c9gsgi23n3z2-python3.14-snakemake-interface-storage-plugins-4.4.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jspgq6a7xh8gbk89bn2bfrzcpgp2wvm5-python3.14-snakemake-interface-report-plugins-1.3.0 \
  /nix/store/frz6yf9zl5bcfwq6f16imiv0pxr75vjg-python3.14-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/fbyishcrmkn107sqr3wc1zjgf7nzlq3r-python3.13-snakemake-storage-plugin-xrootd-1.2.0-dist \
  /nix/store/ai2kx6cargv9yamgcbxgq5nljq4qz8x9-python3.14-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/m1zvjnrpv5k2i4k1z1jl3k8yzl4rg3ar-python3.13-snakemake-interface-logger-plugins-2.1.0 \
  /nix/store/pcqz8zvympxnag8m8wfij6vf134pnv86-python3.13-libagent-0.16.1-dist \
  /nix/store/569w2n17yig72dyq0h0n295fyz7lszhz-python3.14-locust-cloud-1.30.0-dist \
  /nix/store/qq6mxsr3vaa3da861filxyvy4vgglq8r-python3.14-libagent-0.16.1-dist \
  /nix/store/0liggpy93sgngn5mhfsa0sw2qjjj6wqk-python3.13-snakemake-interface-common-1.23.0 \
  /nix/store/b6p624v0k7fij6alacpc937ajdzf76b0-python3.13-xml2rfc-3.35.0-dist \
  /nix/store/c2id1h0dmiam2yykmvzsrcki067hyaby-aider-chat-browser-0.86.1-dist \
  /nix/store/rcvd8m5s4zb6kb7zavrsv8bsm8v71xik-gixy-0.1.21-dist \
  /nix/store/w4pxc2zzjbphbgk5rdkp2lqwdaxdkgx0-python3.14-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/ilbzd8qk1pn97xm491qfrqacq3v60xaj-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/mnszw27y3wgql5csgqm6rm6lhiyp4d2d-aider-chat-0.86.1 \
  /nix/store/p5dw3rj356nbm70r41711d2zx9qvr6qc-python3.14-snakemake-interface-scheduler-plugins-2.0.2-dist \
  /nix/store/qnvi6d6j5fy7iz17nxnhc6w26kjirpxr-snakemake-9.27.2-dist \
  /nix/store/1mhpbf5c6602j4m0sj7lnnklagv2488k-python3.13-mace-torch-0.3.16 \
  /nix/store/7zak2j6yx12r4vxlq4zrr78iyscgsy4k-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/q4vllh2yikrj28z5ch8i0kmm7jkznrvi-aider-chat-0.86.1-dist \
  /nix/store/49cbdhnb35wz4wp52yfavcijnim2s8cn-python3.14-xml2rfc-3.35.0-dist \
  /nix/store/k7z17zz1bbn4aw6z4wkxxr07pjhy7nmn-python3.13-mace-torch-0.3.16-dist \
  /nix/store/78wg4wjwki0v2avq9p1n2v6rpd75gkww-gixy-0.1.21 \
  /nix/store/l7jm36909j9ss767cws9c85r8sf6gz5r-checkov-3.4.5-dist \
  /nix/store/v5rzab0wh68ywj2my3l8a86q0ab7crg6-python3.13-snakemake-interface-executor-plugins-9.4.0 \
  /nix/store/ixmzh2z16n4iv8m8cx7r2nm9kmbda05w-python3.13-snakemake-interface-report-plugins-1.3.0-dist \
  /nix/store/axw26gbp2chbsg5r4xrm2346zl8a28mh-python3.13-locust-cloud-1.30.0 \
  /nix/store/c7fcgr5clpkjp59gmzmywpm5a9bgjkk9-awscurl-0.45 \
  /nix/store/6b7gqbhwda1cvn8pfxrmp52mbwgmx49z-python3.13-libagent-0.16.1 \
  /nix/store/452rc9qcvdd4zz1gkdm52hcwbjb6789q-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/4l6q19y7m42nkxgivldmw0iirlzz8y4y-python3.13-snakemake-interface-storage-plugins-4.4.1-dist \
  /nix/store/y5y85ckrf1i3zs4k4zb276z858nlaqky-python3.13-snakemake-interface-scheduler-plugins-2.0.2-dist \
  /nix/store/8f35ihnjkmn231ziv4515d0c70997x1p-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/41f5hshjc4ngqfgqmwbxsn0a3s7whz8h-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/y4aj9d8gwddjkxfr7z0bg01lpsppv7l4-aider-chat-help-0.86.1-dist \
  /nix/store/vhfywrqjkqcjw6mdx3l4wl0pwjvi1cc3-python3.13-locust-cloud-1.30.0-dist \
  /nix/store/2l6lnxa9j5wk91m3ra1fp4pj7gpvh3h0-rofimoji-6.9.0-dist \
  /nix/store/7h5ilgjs9miq5zqylz8yvwac2gx9r3n6-python3.14-snakemake-interface-report-plugins-1.3.0-dist \
  /nix/store/vmx8mb5bzrglaa51jyqrpb2w99k6h7zx-python3.14-configargparse-1.10.1-dist \
  /nix/store/25s1lx63mg1w5dk1h10mgf49idmwqgw0-python3.14-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/fd4wk4jp3rfayphqw0saf38ypqk45hps-marge-bot-1.3.1-dist \
  /nix/store/3cys00iqghkjma7wxcgkc20ql0rkva3p-python3.14-trezor-agent-0.13.0-dist \
  /nix/store/1sap2dwf1vzximhdcv6dl274d7rx5b66-python3.13-snakemake-interface-report-plugins-1.3.0 \
  /nix/store/fva180y3czga0b2grcwmgk5wnvji6lnd-python3.14-locust-cloud-1.30.0 \
  /nix/store/wlh8ixgcwhsxll2bnjyl1qmnmlc7aplq-python3.13-snakemake-logger-plugin-rich-0.5.2-dist \
  /nix/store/6r7r8rzzca3pnk0hbjavw32dhmwy0gvp-python3.14-snakemake-storage-plugin-xrootd-1.2.0-dist \
  /nix/store/v4cjr0is80kmnikfdz37dhzzdvsxq9jj-python3.13-snakemake-interface-logger-plugins-2.1.0-dist \
  /nix/store/i9i4g1y2kycbc5xdsm8ni96i26w9g3km-aider-chat-playwright-0.86.1-dist \
  /nix/store/9i7phy5a6bhkhkxg42kng1dkd646q9nl-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/n03vsx54yhxpxmici7n4nlqsrsnvr71g-python3.14-snakemake-interface-logger-plugins-2.1.0 \
  /nix/store/9ihszqw5gymz019l1jbx4wl2clh7d0cj-python3.14-snakemake-interface-scheduler-plugins-2.0.2 \
  /nix/store/3h467p0jhsnx8bdd0sifmn41lp8bf8b4-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/q1g6z93j7imxnaghsia1i5r4hs0qqcd7-python3.13-snakemake-interface-executor-plugins-9.4.0-dist \
  /nix/store/xf1jqg628sccvni6ih5si5b8yajpjn0x-python3.14-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/m4qswqrphi28lrl6km4wpm5nnb7jsl9s-python3.14-locust-2.47.0-dist \
  /nix/store/v7dfdfsqf3ay9g9dparyrcnmd7lsxqiz-rofimoji-6.9.0 \
  /nix/store/rsk9302q2fdlg0d0jg5l27xy0gbidk20-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/wqsncrmg0142xfxpj891mmnn9xg9wg2v-python3.13-trezor-agent-0.13.0-dist \
  /nix/store/51agnp1cvz0plnqfbvr8lyr4hbm64ca8-python3.14-snakemake-interface-common-1.23.0-dist \
  /nix/store/wgi6shdkbxjcya8am59nr9cdfw6vdirg-python3.14-mace-torch-0.3.16 \
  /nix/store/7jxp14v20glwqahyg3m162s1zgf1ws4w-python3.14-snakemake-logger-plugin-rich-0.5.2-dist \
  /nix/store/36qias28bxp0cg50nc2kq1qmp9rbp2hj-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/8ahkhvz968yaq3z50h1l47vqgl7wxy81-snakemake-9.27.2-dist \
  /nix/store/4kr1x393p7rgyvp974chg85za2y5jpl6-aider-chat-browser-0.86.1 \
  /nix/store/361fa2j4k8v42bhzw2i3gl0rpn6x4lf0-python3.13-snakemake-storage-plugin-xrootd-1.2.0 \
  /nix/store/dcl6mwxz19qpdpviji0bbrk25i6p7sw9-python3.14-snakemake-interface-storage-plugins-4.4.1 \
  /nix/store/0ypmlycvl79alls34kfn8znkb2jacg3g-python3.14-xml2rfc-3.35.0 \
  /nix/store/1k7ddhdamxf7qyk202q256k91r2gigz4-python3.14-snakemake-interface-logger-plugins-2.1.0-dist \
  /nix/store/1pc7bc5s5cb06cipqz7g07xbr0blwnn5-coursera-dl-0.11.5-dist \
  /nix/store/iymrpxhh0ky90za4d3dlfcb4s14hs9z5-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/bf6b2hbyfncbwdqklgm088g233jfg80c-awscurl-0.45-dist \
  /nix/store/bs4sqafm6awcfx9i340s3vs3yfy61cfq-snakemake-9.27.2 \
  /nix/store/br4d1wickkxa5991zd1bi135czvzx6v0-python3.14-xml2rfc-3.35.0 \
  /nix/store/g0d08vjw7svrf390gfqnh785i7m1qk2j-snakemake-9.27.2-dist \
  /nix/store/cnk3a9k30ck8nj7xmljbidbg2sczihpn-aider-chat-bedrock-0.86.1-dist \
  /nix/store/yd2xmz3nb88iqpmlxivi3awh9yb1h7n7-python3.14-configargparse-1.10.1 \
  /nix/store/bhxczdb9xj6dwlb5x9ynpqnq9rapdfd3-snakemake-9.27.2 \
  /nix/store/n2lsb7llq56h3ps5rql1cmw8mx5lzjac-checkov-3.4.5 \
  /nix/store/8v701rs4cglmih9hd52n3bw4g8fq2gfc-python3.13-snakemake-interface-scheduler-plugins-2.0.2 \
  /nix/store/51k535m8z4lybvq50cps7pdgxw5vsv3n-python3.13-trezor-agent-0.13.0 \
  /nix/store/2ll7dzcvgdynb79pklmsjchwddr0kia5-aider-chat-playwright-0.86.1 \
  /nix/store/dspfcy1r2nyx560l88nlbn7bnyarlgb4-python3.14-snakemake-storage-plugin-xrootd-1.2.0 \
  /nix/store/aj9iajyq5n9n4cjrr3inv8hvvy4fc7b5-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/fgf9n0x5qicdn24rrz1dif0429aqqp9z-coursera-dl-0.11.5 \
  /nix/store/mdn1kkcbv4z69sjv3vq196j791w2ypm7-python3.14-snakemake-interface-executor-plugins-9.4.0 \
  /nix/store/mgdqi01qjr3s3w2w47mpc0naci52rg69-fprettify-0.3.7-dist \
  /nix/store/28nfrrks4rw95h884c6h76vr22f5yxlv-python3.14-xml2rfc-3.35.0-dist \
  /nix/store/v5qhscf1yqykm1zqgzpqkn49yfv10qzq-python3.13-configargparse-1.10.1 \
  /nix/store/1rsch6i57iwsdqvrv9ihqn49y8v24chs-python3.14-locust-2.47.0 \
  /nix/store/1m6znq1n4axa41lkaix3fj7y2qkaslry-python3.13-configargparse-1.10.1-dist \
  /nix/store/18ylkg2fzfv56v819cmrvjz2j7v7capd-yle-dl-20261002 \
  /nix/store/7a13x3g04x7zi15lxmkyhs2b64dfwr2g-python3.14-snakemake-interface-common-1.23.0 \
  /nix/store/mj2v49f40s5aiqhh4ana6l5w1k0fpdsp-fprettify-0.3.7 \
  /nix/store/7fxkql2cz1ixcsylbcw4zg4k4nayj4wd-python3.14-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/2ghzjnqb6zja1nqykp76i9h3f11nxi5v-python3.13-snakemake-logger-plugin-rich-0.5.2 \
  /nix/store/mx3scyzfr6ksh3j291yqmdh3iwb66cc9-python3.14-trezor-agent-0.13.0 \
  /nix/store/35pgyhn5l67pnvhgfhhdm1wyk5y36zr7-python3.14-snakemake-interface-storage-plugins-4.4.1-dist \
  /nix/store/jcw17jmcvpql9yva5h2a2s4n8mz11bil-aider-chat-help-0.86.1 \
  /nix/store/1ypwsx52piz5hfawylj58051yyfg3xqz-marge-bot-1.3.1 \
  /nix/store/4sc6yk6jf0zz95rkgxajk0k5y6yiiqn6-python3.13-locust-2.47.0-dist \
  /nix/store/qr60i4x6n7hgl90gsyhln0k0zbgdn6qk-python3.13-snakemake-interface-storage-plugins-4.4.1 \
  /nix/store/7ml2vfig3apnxj4cxmpf213zpw37mn87-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/iv415ld8g8j4317lr3al497mdv12ylj5-python3.13-xml2rfc-3.35.0 \
  /nix/store/bqr5b4k489gx8gybrhpl4fk3vr3whx71-python3.13-snakemake-interface-common-1.23.0-dist \
  /nix/store/ichfb9i33ak2xz7sdhs7z5px0lchzkls-python3.14-snakemake-logger-plugin-rich-0.5.2 \
  /nix/store/7wl6py0a00igpc5grsijdba38w15vvdl-python3.14-snakemake-interface-executor-plugins-9.4.0-dist \
  /nix/store/03k7haz41mvzig8cfqdz12j5r0kfmz7m-python3.14-libagent-0.16.1 \
  /nix/store/n1rjgbzsharpw285382jqb3ps9lnrvyc-aider-chat-bedrock-0.86.1 \
  /nix/store/c0iwa77nvgjv5azyfy4ri32zivd68q3f-snakemake-9.27.2 \
  /nix/store/44qih3b14dshbz5205m9a8rpkfcbmvqd-python3.13-locust-2.47.0 \
  /nix/store/mra55rm4i914l6c33qqq3lara9cp42s1-yle-dl-20261002-dist \
  /nix/store/vlna0b7z9ab3y7skiizhsjfvx1yhh4hp-python3.14-mace-torch-0.3.16-dist
```
---
### `x86_64-linux`

  :x: 21 packages failed to build:

- certbot
- certbot-full
- onlykey-agent
- python313Packages.certbot
- python313Packages.certbot-dns-inwx
- python313Packages.certbot-dns-cloudflare
- python313Packages.certbot-dns-rfc2136
- python313Packages.certbot-dns-route53
- python313Packages.certbot-dns-wedos
- python313Packages.certbot-nginx
- python313Packages.certbot-dns-ovh
- python313Packages.certbot-dns-google
- python314Packages.certbot
- python314Packages.certbot-dns-cloudflare
- python314Packages.certbot-dns-google
- python314Packages.certbot-dns-inwx
- python314Packages.certbot-dns-ovh
- python314Packages.certbot-dns-rfc2136
- python314Packages.certbot-dns-route53
- python314Packages.certbot-dns-wedos
- python314Packages.certbot-nginx

  :white_check_mark: 61 packages built:

- acpilight
- aider-chat-with-bedrock
- aider-chat
- aider-chat-with-browser
- aider-chat-with-playwright
- awscurl
- aider-chat-with-help
- coursera-dl
- fprettify
- gixy
- marge-bot
- aider-chat-full
- checkov
- python313Packages.configargparse
- python313Packages.libagent
- python313Packages.locust-cloud
- python313Packages.locust
- python313Packages.mace-torch
- python313Packages.snakemake-interface-common
- python313Packages.snakemake-interface-executor-plugins
- python313Packages.snakemake-interface-logger-plugins
- python313Packages.snakemake-interface-report-plugins
- python313Packages.snakemake-interface-scheduler-plugins
- python313Packages.snakemake-interface-storage-plugins
- python313Packages.snakemake
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.xml2rfc
- python314Packages.configargparse
- python314Packages.libagent
- python314Packages.locust
- python314Packages.locust-cloud
- python313Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-interface-common
- python314Packages.snakemake-interface-executor-plugins
- python314Packages.snakemake-interface-logger-plugins
- python314Packages.snakemake-interface-report-plugins
- python314Packages.snakemake-interface-scheduler-plugins
- python314Packages.snakemake-interface-storage-plugins
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- python314Packages.snakemake-storage-plugin-xrootd
- python314Packages.mace-torch
- python314Packages.xml2rfc
- rofi-rbw
- python313Packages.trezor-agent
- rofi-rbw-x11
- trezor-agent (python314Packages.trezor-agent)
- snakemake
- rofi-rbw-wayland
- xml2rfc
- yle-dl
- rofimoji
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`

  :x: 21 packages failed to build:

- certbot
- certbot-full
- onlykey-agent
- python313Packages.certbot
- python313Packages.certbot-dns-cloudflare
- python313Packages.certbot-dns-inwx
- python313Packages.certbot-dns-ovh
- python313Packages.certbot-dns-rfc2136
- python313Packages.certbot-dns-route53
- python313Packages.certbot-dns-wedos
- python313Packages.certbot-nginx
- python313Packages.certbot-dns-google
- python314Packages.certbot
- python314Packages.certbot-dns-cloudflare
- python314Packages.certbot-dns-google
- python314Packages.certbot-dns-inwx
- python314Packages.certbot-dns-rfc2136
- python314Packages.certbot-dns-route53
- python314Packages.certbot-dns-ovh
- python314Packages.certbot-nginx
- python314Packages.certbot-dns-wedos

  :white_check_mark: 60 packages built:

- acpilight
- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-playwright
- awscurl
- aider-chat-with-help
- aider-chat-full
- coursera-dl
- fprettify
- marge-bot
- gixy
- python313Packages.configargparse
- python313Packages.libagent
- python313Packages.locust
- python313Packages.locust-cloud
- checkov
- python313Packages.mace-torch
- python313Packages.snakemake-interface-common
- python313Packages.snakemake-interface-executor-plugins
- python313Packages.snakemake-interface-logger-plugins
- python313Packages.snakemake-interface-report-plugins
- python313Packages.snakemake-interface-scheduler-plugins
- python313Packages.snakemake-interface-storage-plugins
- python313Packages.snakemake
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.trezor-agent
- python314Packages.configargparse
- python314Packages.libagent
- python313Packages.xml2rfc
- python314Packages.mace-torch
- python314Packages.snakemake
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-interface-common
- python314Packages.snakemake-interface-executor-plugins
- python314Packages.snakemake-interface-logger-plugins
- python314Packages.snakemake-interface-report-plugins
- python314Packages.snakemake-interface-scheduler-plugins
- python314Packages.snakemake-interface-storage-plugins
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- python314Packages.snakemake-storage-plugin-xrootd
- trezor-agent (python314Packages.trezor-agent)
- python314Packages.locust-cloud
- python314Packages.locust
- rofi-rbw
- rofi-rbw-x11
- python314Packages.xml2rfc
- snakemake
- rofimoji
- xml2rfc
- yle-dl
- rofi-rbw-wayland

  :grey_question: 1 package not supported on this runner:

- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin` (sandbox = true)

  :x: 21 packages failed to build:

- certbot
- certbot-full
- onlykey-agent
- python313Packages.certbot
- python313Packages.certbot-dns-cloudflare
- python313Packages.certbot-dns-google
- python313Packages.certbot-dns-inwx
- python313Packages.certbot-dns-ovh
- python313Packages.certbot-dns-rfc2136
- python313Packages.certbot-dns-route53
- python313Packages.certbot-dns-wedos
- python313Packages.certbot-nginx
- python314Packages.certbot
- python314Packages.certbot-dns-cloudflare
- python314Packages.certbot-dns-google
- python314Packages.certbot-dns-inwx
- python314Packages.certbot-dns-ovh
- python314Packages.certbot-dns-rfc2136
- python314Packages.certbot-dns-route53
- python314Packages.certbot-dns-wedos
- python314Packages.certbot-nginx

  :white_check_mark: 56 packages built:

- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- awscurl
- checkov
- coursera-dl
- fprettify
- gixy
- marge-bot
- python313Packages.configargparse
- python313Packages.libagent
- python313Packages.locust
- python313Packages.locust-cloud
- python313Packages.mace-torch
- python313Packages.snakemake
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-interface-common
- python313Packages.snakemake-interface-executor-plugins
- python313Packages.snakemake-interface-logger-plugins
- python313Packages.snakemake-interface-report-plugins
- python313Packages.snakemake-interface-scheduler-plugins
- python313Packages.snakemake-interface-storage-plugins
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.trezor-agent
- python313Packages.xml2rfc
- python314Packages.configargparse
- python314Packages.libagent
- python314Packages.locust
- python314Packages.locust-cloud
- python314Packages.mace-torch
- python314Packages.snakemake
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-interface-common
- python314Packages.snakemake-interface-executor-plugins
- python314Packages.snakemake-interface-logger-plugins
- python314Packages.snakemake-interface-report-plugins
- python314Packages.snakemake-interface-scheduler-plugins
- python314Packages.snakemake-interface-storage-plugins
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- python314Packages.snakemake-storage-plugin-xrootd
- trezor-agent (python314Packages.trezor-agent)
- python314Packages.xml2rfc
- rofimoji
- snakemake
- xml2rfc
- yle-dl
