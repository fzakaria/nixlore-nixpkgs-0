From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-deprecated: 1.3.1.20251101 -> 1.3.1.20260520
Date: Thu, 11 Jun 2026 06:14:04 +0000
Message-ID: <530505.c4677725921@nixpkgs.nixlore.dev>
In-Reply-To: <530505@nixpkgs.nixlore.dev>
References: <530505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530505#issuecomment-4677725921
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 530505`
Commit: [`e0c2076f7791a85d908a022918eb98f00056a3eb`](https://github.com/NixOS/nixpkgs/commit/e0c2076f7791a85d908a022918eb98f00056a3eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0c2076f7791a85d908a022918eb98f00056a3eb..pull/530505/head))
Merge: [`80fc52eae90d06a56be3126fa30d80f843dc2f82`](https://github.com/NixOS/nixpkgs/commit/80fc52eae90d06a56be3126fa30d80f843dc2f82)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27326729650/attempts/1

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ncw8g369bnws57wkiymcyqf38rqr66wg-python3.13-swh-objstorage-5.1.0 \
  /nix/store/c9rdf60n4p7g35vnhjv0pzrz52600gzb-python3.13-coredis-5.6.0 \
  /nix/store/p68njnjg8wgm2iwycqp0fx5drasf1q2v-python3.14-swh-objstorage-5.1.0 \
  /nix/store/p2vy4vyysdiz2w6x0kkhdk29lvvqhxpk-python3.13-standardwebhooks-1.0.1 \
  /nix/store/dznxs44kahn2x0zi43avipfdmrs00c5b-python3.14-slowapi-0.1.9-dist \
  /nix/store/imxj1cqvxggp4jgxr5xf2pc6xvz1c6k5-python3.13-swh-scanner-0.8.3 \
  /nix/store/sj8il1ddvnyg3c661g1df2cl1my4k690-python3.13-OctoPrint-1.11.7 \
  /nix/store/nkfarxlj2zzml70sy4cysc5zbz77wrap-python3.13-slowapi-0.1.9 \
  /nix/store/73cm3za3whypkpcbn8r28hvf9k2fdkkq-python3.14-coredis-5.6.0 \
  /nix/store/pc853b21s3ywzwx73gdh142f3s4kbpp5-python3.13-swh-journal-2.0.0 \
  /nix/store/g8l8g1k976fh9vjv4imgbjilsvpv9c3l-python3.13-flask-limiter-4.1.1 \
  /nix/store/4wc17c0b3khsn3hxzb482349dqdfh3a6-python3.14-types-deprecated-1.3.1.20260520 \
  /nix/store/vjajn2rm4ip8xw6w88k1vn80cg1d9hf6-python3.14-slowapi-0.1.9 \
  /nix/store/xc60p9pz77qa1qsisn48f7n6v4ddg9kz-python3.13-swh-model-8.4.1-dist \
  /nix/store/7h50jnr5rggs2jlnq2f4iysi71hikb7j-python3.14-limits-5.8.0-dist \
  /nix/store/4q8dkkdmpzbdrpq6nn08mnahszw1n87x-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/z4jwc1ipi10vrxb4pccj6bb7y9rrajpw-python3.14-coredis-5.6.0-dist \
  /nix/store/nw53axikd4l9wn621fslc2lni13mk1d3-python3.13-swh-export-1.11.7 \
  /nix/store/j2yz5g8jxwa1y9ffizglh5xbr858ip4b-python3.14-swh-model-8.4.1-dist \
  /nix/store/5pf61zdiwn3g29d5wwxpqwj1y2vrbfky-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/j3dq11p2pap08mrb3yn7bqj0nd5lj7r4-python3.13-coredis-5.6.0-dist \
  /nix/store/i52ipaqsdpg5w5k444n70m4b7nd2b9jh-python3.14-swh-scanner-0.8.3-dist \
  /nix/store/p4i4siqvjf14ccavs1lp3js1a7kqfmyr-python3.14-swh-storage-4.2.0-dist \
  /nix/store/bvjkr54v5c7h6ws8x7p2j6216zibm9yf-python3.13-swh-journal-2.0.0-dist \
  /nix/store/928pclmkppx3rq1ggihmcv1v9dm9w527-python3.13-gitingest-0.3.1 \
  /nix/store/n91ksab152i0fgsqk5cngvjva6y4cskh-python3.13-types-deprecated-1.3.1.20260520-dist \
  /nix/store/dvd3hhb4qw8rl18fmkfhb0cv0j6fy7r4-swh \
  /nix/store/168w6l2jp1dww3j6amx004m3wfv8v24c-python3.13-swh-model-8.4.1 \
  /nix/store/wawwwaqr6zhph2pwd7p0xmcplkf808wl-python3.14-limits-5.8.0 \
  /nix/store/i5mv25gr0jh59gav2mf5ky4ling11ikh-python3.14-swh-storage-4.2.0 \
  /nix/store/l7crrrsp6sx1z05x4kbqf71jp32rp9f0-python3.13-swh-scheduler-3.3.2 \
  /nix/store/yq2zz9xw73j286n2v7gg58k5w7vgpz20-python3.13-slowapi-0.1.9-dist \
  /nix/store/mi2zh55ixyib91b9dg686h0safvhxq8m-python3.14-standardwebhooks-1.0.1-dist \
  /nix/store/58jph0j3y4c5b859wlwppm9yb85gvfq1-python3.14-swh-web-client-0.9.2-dist \
  /nix/store/yvlfjsr3lba6q5md4mxhp9kjfk17yg74-python3.13-swh-scanner-0.8.3-dist \
  /nix/store/ksgawmwz4rwaxxnarxgldhn9448ibcs0-python3.13-swh-storage-4.2.0-dist \
  /nix/store/12r4lzzzxa0brd69d22h3lsqv8dg2izb-python3.14-swh-journal-2.0.0-dist \
  /nix/store/9vk2v1qxj0i9928sx5w5q11xw9rila0g-python3.13-limits-5.8.0-dist \
  /nix/store/pcqz53jyv07m38ijc7x3j33fivvlnh7f-python3.14-types-deprecated-1.3.1.20260520-dist \
  /nix/store/gcd7mpjhxy4j2chyqsmly5fzx8bjxyq7-python3.13-swh-export-1.11.7-dist \
  /nix/store/3jqdzk2da0z9gal8ja16b3vlh81jgyz2-python3.14-swh-journal-2.0.0 \
  /nix/store/ywpi3lwl61brw00cbj23jpsb94pshq95-dnsrecon-1.6.0-dist \
  /nix/store/zqzz3mh0ahlric85v440vdgy27n218vd-python3.14-swh-scanner-0.8.3 \
  /nix/store/554ba19rgj9kvc8jpslafdlhswj0q7ws-python3.13-gitingest-0.3.1-dist \
  /nix/store/96id9il0mr421d5z3qk6fbg5gsqgyp8r-python3.13-swh-web-client-0.9.2-dist \
  /nix/store/vy4mxxvdj5f4414v5ly50bpdxmvglhw7-qbit-manage-4.8.0 \
  /nix/store/gjqvny5nyb6pxrc7fj8mfh2ainjvlfc5-python3.13-standardwebhooks-1.0.1-dist \
  /nix/store/nq222p47lhy3w5qw5g1y9799cgiw4l92-python3.14-gitingest-0.3.1-dist \
  /nix/store/ly54jr51b5adr509pgc3yc537gcpswnd-python3.14-swh-scheduler-3.3.2 \
  /nix/store/rca5vh5hipw91wmdbdgbi60hqh0rbyak-python3.14-flask-limiter-4.1.1-dist \
  /nix/store/pzp87himvz041amm1h48c144qijg2bkd-python3.14-gitingest-0.3.1 \
  /nix/store/cgpv6agc5cdfcw12ymsrdnqzmr44i0gl-python3.13-flask-limiter-4.1.1-dist \
  /nix/store/dbrzmivwqz1swp1fzrl5h2hc6xy2aacl-python3.14-standardwebhooks-1.0.1 \
  /nix/store/pygb1vzjqk08bxffmfr97vi45ppfai79-qbit-manage-4.8.0-dist \
  /nix/store/idfqvv5jwz2k3r8cm9v69x3y1cmxg4yy-python3.14-swh-objstorage-5.1.0-dist \
  /nix/store/xm6ip882zyqpr4x7km1f5gks6snr3jyp-python3.13-swh-web-client-0.9.2 \
  /nix/store/1lzfn97lb8jxnx86arfsfwdig98m908y-python3.14-swh-web-client-0.9.2 \
  /nix/store/d41c2bi7sf3p81y7qzwbxk8rsipmkx2c-python3.13-swh-storage-4.2.0 \
  /nix/store/d4045cvx1k1nyd3r1685x7kic86y6s17-python3.13-limits-5.8.0 \
  /nix/store/vwpgdjk1chpz1aqjv0dfvfh1s8wgiiph-python3.13-OctoPrint-1.11.7-dist \
  /nix/store/m9qlqld7b334z9jdlvinak8j3dwq5czi-dnsrecon-1.6.0 \
  /nix/store/n3nq5yvphsl9113h97hm22v42g6sqy1r-python3.13-types-deprecated-1.3.1.20260520 \
  /nix/store/8fqj63izx3b57bzkmzn0aqipqzlbv0xn-python3.14-swh-model-8.4.1 \
  /nix/store/zvkr624rh3jhndk5ljwi52y6k8z9bnp0-python3.13-swh-objstorage-5.1.0-dist \
  /nix/store/b7zm828b99907pq0bqcxy0kcmxlhll3z-python3.14-flask-limiter-4.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ymyxywk6wdp41qmjd3bnizmys7d7f35w-python3.14-swh-web-client-0.9.2-dist \
  /nix/store/cfmhhrcx3ij19zg8kkpndqxa24bgh4yl-dnsrecon-1.6.0-dist \
  /nix/store/p3ryjf296yc0a0gcvi7kj2hbgw0lfrj9-python3.13-swh-scanner-0.8.3 \
  /nix/store/gak54rj3w6w6ckfv57ljxrz5bvksrrrv-python3.13-OctoPrint-1.11.7-dist \
  /nix/store/8fb86hpnp22gn4xg8am88w15kdnrh7lz-python3.14-slowapi-0.1.9-dist \
  /nix/store/jd8ll7sr38xk3srnkmfkgkag0nqzsryx-python3.13-swh-storage-4.2.0 \
  /nix/store/mqbl2bny1ks8vb98pbni5vknbvb1r9vc-python3.14-gitingest-0.3.1 \
  /nix/store/adnlqwsrgz7fks34iwvrf8divdi8qlhp-python3.13-swh-export-1.11.7 \
  /nix/store/442ydw589y60fr2dzn45cq9h2z0c1d9g-python3.13-standardwebhooks-1.0.1 \
  /nix/store/jcyk03jq4sq8kgrgil81mbpf58srpv2i-python3.14-limits-5.8.0-dist \
  /nix/store/xbfpr7p4zn1h8lv1jns259l3g3ay3vvr-python3.13-swh-export-1.11.7-dist \
  /nix/store/x7w9vrppa9g1j41hrsc5y9h70i7bhiwh-dnsrecon-1.6.0 \
  /nix/store/ybczqn4r4rbz5jjgd9h2d74qr57kb31y-python3.13-argilla-2.8.0-dist \
  /nix/store/nificf3x40fl4dzk48dm1gw9712bygv2-swh \
  /nix/store/cmf4lzjpwb132skbaasp5p0m3xr9f224-python3.13-swh-storage-4.2.0-dist \
  /nix/store/cwwppjphl76fv64xsxdphxq1crcb7zqk-python3.14-types-deprecated-1.3.1.20260520 \
  /nix/store/zhm7x606ih7pmbndvb3j6kdlqvb0aapk-python3.14-standardwebhooks-1.0.1 \
  /nix/store/h1z9l006r5pwjvzfbw2y6hrsa0p482rb-python3.13-gitingest-0.3.1-dist \
  /nix/store/3gc3vri10rmjjxc63c9ckny1a12rsl3d-python3.13-gitingest-0.3.1 \
  /nix/store/dyp3n6zbbj0kyg2xdz66cakbm5xmix9n-python3.13-swh-scheduler-3.3.2 \
  /nix/store/s4hqajmbaqfb983z8yadgiqr5spyx72f-python3.14-swh-scheduler-3.3.2 \
  /nix/store/5d32h6w5pw1kxw23si8vx14k9cmdvf2j-python3.13-limits-5.8.0-dist \
  /nix/store/j96l8kmd1sg79sqjzfk6w5z8ypyxyccn-python3.13-coredis-5.6.0-dist \
  /nix/store/8rrj4n51r0d9qchffchhrh9ahk4ddpaj-python3.13-types-deprecated-1.3.1.20260520 \
  /nix/store/pzprdqz192lw61fsl45jn59hdvjd1z5q-python3.14-swh-storage-4.2.0 \
  /nix/store/jih96pdzil5k39v01ym96c0sh6mbcr2m-python3.14-swh-objstorage-5.1.0-dist \
  /nix/store/qfdrnqfyr5zm63sf4yy31967c989vvnk-python3.14-swh-storage-4.2.0-dist \
  /nix/store/j7wv6a4h6d7f32bz082bzxh3v5zwg7yq-python3.14-swh-scanner-0.8.3 \
  /nix/store/51n202z4sx9qxsb2735f9xm7m5gf32d1-python3.14-coredis-5.6.0 \
  /nix/store/jvyp6q341jikmkwdf9xldps1d8jj4fv2-python3.14-slowapi-0.1.9 \
  /nix/store/h905mj6bdm5iykmkanhf0g1f09a0g3rb-python3.13-swh-journal-2.0.0-dist \
  /nix/store/p765rhxapw8zpgdz8f2dz2l413gdjw1i-python3.13-swh-scanner-0.8.3-dist \
  /nix/store/ci7fy25qgddc23z6zxc9pd7sqxaqxw0h-python3.14-swh-web-client-0.9.2 \
  /nix/store/is6wmm04gmwvgy6hxwg1v30bdij1jgv9-python3.14-swh-model-8.4.1 \
  /nix/store/9qk6590wywyhpway815a3j8n6w4lj509-python3.14-argilla-2.8.0 \
  /nix/store/j3rbsvw67m2igab1jmi30gxlbzikda4h-python3.13-swh-journal-2.0.0 \
  /nix/store/z4ajnqq6ji2q3gqpar0zq5f9g532f7nv-python3.13-libretranslate-1.9.6 \
  /nix/store/3lyj3f88hyifa9p1v3kqaw49ckwnjhjz-python3.13-swh-web-client-0.9.2 \
  /nix/store/sklxln5m6i1ygazykwrcq8aagv8qc0wd-python3.13-libretranslate-1.9.6-dist \
  /nix/store/gxvi28hvlbcvfl5z8a8n192iywj95zmw-qbit-manage-4.8.0-dist \
  /nix/store/78k5sf46yznl66xgnzd480znv5psr5xi-python3.14-swh-model-8.4.1-dist \
  /nix/store/rhvhkx6d5774rd24nf5sg40r9pzfm815-python3.13-swh-web-client-0.9.2-dist \
  /nix/store/lf7qlhqaijk3xkn5chnlgk6zmvb4g3my-python3.14-coredis-5.6.0-dist \
  /nix/store/cpaj8g8lrfkri6g7mjvs1r7lh3qqnzfh-python3.14-types-deprecated-1.3.1.20260520-dist \
  /nix/store/58wdpiw1h99xx2akb0k3iqqw36g7xkyp-theharvester-4.11.1-dist \
  /nix/store/qfw06a9rlj8s8iva20djrdgy11mqphwp-python3.14-standardwebhooks-1.0.1-dist \
  /nix/store/ji8sn82yl5if3ahqg0n1arbnfpbx52v6-calibre-web-0.6.26-unstable-2026-03-01-dist \
  /nix/store/hmxrzssvfzdc6shaqm6sfzjdvx9nl9jx-python3.13-swh-model-8.4.1-dist \
  /nix/store/npsf3hmf9q0z3hf2qd0nyc32yqhz6w41-qbit-manage-4.8.0 \
  /nix/store/alrzvvlfs3s0qcqrjf3lv39xn793rd56-python3.13-limits-5.8.0 \
  /nix/store/8qi1412frf6g6m62vwg8nzvya62zv25q-python3.13-swh-objstorage-5.1.0-dist \
  /nix/store/1mdcg3whbh7vc0mqz9sx95dlxl6syvl5-python3.13-coredis-5.6.0 \
  /nix/store/bw7yh72hwb3qgi3l61xz3iwrprqvqdfp-python3.13-flask-limiter-4.1.1-dist \
  /nix/store/ch47pm6mhrl8gff2f7v5l9rhsq36rgnx-python3.13-slowapi-0.1.9 \
  /nix/store/6yga4g71s7v21rjpd6lwal6xv2ab930i-python3.13-argilla-2.8.0 \
  /nix/store/xd81frgvkjl7q899zj11dbkjk291l2al-python3.14-swh-objstorage-5.1.0 \
  /nix/store/x6kfcg1r98lh2kfjmk18kmaa2scq2nki-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/gs2hnmh5kjmgi1wv56z0qlq1ziny8rxk-theharvester-4.11.1 \
  /nix/store/biv3p8pkm348sxdkh30qf7spjk1g9s84-python3.14-swh-journal-2.0.0-dist \
  /nix/store/znf03iw9cb7xwk0fwn4f1wmyf6m5cawg-python3.14-swh-scanner-0.8.3-dist \
  /nix/store/fxhfy6ah2xycsd0b3dj6zwzs3qpjvbpr-python3.13-OctoPrint-1.11.7 \
  /nix/store/5jdfcxxdjk1z4na9dv7q5n3z0xfysfhn-calibre-web-0.6.26-unstable-2026-03-01 \
  /nix/store/q58ln2bk0jz398qnbbw6abjn86s8r5as-python3.13-swh-objstorage-5.1.0 \
  /nix/store/szjbc8npi1fxgmyzb01z27sn4a00pvcz-python3.14-flask-limiter-4.1.1 \
  /nix/store/9qpv1mnvirrp4syb6xisbr7h3hrdf259-python3.13-slowapi-0.1.9-dist \
  /nix/store/y4y9qky7nvx6a50hbj4ypa2cx8h66jnj-python3.13-flask-limiter-4.1.1 \
  /nix/store/8hb1kv6fwnlv39wvd9csl2li662iqy2y-python3.14-gitingest-0.3.1-dist \
  /nix/store/38n4cv8mqiq02pqdqdl0hkk5dv3lhqs6-python3.14-argilla-2.8.0-dist \
  /nix/store/p9xc5fx6dyfp26ljr8f9mncpwimy0hc8-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/g81dnk94ia6yj998iy92kgppdfaak14r-python3.14-limits-5.8.0 \
  /nix/store/jppxf69fbvqk6zb0xba2bcq61fhzm5cc-python3.13-types-deprecated-1.3.1.20260520-dist \
  /nix/store/872gw5bn25r8h4csdqw92k751h53qfb8-python3.14-flask-limiter-4.1.1-dist \
  /nix/store/jf182q0xnz9alxzzw039swjj7xgrbs33-python3.13-standardwebhooks-1.0.1-dist \
  /nix/store/zmqm1872vsriyk498jakxqyc4wspb2vf-python3.14-swh-journal-2.0.0 \
  /nix/store/4n7rcp01r1nnkxclpfqfcl9xg0102ak9-python3.13-swh-model-8.4.1
```
---
### `x86_64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- calibre-web
- python314Packages.swh-export

  :white_check_mark: 33 packages built:

- dnsrecon
- gitingest (python313Packages.gitingest)
- octoprint
- python313Packages.coredis
- python313Packages.flask-limiter
- python313Packages.limits
- python313Packages.slowapi
- python313Packages.standardwebhooks
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-model
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python313Packages.types-deprecated
- python314Packages.coredis
- python314Packages.flask-limiter
- python314Packages.gitingest
- python314Packages.limits
- python314Packages.slowapi
- python314Packages.standardwebhooks
- python314Packages.swh-journal
- python314Packages.swh-model
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.types-deprecated
- qbit-manage
- swh

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- python314Packages.swh-export

  :white_check_mark: 38 packages built:

- calibre-web
- dnsrecon
- gitingest (python313Packages.gitingest)
- libretranslate (python313Packages.libretranslate)
- octoprint
- python313Packages.argilla
- python313Packages.coredis
- python313Packages.flask-limiter
- python313Packages.limits
- python313Packages.slowapi
- python313Packages.standardwebhooks
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-model
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python313Packages.types-deprecated
- python314Packages.argilla
- python314Packages.coredis
- python314Packages.flask-limiter
- python314Packages.gitingest
- python314Packages.limits
- python314Packages.slowapi
- python314Packages.standardwebhooks
- python314Packages.swh-journal
- python314Packages.swh-model
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.types-deprecated
- qbit-manage
- swh
- theharvester
