From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.quart: 0.22.0 -> 0.23.1
Date: Fri, 23 Oct 2026 04:19:41 +0000
Message-ID: <561091.c6357284201@nixpkgs.nixlore.dev>
In-Reply-To: <561091@nixpkgs.nixlore.dev>
References: <561091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561091#issuecomment-6357284201
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561091`
Commit: [`da965c72c3d32f603d2568f72235825283e855f5`](https://github.com/NixOS/nixpkgs/commit/da965c72c3d32f603d2568f72235825283e855f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da965c72c3d32f603d2568f72235825283e855f5..pull/561091/head))
Merge: [`4f267040addc03a4bb396c699495f9525ce0478f`](https://github.com/NixOS/nixpkgs/commit/4f267040addc03a4bb396c699495f9525ce0478f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39881013806/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7lh02ym9b09bfgfjl4nf4xhz41af1cb0-python3.14-gerbonara-1.6.3 \
  /nix/store/shjkd2xbl7zjhhx6bm5ip3074ysdl0pb-python3.14-netbox-inventory-2.7.1 \
  /nix/store/xczdw9kv20ppdk8715fn10zmdgcw4w0a-python3.13-quart-schema-0.24.0 \
  /nix/store/ny8ryqr5k73zp0n99jsxjiphmv94kxr8-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/c5q6a6jn42f85qbk2yc8dcrkq5j7bsqc-python3.14-netbox-bgp-0.20.2 \
  /nix/store/ki1cbn881vpm0ig79d8pljzff4dvzivr-python3.13-aioprometheus-22.5.0-unstable-2023-12-27 \
  /nix/store/dwrbm5hv45v0g8538kz6i3zfkl4xk48r-python3.13-json-logging-1.5.1 \
  /nix/store/4padja490bxnlq0f7bqpgmymxg77bi5y-dyndnsc-0.6.1-unstable-2024-02-25 \
  /nix/store/4ky25aa3lah57cl0ykl84kiyqq4cjv75-python3.14-netbox-routing-0.5.0 \
  /nix/store/5db7mv37xg2r5ypm1sxjmyz8hwgn73hy-python3.14-netbox-documents-0.8.5 \
  /nix/store/507sv0kfj65zcjgw82kwajgj497vy8g3-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/0grvbpqiwic0l49am8lnfs0ajmxilfv3-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/7lndqi9gsf6d97dhb9h6kiljdy3la9i3-python3.14-netbox-data-flows-1.5.4 \
  /nix/store/djc2qmfmz43pgpw6a35ddp4gs0kd1n5b-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/w659q0xppgmvdwkapzm8l9r9dmyqs7yk-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/3lr2929b22ngmvxp5dwi13v7wb7hq40h-python3.14-netbox-custom-objects-0.7.0 \
  /nix/store/9sqsnj9f37k4n4hayfbzdds65hj20hx5-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/2qjx9k12mpnijkdlrgdsqkyhsz7ibk66-python3.14-netbox-security-1.6.8-dist \
  /nix/store/02lhx27hkx7r7jmwvjrvhp4mwpffd6ns-python3.14-json-logging-1.5.1-dist \
  /nix/store/fbpbgjv9dr12dl0pmcp2hws6bdi749fj-python3.13-gerbonara-1.6.3 \
  /nix/store/w6mjl8fifghsg4mf65qwfkkscyj05d1c-python3.14-aioprometheus-22.5.0-unstable-2023-12-27-dist \
  /nix/store/c0cgj3nfib8m23mi82p1pgsqiq6hlyc9-python3.14-netbox-secrets-3.1.1-dist \
  /nix/store/vbgbg04i3989wqn0hblv010pz8wnxwzp-python3.14-netbox-topology-views-4.7.0 \
  /nix/store/rlk7ms1cmssmsijv5xqgwflr378fkg88-dep-scan-6.3.0-dist \
  /nix/store/b8vn3sgxbc5wb32jgpghw5lhmiy1av1p-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/wpr33k1qcgbjncckr16zccbv15npvah6-dyndnsc-0.6.1-unstable-2024-02-25-dist \
  /nix/store/4y6j8jmz01yzg9d3g4736kpqi62dvs8y-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/0788spwhz6rnz9vm2fybykjmryyf8d8y-python3.14-strawberry-graphql-0.319.0-dist \
  /nix/store/dhx2f43ar0z6za47ah0wrhm3x4g342sv-python3.14-netbox-lifecycle-1.1.10-dist \
  /nix/store/cwgchl0j9fifz2fi0lamwmk9ncygxami-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/ravd0b9kryp207r40pv64r0k1kw7wfj5-python3.13-ds-server-lib-6.3.0 \
  /nix/store/kbp4qpdbxqyg2ciixkbn0fvbnxds5zl8-python3.14-cross-web-0.7.0-dist \
  /nix/store/lka4cm1z3yfhiad2zj3lacjacmqi6w6j-python3.14-netbox-contract-2.5.0 \
  /nix/store/ri9pjs8609acgssd4n55zb9ndnjfwswj-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/59rsck91ydvrxflkhd7mhkwaiwnzg4sc-python3.14-strawberry-graphql-0.319.0 \
  /nix/store/wq54ncpi296rxbv4rnpf1hbmdgrmdpyg-python3.14-strawberry-graphql-django-0.86.5 \
  /nix/store/r5ixwhrlcp8dg19x9zlg8j6v9iyl3yg0-python3.14-strawberry-graphql-django-0.86.5-dist \
  /nix/store/d97hh6i59ph5d3q0jyli42x8f4gi2m04-python3.14-aioprometheus-22.5.0-unstable-2023-12-27 \
  /nix/store/w89zvf1b8q8z7rixz7v6llgklgrx4j8s-python3.14-cross-web-0.7.0 \
  /nix/store/hqb0436b7kmmjvvzbmqyxlj7j1irwpy0-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/jydm9lz62f2vkl7s5csp39d9g9vz6s2g-python3.14-netbox-config-backup-2.2.2 \
  /nix/store/0dra3qd1jwfh08fzpjdhrv6vkd6r7qx6-netbox-4.7.3 \
  /nix/store/9r8mdy64mqc0adsdabmws6rqkisl8b2c-python3.13-gerbonara-1.6.3-dist \
  /nix/store/j1qbf35zn0ns602jw15g0islnmjs5pq8-python3.14-netbox-contract-2.5.0-dist \
  /nix/store/m94x3nxdi8fsizky256fq21dbh6z3m8b-python3.14-ds-server-lib-6.3.0 \
  /nix/store/79vrjcjjzy1y0kkksrhkw3n6588r0yfs-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/9b64xn4indkqklg2vzy41z36sd01l9vk-python3.14-quart-schema-0.24.0 \
  /nix/store/4kp3k48a56rznbxq3js2n5zqr1v61w56-python3.14-netbox-data-flows-1.5.4-dist \
  /nix/store/1xw119kpmx45hsyg29ap9f9dwhb5dx6k-python3.14-gerbonara-1.6.3-dist \
  /nix/store/i94knyhmcsk2kzh2a9d7li74fhdf144q-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/0k5m4wv3cggmp22k9ys7j2j7s78g7xg8-python3.14-quart-0.23.1 \
  /nix/store/926khdyxl3450nq713m21ma73sw3vy5q-python3.14-netbox-lists-4.0.4 \
  /nix/store/l1jl4fn849xi2h5314dbda0xwiwka0pi-python3.14-netbox-config-backup-2.2.2-dist \
  /nix/store/f9gspvciiqqkl7qvbmxs80044q7yadsz-python3.14-netbox-lifecycle-1.1.10 \
  /nix/store/yzzznj3d75gl75gdp8fd8pa2j1fck7r6-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/fg7qzbvmyl03g75508w0cikkfmccadw0-python3.14-netbox-routing-0.5.0-dist \
  /nix/store/j6cd2rnbxgc1igl3g9jp4nlbjv7h6k3r-python3.14-netbox-topology-views-4.7.0-dist \
  /nix/store/cwppsfpbsk76lnsfzncrfx4wbhgv693r-python3.13-aioprometheus-22.5.0-unstable-2023-12-27-dist \
  /nix/store/h9klx7dkcfswfh2qp06n2zmadf49rwx7-python3.13-quart-schema-0.24.0-dist \
  /nix/store/rhy571s30nm4mc7wp4jkxlz87f86kpvc-dep-scan-6.3.0 \
  /nix/store/qwwdrp51zimsm88vnjynbk3jp8rjnyck-python3.14-json-logging-1.5.1 \
  /nix/store/2lpxaipabsx4ssqcs03cl531zilsn21k-python3.14-netbox-attachments-12.0.0 \
  /nix/store/jfy4s3425l9s0ffgx4kbi9slqizlr4l5-python3.14-netbox-secrets-3.1.1 \
  /nix/store/qvjigf8bn71n33n8byws1sgf0wa1fxdw-python3.13-quart-0.23.1 \
  /nix/store/pcqm13csslk90y95p1v4jf6ky8fl8699-python3.14-ds-server-lib-6.3.0-dist \
  /nix/store/59xkgvxqzf1j2cbqqlphjxm7flslibwc-python3.13-quart-0.23.1-dist \
  /nix/store/063cahlh8yznmidr1irvwj56080mhwxk-python3.13-ds-server-lib-6.3.0-dist \
  /nix/store/x21pdbkw50dmpz9a7mrv9d7wnmms0lwx-python3.13-json-logging-1.5.1-dist \
  /nix/store/sf5ig911p1sjfgakcfahxxwk7vyxw5hr-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/ca5bqx2msjkchscr3rqz8x22s1yyaqqd-python3.14-quart-0.23.1-dist \
  /nix/store/z0h5bm11sf430v5y7z50q87467m6jfsw-python3.14-netbox-security-1.6.8 \
  /nix/store/1chlc4xdlnbjvvx4m6mq94np92z22m94-python3.14-netbox-custom-objects-0.7.0-dist \
  /nix/store/frifigi4z2lz8gcqsb2q8msq2ybqnkll-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/y2az47qi7il2my8dyv5xky471h4z33pf-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/nb3yb4f7zli7y1phy36bscix8vsy86d5-python3.14-quart-schema-0.24.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/phsww5b3j0dhbv43ffcppqsr8gl6l37v-python3.14-json-logging-1.5.1-dist \
  /nix/store/1gxhgy26j4672l84p3pxaqxfxwzdly41-python3.13-strawberry-graphql-django-0.86.5-dist \
  /nix/store/xr8wv9pzhgk4srygq54xap8725sd73dw-python3.14-quart-schema-0.24.0-dist \
  /nix/store/0bn2iwqg2xc9a7qac47z6hik4wif9vci-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/9rc7xlqimszbxm7rfnfxh747frdbdgqg-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/1qx6lbh3cz8m0a6aicpv3faz6iaqj0ha-python3.14-netbox-routing-0.5.0-dist \
  /nix/store/7k97mcgqq572112dbyzz60rwajyl84yy-python3.14-netbox-contract-2.5.0 \
  /nix/store/68n5p24dmy0hsijwqfwyzw2janm9scw1-python3.14-strawberry-graphql-0.319.0 \
  /nix/store/pzjkm0hqfhp5p90w76q707prf9y44rm8-python3.14-netbox-custom-objects-0.7.0 \
  /nix/store/v47cww14mdsjf87wfpmzqz69a3hjzk70-python3.13-quart-schema-0.24.0 \
  /nix/store/8yac193fw0d4i8nzmvsv37sfzbr7jr34-python3.13-quart-schema-0.24.0-dist \
  /nix/store/0jz28dvgb4f3wfan3ns9kz8l9gna8sfs-python3.14-quart-schema-0.24.0 \
  /nix/store/zm35lq84wdj83ksj1497h5277g02sfjr-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/ll41kbqcpva0dpa6z65h8r27wx7lcrv6-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/k6rl2kyrvqp61j8cpilvyw41r3ghm9ik-python3.14-netbox-secrets-3.1.1-dist \
  /nix/store/5g9arjbflpq1rnrp20vb5q6d07z4z265-python3.14-netbox-attachments-12.0.0 \
  /nix/store/if740jfrq5g20wf2w5aqx7lx7jgb8adz-python3.14-aioprometheus-22.5.0-unstable-2023-12-27 \
  /nix/store/nzp2dm52n7iv4q4nx3ll7phsb283gyzh-python3.14-netbox-data-flows-1.5.4-dist \
  /nix/store/xhr6y2vq7x45g604mywsgm989l4iz41x-python3.14-netbox-lists-4.0.4 \
  /nix/store/zn4xnpk9pa6q62qh5s785mm734hy0w74-python3.14-gerbonara-1.6.3 \
  /nix/store/q7kv9d77iba0d0lpx5pkzkki814dc2jb-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/l7bryhyj201z8majc3dn176vg0zgjmi3-python3.14-netbox-contract-2.5.0-dist \
  /nix/store/94fiaxpjf65z9f4ivzhljgydnxjki0ia-python3.14-netbox-security-1.6.8 \
  /nix/store/krl4i12gw1piwp2mh014hjids2091s2b-python3.13-json-logging-1.5.1 \
  /nix/store/lrb7g3x574yg5jrd1drqvklz38hx9jch-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/iacl6q64ri6jvd7l8pcmv9hrznkjqjys-python3.14-quart-0.23.1 \
  /nix/store/c26wb5rvmmhj27iqx1pkfy3v3ayjz0mc-dep-scan-6.3.0 \
  /nix/store/fcq4dg0br6a7ikn2va7307ng50g95qbx-dep-scan-6.3.0-dist \
  /nix/store/nw8arqrhfjpbfsi1jha27k8231244g99-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/i4vw4l16rz028ajiir6vlv337p0x49jb-python3.13-aioprometheus-22.5.0-unstable-2023-12-27-dist \
  /nix/store/kib6yyqw8laawn72v5cimvgmvj4w6nms-python3.14-ds-server-lib-6.3.0 \
  /nix/store/n8a799p2s2czi7r48fx534gp243rbxq6-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/nnxmizfgfgak8r03wh77l9ibyfzd70hw-python3.14-ds-server-lib-6.3.0-dist \
  /nix/store/zd4qpb0gdkncd96rhb3y06ydd2g1nsnv-python3.13-strawberry-graphql-django-0.86.5 \
  /nix/store/7grak5cfzxm8yx3k7kh7ccxch0wn0qz4-python3.14-netbox-security-1.6.8-dist \
  /nix/store/x66rj788x4kxgpzfxvj59a0q7vg9hj3n-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/718ibzii465sq93cfxqg28bq1mcbd7a0-python3.13-ds-server-lib-6.3.0-dist \
  /nix/store/s6lhi2k5lib72qbzlq3g4kqg7zbcrc9a-python3.14-strawberry-graphql-django-0.86.5 \
  /nix/store/pvnli5bjyvgv3pvm8h8p04qf3ayajarb-netbox-4.7.3 \
  /nix/store/8mx50gd5g0a66w5ii16kl9lvsa3x31gk-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/7algj80v6mgmvp1i8d0yq1aa56jlg8pq-python3.14-netbox-secrets-3.1.1 \
  /nix/store/zgal5wzac1shlmh56lz03rh76xj0mn5y-python3.13-aioprometheus-22.5.0-unstable-2023-12-27 \
  /nix/store/np3s3jbnmd2mbqjf2315dgfqlw0cm22m-python3.14-strawberry-graphql-django-0.86.5-dist \
  /nix/store/w1pf8fvdvksnnrf98m9k1h5zc7w7m263-python3.14-strawberry-graphql-0.319.0-dist \
  /nix/store/kw0i8p498cd40qi4di5z730dhsvkpv7n-python3.14-netbox-bgp-0.20.2 \
  /nix/store/04majs5zh6v3jxcv8dfvf287n4n5sy1j-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/spl4zdyhcdj4cirs2kh39xzdvkvd3ch5-python3.14-netbox-config-backup-2.2.2-dist \
  /nix/store/kd21l5l7qmghbw9bk46qq2i98l4xh2c2-python3.13-cross-web-0.7.0 \
  /nix/store/74ss372g1nk66kyddxlxxfl0b0i2c4cc-python3.14-gerbonara-1.6.3-dist \
  /nix/store/iss36wdqis0zdmx6vnqx1mbc2iwii19a-python3.14-netbox-routing-0.5.0 \
  /nix/store/c2k8z8wslgndzwbwazs7qvjg2wv3qa0y-python3.13-gerbonara-1.6.3 \
  /nix/store/5vg8579bir4brysrgkci28wvakq3wcsi-python3.14-netbox-custom-objects-0.7.0-dist \
  /nix/store/ijnx04a9ppjks48yvhbb2n3iisgpdllv-python3.14-netbox-documents-0.8.5 \
  /nix/store/n1829fcyc8pc4pnnw7vzpncj71mqx42j-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/2j9dczxdhqmrvdxq5qjcy8llpx7brag0-python3.14-cross-web-0.7.0 \
  /nix/store/z6ljmsch9gdl1sqkf7dql0nkz8p7kk5z-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/82dp5b7ycx34fz4g1ii4yx2yaz5vgp96-python3.14-cross-web-0.7.0-dist \
  /nix/store/09k0h35c7j7pbhxhhb569yv0677pw3ga-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/jnkwxslv2k5nh4mfyccrzjj31d8zbg69-python3.14-json-logging-1.5.1 \
  /nix/store/yyxpx2ip967r5xn30d6r5rf1a1m340ia-python3.13-strawberry-graphql-0.319.0-dist \
  /nix/store/1qqbvdsi3il0j881l9a9fqpfyqgp1ppk-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/8gvpl8xxnwm79am4441dlhzy8xn6hapd-dyndnsc-0.6.1-unstable-2024-02-25-dist \
  /nix/store/ra7fql3lwrxxn3mqf5qhsrh5pkv5xg9q-python3.13-quart-0.23.1 \
  /nix/store/7d8l7xy37dhw75hy5yii3v4krrpcgn60-python3.13-gerbonara-1.6.3-dist \
  /nix/store/ndd796n6yapdyng6g0mmn6gqnfq17ry4-python3.14-netbox-lifecycle-1.1.10-dist \
  /nix/store/z1jhkq3hif0kxrx5zbxm1i1wq02z3p9l-python3.13-ds-server-lib-6.3.0 \
  /nix/store/dch4785kmi2g5syky8gyl3wyahzq87z6-python3.13-strawberry-graphql-0.319.0 \
  /nix/store/g2fhvb33h12nn71nf6xk486mly7l8kxj-python3.14-netbox-topology-views-4.7.0-dist \
  /nix/store/37kji8ajazf0hk5yya84dh3hjvzxg092-python3.14-netbox-data-flows-1.5.4 \
  /nix/store/8528gahhys40ph6b856ny02xxawr48n4-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/sryy7wn39s6z1a26f8krsp0pc0jsvg83-dyndnsc-0.6.1-unstable-2024-02-25 \
  /nix/store/iml8147dqz6pb8xqby9nhrg50fjm9ixk-python3.14-quart-0.23.1-dist \
  /nix/store/iiqy99gqs3755dqwi30s9zxdrfnp5dpj-python3.13-json-logging-1.5.1-dist \
  /nix/store/z2wq2wnzi0vqmfrimv2phxwbsjr9fz69-python3.14-netbox-config-backup-2.2.2 \
  /nix/store/nqh1pr7cjn1yqwhv58x6npkdwvgb9ipr-python3.14-netbox-inventory-2.7.1 \
  /nix/store/9h6xnn36y61sd5l7i2kkdb501cfrff92-python3.14-netbox-topology-views-4.7.0 \
  /nix/store/l6f5njlmibmicryyxjjv92z092x60bnm-python3.14-aioprometheus-22.5.0-unstable-2023-12-27-dist \
  /nix/store/5pavl68y7zprc7pxcxbmnsb4dhpb5662-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/6ngxhxwwnywgm0v6wwbicj9xr7b8q3xg-python3.13-quart-0.23.1-dist \
  /nix/store/cdh3i8dm8maf1xfsn45njyizr34j5cn1-python3.13-cross-web-0.7.0-dist \
  /nix/store/fvkpmhdyihrsc47apqr89hxahabxs1h1-python3.14-netbox-lifecycle-1.1.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/330q6hc6l2k8q7ppsicrxg74jrlkk3mf-python3.14-quart-0.23.1-dist \
  /nix/store/dsihjf7w4vsy0m89c3gdqk5whj521sbf-python3.14-aioprometheus-22.5.0-unstable-2023-12-27-dist \
  /nix/store/gxkiy251h4pr5k4afwhsdy96pnl1wmap-python3.14-quart-schema-0.24.0-dist \
  /nix/store/g7bnc2m4jbxxc0fnqldmlgphx2jzm927-python3.13-json-logging-1.5.1-dist \
  /nix/store/pqayna41ngp5w7rj8fl7crnyqkckbhgi-python3.14-quart-schema-0.24.0 \
  /nix/store/k7z51z6wa184nlmfj61iw0bs32529j17-python3.14-quart-0.23.1 \
  /nix/store/lmsdi5ambj098qd7y96f9347nhqcplqi-python3.13-aioprometheus-22.5.0-unstable-2023-12-27-dist \
  /nix/store/zc27a94f6m0xsmbgarx7p3hvma7j59r9-python3.13-json-logging-1.5.1 \
  /nix/store/22ny0h0h95nvykmnx95wrh3b69amzwhv-python3.14-ds-server-lib-6.3.0-dist \
  /nix/store/jk492f2is9i7mlwhanzpf1f114qjs3n1-python3.13-aioprometheus-22.5.0-unstable-2023-12-27 \
  /nix/store/2i95qs2pf8nlqzqdc4a7lg5vjnxadw9g-python3.14-aioprometheus-22.5.0-unstable-2023-12-27 \
  /nix/store/7bwbcs86aaa6ngwlqzg44jzxpffka981-python3.14-json-logging-1.5.1-dist \
  /nix/store/x5k7rv1qiip7ymy23mixjpdk3m23k8xa-python3.13-ds-server-lib-6.3.0-dist \
  /nix/store/c6xjri1zc8hr0zc113q9f8hc39n9m988-python3.13-quart-schema-0.24.0-dist \
  /nix/store/hajaw1zx19prbaj5g085rrpy5gy0w5zf-python3.14-ds-server-lib-6.3.0 \
  /nix/store/3i455zljm0g5jska732a9r6fzby363pg-python3.13-ds-server-lib-6.3.0 \
  /nix/store/5mha14jrzjv0whm57329cvnjfkvyvfgx-dep-scan-6.3.0 \
  /nix/store/m76sn9sdpaicpp0p5jdi4lh96c3jy01p-python3.13-quart-0.23.1 \
  /nix/store/31b48j4qmbp7s90j7ky3zqlhsy2l4l6r-python3.13-quart-0.23.1-dist \
  /nix/store/qbb0znb9zwwmfvzf34hwz4i9jr518grd-dep-scan-6.3.0-dist \
  /nix/store/2fr4p3da3izz369qzxx919p3w3d0m27z-python3.13-quart-schema-0.24.0 \
  /nix/store/vqx6nvvbvp0123807miysmlrahzxhi1l-python3.14-json-logging-1.5.1
```
---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- netbox_4_6

  :x: 12 packages failed to build:

- gerbolyze
- python313Packages.quart-cors
- python313Packages.quart-trio
- python313Packages.cross-web
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql-django
- python313Packages.vllm
- python313Packages.kserve
- python314Packages.quart-cors
- python314Packages.quart-trio
- vllm
- python313Packages.torchrl

  :white_check_mark: 38 packages built:

- dep-scan
- dyndnsc
- netbox
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- python313Packages.ds-server-lib
- python313Packages.gerbonara
- python313Packages.json-logging
- python313Packages.aioprometheus
- python313Packages.quart
- python313Packages.quart-schema
- python314Packages.aioprometheus
- python314Packages.cross-web
- python314Packages.gerbonara
- python314Packages.json-logging
- python314Packages.quart
- python314Packages.quart-schema
- python314Packages.ds-server-lib
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql-django

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- netbox_4_6

  :x: 5 packages failed to build:

- gerbolyze
- python313Packages.quart-cors
- python313Packages.quart-trio
- python314Packages.quart-cors
- python314Packages.quart-trio

  :white_check_mark: 41 packages built:

- dep-scan
- dyndnsc
- netbox
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-config-backup
- python313Packages.ds-server-lib
- python313Packages.gerbonara
- python313Packages.json-logging
- python313Packages.quart
- python313Packages.quart-schema
- python313Packages.aioprometheus
- python313Packages.cross-web
- python313Packages.strawberry-graphql
- python314Packages.aioprometheus
- python314Packages.ds-server-lib
- python314Packages.gerbonara
- python314Packages.json-logging
- python314Packages.quart
- python314Packages.quart-schema
- python314Packages.cross-web
- python314Packages.strawberry-graphql
- python313Packages.strawberry-graphql-django
- python314Packages.strawberry-graphql-django

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 15 packages marked as broken and skipped:

- dyndnsc
- netbox
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- netbox_4_6

  :x: 12 packages failed to build:

- python313Packages.cross-web
- python313Packages.gerbonara
- python313Packages.quart-cors
- python313Packages.quart-trio
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql-django
- python314Packages.cross-web
- python314Packages.gerbonara
- python314Packages.quart-cors
- python314Packages.quart-trio
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql-django

  :white_check_mark: 11 packages built:

- dep-scan
- python313Packages.aioprometheus
- python313Packages.ds-server-lib
- python313Packages.json-logging
- python313Packages.quart
- python313Packages.quart-schema
- python314Packages.aioprometheus
- python314Packages.ds-server-lib
- python314Packages.json-logging
- python314Packages.quart
- python314Packages.quart-schema
