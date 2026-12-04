From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: enable strictDeps and structuredAttrs
Date: Fri, 04 Dec 2026 10:25:57 +0000
Message-ID: <597416.c7408707715@nixpkgs.nixlore.dev>
In-Reply-To: <597416@nixpkgs.nixlore.dev>
References: <597416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597416#issuecomment-7408707715
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6c44435`](https://github.com/Defelo/nixpkgs-review-gha/commit/6c44435108bc2248e80d85effc2071e00292c861))

Command: `nixpkgs-review pr 597416`
Commit: [`b0e92f436446b1e78ae065900264208f370f7da9`](https://github.com/NixOS/nixpkgs/commit/b0e92f436446b1e78ae065900264208f370f7da9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0e92f436446b1e78ae065900264208f370f7da9..pull/597416/head))
Merge: [`11be7afb584edf29e3eb258f74bc6f52934ad01f`](https://github.com/NixOS/nixpkgs/commit/11be7afb584edf29e3eb258f74bc6f52934ad01f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47300278617/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0qc68q15nbkvy075vxcdkysffqry2igg-field-monitor-51.0 \
  /nix/store/bzxgab48drz5wgjy01krgw9mhkjckj12-zfs-user-2.3.9-dev \
  /nix/store/wipfzqvv2y1rzwgcprmhq0zrn52iymig-zfs-kernel-2.3.9-6.1.193 \
  /nix/store/i3pwg530v52fdz5nh59hbjmgqbdhcsji-zfs-user-2.3.9-dev \
  /nix/store/ds9gv4vms7j4lg6nm7dgbqm6mgiy8640-booster-0.12 \
  /nix/store/z74big0h42i0hg74g6hrx05593dgy92v-podman-bootc-0.1.2 \
  /nix/store/16f1ll5vd97x9az0azkz10vid4xn0j1a-kpmcore-26.08.3 \
  /nix/store/wpqsn6c9z8mvmcw4l1mddiswny12pdfc-zfs-user-2.3.9 \
  /nix/store/y6rcx0m3nbciclx50a13061rr7zvm1nb-zfs-user-2.4.5 \
  /nix/store/j8dkn987bavz4zisrj4a1wkd7dgarmz1-prometheus-libvirt-exporter-2.3.3 \
  /nix/store/5p3dhyx8pb0wblvxlzyj26rp3phly4kb-libvirt-dbus-1.4.1 \
  /nix/store/f9w562dyhh0nakz57mjadc4anazw2dj4-partitionmanager-26.08.3-devtools \
  /nix/store/xvsxsx8pn85v3k96a5pxmm3d9cs9hk53-libvirt-dbus-1.4.1-man \
  /nix/store/qhwcc93j3zs9qpdbn53wz6ds9q0zprg8-libvmi-0.14.0-unstable-2026-01-04 \
  /nix/store/i35c814dyarvmbgjymw4m0flggp0f0rp-virt-manager-5.1.0 \
  /nix/store/vvx9cwb5mdhq7vcrdd63zl6ri2bgnpza-kpmcore-26.08.3-debug \
  /nix/store/qma7439fmipxcld4kbsylzx380rk8las-libvmi-0.14.0-unstable-2026-01-04-lib \
  /nix/store/1icqv5ncpshvav1rp6r8qlxrhyw8wrqh-sanoid-2.3.0 \
  /nix/store/5nd3kiwx3dxp8565imz229imql0s5vp8-facter-4.10.0 \
  /nix/store/22rv1gv2nb4kc3f86p42k13318xpypci-partitionmanager-26.08.3 \
  /nix/store/zpz9djx0a03mbqh90zmbmksy21qp4qpg-zxfer-1.1.7 \
  /nix/store/m8km9v731m9z2lz86n7wg436l3fx6agh-libguestfs-1.56.2 \
  /nix/store/s91z5wdk2b66i4rknjdwpmn10fqzz8qq-zfs-user-2.3.9-man \
  /nix/store/3sh7s9xyik2s03nya3hl6747c0m8npin-tzpfms-0.4.1 \
  /nix/store/bg6kj2y0qkba7n9k1p2wy5f3v39nhcwp-fastfetch-unwrapped-2.71.0-man \
  /nix/store/zfxwgi7zc6fxdg11n0pdpjc17aa0rv3i-vagrant-2.4.9 \
  /nix/store/l4sjfvlzfx7mwa8qb737ycf6fxv0zipv-libvirt-glib-5.0.0-dev \
  /nix/store/aplgjbh3db9zmfjhaqfn5bzvipwmm45d-zfs-kernel-2.4.5-6.18.66 \
  /nix/store/d0sy3r1k47d9ngvxndxf7yns6zd54f3p-calamares-3.4.2-debug \
  /nix/store/rxdlkjzqpyhiggfqgxp9zp9ysc5vb8ym-python3.13-libvirt-python-12.8.0-dist \
  /nix/store/badzwn8ang3kaiwvr6vcc0npv487623k-libvirt-12.8.0 \
  /nix/store/biw4s1x32dd9kl3r74hvkc1kcjdh0sw1-fastfetch-2.71.0 \
  /nix/store/azns289im9n6g9jkvsqpxpmzv961ksm6-zfs-user-2.4.5-man \
  /nix/store/ih6ggd244r5yk2gz4hykc2wr5x02szrq-perl5.42.3-Sys-Virt-12.7.0 \
  /nix/store/rc0qddzfb81l5px60l5bry45q7xa52fx-fetch-2.3.0 \
  /nix/store/56fqp4xk4v4dvy590rm50rpk6arj0b2k-zfs-kernel-2.4.5-7.3.6 \
  /nix/store/qggfb88va0cwsp31xdy2xd45nv10pq3w-virt-v2v-2.8.1 \
  /nix/store/25vhzsxhdrs4lrnpq2vqq6b8j21i98rr-libguestfs-1.56.2-guestfsd \
  /nix/store/qlkan994d8z755jgmb95v29qcqjw9pc0-durdraw-0.31.1 \
  /nix/store/5h0z7jjwqkhp8s94d2h5bjdwh4n4zsp1-zfs-kernel-2.3.9-6.12.120 \
  /nix/store/bvfvwxygnij88i6llsji9s6krd3k14jx-python3.14-libzfs-2.4.1-4 \
  /nix/store/f63ssf480fc5wd4yg2x573b1vbw6wnk7-python3.14-libvirt-python-12.8.0-dist \
  /nix/store/bg6kj2y0qkba7n9k1p2wy5f3v39nhcwp-fastfetch-unwrapped-2.71.0-man \
  /nix/store/x6qqni16h0gdvpdwsj6xcxrikw9mhlpx-libguestfs-1.56.2 \
  /nix/store/byka61q1zvjnnwajzjmwjmlnd3hdqwy5-zfs-kernel-2.3.9-6.18.66 \
  /nix/store/hfix1a3nvx9bazqzjp6sa6z9bqpzh9mq-appvm-0.6 \
  /nix/store/73vmymqxahlhss4xb6mgfk6xrsj1rhc3-python3.14-libzfs-2.4.1-4-dist \
  /nix/store/bay97mp0zf6m5pyfzaxndyf1agc4x680-libguestfs-1.56.2-guestfsd \
  /nix/store/j5gmr15i0wgxkzj4fc7h1n6603nbj62j-ruby3.4-ruby-libvirt-0.8.4 \
  /nix/store/3cji11153ma3l11r3swl0nsljzsrbh9q-kpmcore-26.08.3-dev \
  /nix/store/hfxaw5k0bvczrb2wcdmm6njyfp34cjsx-diffoscope-340-dist \
  /nix/store/xad8smskfqwm7pg1j9vffyl94kq852zl-calamares-3.4.2-debug \
  /nix/store/6x5h5xnvnjfclwwhmvzq5c1s5ipyvg25-libvmi-0.14.0-unstable-2026-01-04-dev \
  /nix/store/yqk9r328xnzgia8q4z07y0vzjz3w59hj-virtnbdbackup-2.53 \
  /nix/store/fjkss1vg2jjgpdq1pdps6bli30gf8xsg-zfs-user-2.3.9-man \
  /nix/store/zggpvjchvl04m0izahd5jcmflzmpca83-zfs-kernel-2.3.9-6.18.66 \
  /nix/store/iq84dsgmah9dvvjkl2gb1i3c444l785j-perl5.42.3-Sys-Virt-12.7.0-devdoc \
  /nix/store/qgskzxg6210z030fiai8rjl1b6j06sgc-libvirt-glib-5.0.0 \
  /nix/store/snrn8cirv691b0rnxdrgbhpz8wwbjpdp-zfs-kernel-2.4.5-6.12.120 \
  /nix/store/va1miyi3cri8n87r76ic10vl6ihmrfy5-kpmcore-26.08.3-devtools \
  /nix/store/i6s0zi9x6aifzv8q08kja9mgv34wam05-zfstools-0.3.6 \
  /nix/store/dsxkgq58ykymd64cclgp1hric12g738c-minikube-1.39.0 \
  /nix/store/3k8p9ar49z6cbwvqi69b9dv7bh72vkyg-python3.13-libzfs-2.4.1-4 \
  /nix/store/br7ssdqi84xa56havh0d6ywsi5p5cylz-zfs-kernel-2.4.5-6.6.163 \
  /nix/store/cm1wf837jwq76l60lw8iw4729nbiqhwx-collectd-5.12.0 \
  /nix/store/zm3a8z7swn8f6sjvpyafssn8nx760q9r-gnome-boxes-50.0 \
  /nix/store/qcbcn1p5pdylznzwskkz28hv9bv72jyb-virt-top-1.1.2 \
  /nix/store/vf44hjy931g8jnkgmd9lazi4vd5a4kv6-mgmt-1.1.0 \
  /nix/store/f4q7hsdn9rimjria3l6bl9r3agclscil-ruby4.0-ruby-libvirt-0.8.4 \
  /nix/store/ji51mgzqblp0l885fbwi9wcxi0vsczv4-zfs-user-2.3.9-man \
  /nix/store/scz7s89ivm20kwv4inrsfgf7ssvz86hz-calamares-3.4.2 \
  /nix/store/h8dya4yy6vf4dvh9jpnpsf0dacsqbpxd-libvirt-glib-5.0.0-devdoc \
  /nix/store/1pn83b3yh9mhvhxcy0i7iygwmlmv2wmc-zfs-user-2.4.5-man \
  /nix/store/f8ikrq4zczr8y9vw339bzsw9czx8dgyv-zfs-user-2.4.5-dev \
  /nix/store/fvbhr12rycc1r84lh47px5xdsjh0wqzj-zpool-auto-expand-partitions-0.1.1 \
  /nix/store/fc8yrsgkn8928pba4azqf2cscx7d7hc3-calamares-3.4.2 \
  /nix/store/4jwsr907q9a5i40a069is8jn7mgqyd84-virt-viewer-11.0 \
  /nix/store/0132qd88lzvr628fc7pxyazdaiqyin7n-easysnap-0-unstable-2022-06-03 \
  /nix/store/7qw6czh74929p76z3l7w6y4c9ip78lkh-python3.13-libvirt-python-12.8.0 \
  /nix/store/wf28wyrsgshy8iyns6b968h251dzakvi-zfs-user-2.4.5 \
  /nix/store/88yyg36z3p0xdvi8qpabk9zda8qx4s13-zfs-user-2.4.5-dev \
  /nix/store/86421nvk3ql3csv903prv3wq8v56gwn7-zfs-user-2.3.9 \
  /nix/store/qbzalryw612pxy4l9aajv13cv7xihw7f-librenms-26.10.2 \
  /nix/store/yd71a3zpvs0flckjgccrx49pqb5v3jmd-fastfetch-unwrapped-2.71.0 \
  /nix/store/q8k8whhsfiy62f2m7lga1k0ysafzkc4y-zfs-kernel-2.4.5-7.3.7 \
  /nix/store/dxzdflkswkr6k0p33jndhk4bxnyjvxba-partitionmanager-26.08.3-dev \
  /nix/store/lwfmjiblxh62n6jch9dfkqv57l4irkyp-libzfs-0.2.0.0 \
  /nix/store/wxh470b7qsby9dr5zvk3sf0i2svqqbrj-zfs-kernel-2.4.5-6.18.66 \
  /nix/store/5d7vff49g96arsds807q3m144i82ivwh-diffoscope-340 \
  /nix/store/4izxrldf54amzd07zncyx0qdsarpdryw-check-zfs-2.0 \
  /nix/store/ssfxpvh690vhr0myhmfy5sxs9hq9ny2q-python3.14-libvirt-python-12.8.0 \
  /nix/store/gzk370lfisk0laryay5ks6zz11923hw5-zfs-user-2.4.5 \
  /nix/store/m9zf4bwqy0mxflf2yj0vcrfclc8nysz1-zfs-user-2.3.9-dev \
  /nix/store/phrjichi3pnnj0x426dxz7772qcqn7qd-zfs-kernel-2.4.5-6.1.193 \
  /nix/store/j9j5xyfi3vdr916yj705kbwm5l1krkbp-durdraw-0.31.1-dist \
  /nix/store/wryk23q3jrxsjp75yhhxk3kby0zikcqq-diffoscope-340-man \
  /nix/store/a67fmbasdh9xwr602327drp5w85hxq2j-zfs-user-2.3.9 \
  /nix/store/3s4qc5142lrxd0yify1syggx5v1wcm1d-zfs-kernel-2.3.9-6.6.163 \
  /nix/store/pyywjphlvh966k2rx5zk4h4xnnpkq8q9-partitionmanager-26.08.3-debug \
  /nix/store/q44fv9slni04dh0dy7rskd6b255w3cdq-ocaml-libvirt-0.6.1.5 \
  /nix/store/q156ird2vmx84ywak0zgnn5rbvgy2bnv-zfs-user-2.4.5-dev \
  /nix/store/nbznmb54skwvbnr4fqys4dz5bsgllns5-zfs-kernel-2.4.5-7.3.7 \
  /nix/store/m9y3kz7q3l9m47n6hwmb42mi4rlkjxvh-zfs-user-2.4.5-man \
  /nix/store/52203p8l9lxak6hnb4lf7lw6kcbj35rp-libzfs-0.2.0.0-doc \
  /nix/store/61qnynyyw75bi3snrsc31r6bga5d9bdq-virtnbdbackup-2.53-dist \
  /nix/store/zssqfcln6jqakzg1p7g9zxw4s7w3v39w-python3.13-libzfs-2.4.1-4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/04qz0r83gsh22gmx6ls38gbd61yrkw83-minikube-1.39.0 \
  /nix/store/80wfdils3pvddpwb2sfbavzzi0ji79wi-vagrant-2.4.9 \
  /nix/store/ndacwrka8z30pbizfg7y32d8q6rsvy3l-libvirt-glib-5.0.0 \
  /nix/store/3zzf15z08fafdd9nl217w1w1gsz3z5yy-podman-bootc-0.1.2 \
  /nix/store/1rdclny5c1knmip7iy7dsk6gxgvydf9k-zfs-user-2.3.9 \
  /nix/store/3izl3m3q9vyvhp6rajcyf8slspc1jg30-zfs-kernel-2.4.5-6.1.193 \
  /nix/store/wr7p82abc9xnh98ka70qsvjnmlva0q4z-perl5.42.3-Sys-Virt-12.7.0-devdoc \
  /nix/store/8kcfvimsjpb84ggqbq2z179grk9ydxs5-python3.14-libvirt-python-12.8.0-dist \
  /nix/store/lzk7cfh4kksl9qdys4776k89i1239nz1-python3.13-libvirt-python-12.8.0-dist \
  /nix/store/q29a36ap52wm27qbkq5x8wbs088fn4d9-ocaml-libvirt-0.6.1.5 \
  /nix/store/0z9rikjpiz65w7xghp4s65h6fym69dhi-zfs-user-2.4.5-dev \
  /nix/store/sh8cjh3m6pkqsmvk1kb0nkw57rhpkjbd-virtnbdbackup-2.53 \
  /nix/store/qfwndgfrfjvbyhmgxlwha23gy15648fq-calamares-3.4.2-debug \
  /nix/store/4ghryhq7dq1pdmrywn2q74wxvbd866zx-kpmcore-26.08.3 \
  /nix/store/nas80nmplz8a979l333n7k8xvz03c5yb-zfs-user-2.3.9-man \
  /nix/store/ppj6039h1gh1k7f4d3sq652500fgnlcm-virt-top-1.1.2 \
  /nix/store/5wn9y1msn2ffz10ayhxvlz7dvjf86qr5-zfs-user-2.3.9-dev \
  /nix/store/xfbjhsl6qc5qzxhxzizimn2rx8y4xn7i-python3.13-libvirt-python-12.8.0 \
  /nix/store/67gy0f4p93n0k5gbgq240bmip5kj81v1-ruby4.0-ruby-libvirt-0.8.4 \
  /nix/store/9v78aqamckfqvlxhjmv51wvc83sc1vrj-zfs-kernel-2.4.5-6.12.120 \
  /nix/store/nig36zkl0y3qdk15sb431bmyvnj9qkfz-partitionmanager-26.08.3-devtools \
  /nix/store/s6f0dhwjghnjg3n4yfmpa13wwlmvdp5z-kpmcore-26.08.3-devtools \
  /nix/store/gn7yr78pb0lx4lwkrmnhcqx2i0lfsmf9-easysnap-0-unstable-2022-06-03 \
  /nix/store/4rxgswx9qi9lh06vhc7dn6rj9j18kg9z-zfs-user-2.3.9-man \
  /nix/store/9xdljikw0kkk5w61lj00y7z9zrsi72mw-fetch-2.3.0 \
  /nix/store/mfws0p8d19r069klg8qr346njrj52f0r-zfs-user-2.4.5 \
  /nix/store/85vmijds5362yhxwdwpnswna1m8xmc62-fastfetch-unwrapped-2.71.0-man \
  /nix/store/cp4b59j6k1j8p19n3qs1n1il3s9p6v70-booster-0.12 \
  /nix/store/r8vd160laazw6w0lcw2xkgwzzrgrd0l4-libvirt-12.8.0 \
  /nix/store/3r16gihrx4kn73pdycb7rkyx239q3qiv-libguestfs-1.56.2-guestfsd \
  /nix/store/sb67fqc7ps4cw0blz9fjd0yksxqz2p6y-zfs-kernel-2.4.5-6.6.163 \
  /nix/store/diw8ib6i1a7lgfm0cppnq0i3i2hjlbnh-diffoscope-340 \
  /nix/store/503z2di2kjrlyj9z4m514vznvbksjir5-libvirt-glib-5.0.0-devdoc \
  /nix/store/1hbjmdhxm7lj05kl9w7i346g575k6v3n-zfs-user-2.4.5 \
  /nix/store/jbcy63nzx9sirz1yfzl9qci9pcjlvbvs-zfs-user-2.3.9 \
  /nix/store/bdr0mrc6wjhf7wak0gd96p7dc5m14cfm-partitionmanager-26.08.3-debug \
  /nix/store/gkdx7f9fn0rxw4yqv12ijxypd4kxhdfi-zfs-kernel-2.3.9-6.6.163 \
  /nix/store/ch5g08xid3k859xazs81vvwwy40di13f-virtnbdbackup-2.53-dist \
  /nix/store/ind7384ahqq2ny6lpd9kyf5w07zg09c6-check-zfs-2.0 \
  /nix/store/i5dp1aamqi41zlvazjvg3mqrr3bg0b95-calamares-3.4.2-debug \
  /nix/store/vjwk00xc7fv1v4saaaaimgbcnd7dmvrh-python3.14-libvirt-python-12.8.0 \
  /nix/store/li42xb6jr261rknyi6vrdam1cl7365v8-libvirt-dbus-1.4.1 \
  /nix/store/0n0c7qfrdvnsr4xxnklwy2v04nf53vqj-kpmcore-26.08.3-dev \
  /nix/store/dz58am1m6isb6wr87irz8l6k1rg6d1x8-ruby3.4-ruby-libvirt-0.8.4 \
  /nix/store/gkfhw4prqici38lib1ig6amqcvlkc1rf-zfs-user-2.4.5-man \
  /nix/store/qqzaqbglkaxzzvcw8j3y7za0pkq4v3a7-libvirt-dbus-1.4.1-man \
  /nix/store/2dql5sr3cgcgj7q8gbg87g9d2zy8njy1-partitionmanager-26.08.3-dev \
  /nix/store/4lss3gflj4ibx8xls5dn1y97vp44h0ka-libzfs-0.2.0.0 \
  /nix/store/dc319f6w32f9xqzcfflyp6pi5ffb8zbz-zfs-kernel-2.4.5-7.3.7 \
  /nix/store/bpc0zm2xqj5r7k2cjrax01i2bwngkxhn-gnome-boxes-50.0 \
  /nix/store/2dm4fvm0n514zxplhm3jz31kxwfypvmk-python3.13-libzfs-2.4.1-4 \
  /nix/store/k7mivaprxcxx037wq383af8q5wwqxsx2-zfs-user-2.3.9-dev \
  /nix/store/bf5nhphxhp7jq8yghqpn2pyi79l2ji3c-zfs-kernel-2.3.9-6.12.120 \
  /nix/store/ha85afihbpfl8r58y9a77l70zgfwjyir-python3.14-libzfs-2.4.1-4 \
  /nix/store/d2np0r5rs1jk08k2vjg4mf5cf1yhrpsx-zfs-user-2.4.5 \
  /nix/store/21mdh0rx9qgqddc048c4s2aba96381a6-zfs-kernel-2.3.9-6.18.66 \
  /nix/store/vllkdqzvrkxkj4b2rsvqjl2npa6da1h6-librenms-26.10.2 \
  /nix/store/xzzc13n8zqag7lz6svg9zsf3wpa3gdsz-zfs-kernel-2.3.9-6.1.193 \
  /nix/store/wbga6bfff2nn8raqi6nnj1kykckf24v4-zfs-user-2.3.9-dev \
  /nix/store/fcr5y22fjy8mz3cmcw1hbzgnkbb9qdr6-sanoid-2.3.0 \
  /nix/store/cn9mm4svkl30w47iy7dmqf7h3x8jdx53-mgmt-1.1.0 \
  /nix/store/4b4zfzgqkysifgivsjx8kcnkf1hc95v9-fastfetch-2.71.0 \
  /nix/store/57m1iwgnq7x5f0ap8arb2xd7czvqmyg9-kpmcore-26.08.3-debug \
  /nix/store/85vmijds5362yhxwdwpnswna1m8xmc62-fastfetch-unwrapped-2.71.0-man \
  /nix/store/5ysx3nx9bq457f2gfqixxpmlypzx3fwv-zfs-user-2.3.9 \
  /nix/store/mylg2ydprxj63kh7dqbsc54w6agj4hg1-zfs-kernel-2.4.5-6.18.66 \
  /nix/store/2y1yyvjz2q7vnyxzgwwa8fz01p6i49xw-zpool-auto-expand-partitions-0.1.1 \
  /nix/store/d7djr070d08zrbiybpml44zdyxplcpfp-zfs-user-2.4.5-dev \
  /nix/store/bc8dm7lpyjb0s1w1cx35js0cjz6bdgma-zfs-user-2.4.5-man \
  /nix/store/ghkca29ijricc8l69skgd21jk1290c4v-virt-manager-5.1.0 \
  /nix/store/5lsyy9549xz1460cm7cmhbfz1552wsm7-libguestfs-1.56.2 \
  /nix/store/mj3dyibgy85yywyf879flxvgy7r23hnj-libvirt-glib-5.0.0-dev \
  /nix/store/7ws7zslwyzgixkv04rynz7a7axxcz2cd-virt-viewer-11.0 \
  /nix/store/bkwxixq3i5zx5jdd6w9kbnfp35pnxppn-appvm-0.6 \
  /nix/store/ij3bf9svfp5imyxfvm2jjzjc37ipplkh-calamares-3.4.2 \
  /nix/store/nk6v1kpaxzw0pyb1div390a3g7a9p2wp-diffoscope-340-dist \
  /nix/store/3nrir8m4blyllwc3mzv8fg4z8cqsrss1-collectd-5.12.0 \
  /nix/store/pdbf7aqsf420r3059f04kzvgfwzn7zba-fastfetch-unwrapped-2.71.0 \
  /nix/store/vvwdinabsqlbq6vr9dzhyhvdjgdq4y5k-field-monitor-51.0 \
  /nix/store/ghah2f8iaq7fqwkykv5lrc015yjq9jbc-durdraw-0.31.1 \
  /nix/store/8a2ya13dxzh2far3sn4yk50vrdlqv9w0-python3.14-libzfs-2.4.1-4-dist \
  /nix/store/p947cia1484bqyzl7i9brv0q8gl36pdj-perl5.42.3-Sys-Virt-12.7.0 \
  /nix/store/gknl6paap3pb1iyd06a2hc4hfyfrq3xb-zfs-user-2.4.5-dev \
  /nix/store/gicp9490m86pn0d4wzs8fibpjdxya80i-python3.13-libzfs-2.4.1-4-dist \
  /nix/store/jsvp10i48sd9bxf4lxkppl2ld99s5nxf-libguestfs-1.56.2-guestfsd \
  /nix/store/ggc4hwvdfy9jssp0v1dx8231jgpkqxwh-zfs-user-2.4.5-man \
  /nix/store/x1d8fl8hzwh4rkizm2g51gnmb4vcc0nf-zxfer-1.1.7 \
  /nix/store/0n4y2a867ap6h527y1r9xj4nl3ram797-durdraw-0.31.1-dist \
  /nix/store/k9d0nmkaca4dk35ddaibi5d1vzy4g1pz-calamares-3.4.2 \
  /nix/store/hpkmb7r319ai8af3lrh0bbd0syzwy1ha-zfstools-0.3.6 \
  /nix/store/f9d6zlbbxj1n1db48kgzlv69xzf85njp-prometheus-libvirt-exporter-2.3.3 \
  /nix/store/f34cnv6m63xdsirkzcbxi6mfd4v8dmqw-partitionmanager-26.08.3 \
  /nix/store/q68gfc1y5dgw3lvnh8nc2ab1jai9fh21-libguestfs-1.56.2 \
  /nix/store/136p0wxd9zj8b8l77vrngk4mvk7sas39-diffoscope-340-man \
  /nix/store/3s7117b447g9cm4mn66rafgvhfm7dxm6-zfs-user-2.3.9-man \
  /nix/store/zcwmh9b3zf0s0wzrk66i74qlwvmqf9ld-libzfs-0.2.0.0-doc \
  /nix/store/1nv3d7iw5gk0imp7rwcq4wy56i55kavg-tzpfms-0.4.1 \
  /nix/store/4cb214lyfd9g722qipgxqyrzg5m43zmc-facter-4.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 67 packages built:

- booster
- appvm
- collectd
- calamares
- calamares-nixos
- easysnap
- facter
- fastfetch
- fastfetch-unwrapped
- fetch
- durdraw
- field-monitor
- haskellPackages.libzfs
- kdePackages.kpmcore
- kdePackages.partitionmanager
- gnome-boxes
- libguestfs (python314Packages.guestfs)
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- librenms
- linuxKernel.packages.linux_6_1.zfs_2_3
- linuxKernel.packages.linux_6_1.zfs_2_4 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxKernel.packages.linux_6_12.zfs_2_3
- linuxKernel.packages.linux_6_12.zfs_2_4 (linuxKernel.packages.linux_6_12.zfs_unstable)
- linuxPackages.zfs_2_3 (linuxKernel.packages.linux_6_18.zfs_2_3)
- linuxPackages.zfs_2_4 (linuxKernel.packages.linux_6_18.zfs_2_4, linuxPackages.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_2_3
- linuxKernel.packages.linux_6_6.zfs_2_4 (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxPackages_latest.zfs_2_4 (linuxKernel.packages.linux_7_3.zfs_2_4, linuxPackages_latest.zfs_unstable)
- linuxPackages_xanmod.zfs_2_3 (linuxKernel.packages.linux_xanmod.zfs_2_3)
- linuxPackages_xanmod.zfs_2_4 (linuxKernel.packages.linux_xanmod.zfs_2_4, linuxPackages_xanmod.zfs_unstable)
- linuxPackages_xanmod_latest.zfs_2_4 (linuxKernel.packages.linux_xanmod_latest.zfs_2_4, linuxPackages_xanmod_stable.zfs_2_4, linuxPackages_xanmod_latest.zfs_unstable, linuxPackages_xanmod_stable.zfs_unstable)
- linuxPackages_zen.zfs_2_4 (linuxKernel.packages.linux_zen.zfs_2_4, linuxPackages_zen.zfs_unstable)
- minikube
- nagiosPlugins.check_zfs
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.guestfs
- mgmt
- python313Packages.libvirt-python
- python313Packages.pyzfs_2_3
- python313Packages.pyzfs_2_4
- python314Packages.libvirt-python
- python314Packages.libzfs
- python313Packages.libzfs
- python314Packages.pyzfs_2_3
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- python314Packages.pyzfs_2_4
- rubyPackages_4_0.ruby-libvirt
- tzpfms
- sanoid
- vagrant
- virt-manager
- virt-top
- virt-viewer
- virtnbdbackup
- zfs (zfs_2_4, zfs_unstable)
- zfs_2_3
- zfstools
- zpool-auto-expand-partitions
- zxfer
- virt-v2v
- diffoscope

---
### `aarch64-linux`

  :white_check_mark: 61 packages built:

- booster
- appvm
- collectd
- calamares
- calamares-nixos
- easysnap
- facter
- fastfetch
- fastfetch-unwrapped
- fetch
- durdraw
- field-monitor
- haskellPackages.libzfs
- kdePackages.kpmcore
- kdePackages.partitionmanager
- gnome-boxes
- libguestfs (python314Packages.guestfs)
- libvirt
- libvirt-dbus
- libvirt-glib
- linuxKernel.packages.linux_6_1.zfs_2_3
- linuxKernel.packages.linux_6_1.zfs_2_4 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxKernel.packages.linux_6_12.zfs_2_3
- linuxKernel.packages.linux_6_12.zfs_2_4 (linuxKernel.packages.linux_6_12.zfs_unstable)
- linuxPackages.zfs_2_3 (linuxKernel.packages.linux_6_18.zfs_2_3)
- linuxPackages.zfs_2_4 (linuxKernel.packages.linux_6_18.zfs_2_4, linuxPackages.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_2_3
- linuxKernel.packages.linux_6_6.zfs_2_4 (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxPackages_latest.zfs_2_4 (linuxKernel.packages.linux_7_3.zfs_2_4, linuxPackages_latest.zfs_unstable)
- mgmt
- minikube
- nagiosPlugins.check_zfs
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- librenms
- python313Packages.guestfs
- python313Packages.libzfs
- python313Packages.pyzfs_2_3
- python313Packages.pyzfs_2_4
- python314Packages.libvirt-python
- python314Packages.libzfs
- python314Packages.pyzfs_2_3
- python314Packages.pyzfs_2_4
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_4_0.ruby-libvirt
- python313Packages.libvirt-python
- tzpfms
- sanoid
- virt-manager
- virt-top
- virt-viewer
- vagrant
- zfs (zfs_2_4, zfs_unstable)
- zfs_2_3
- zfstools
- zpool-auto-expand-partitions
- zxfer
- virtnbdbackup
- diffoscope
