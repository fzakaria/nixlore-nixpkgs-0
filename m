From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiothreads: 1.1.1 -> 1.1.4
Date: Thu, 22 Oct 2026 10:47:07 +0000
Message-ID: <568590.c6338880385@nixpkgs.nixlore.dev>
In-Reply-To: <568590@nixpkgs.nixlore.dev>
References: <568590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568590#issuecomment-6338880385
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568590`
Commit: [`194060053463c40f59ef126035f438f514b768b4`](https://github.com/NixOS/nixpkgs/commit/194060053463c40f59ef126035f438f514b768b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/194060053463c40f59ef126035f438f514b768b4..pull/568590/head))
Merge: [`e1be5994b0a5cb18cdbdc25b9f0c67b4908dc416`](https://github.com/NixOS/nixpkgs/commit/e1be5994b0a5cb18cdbdc25b9f0c67b4908dc416)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39646398776/attempts/3

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ly6rdldvyrf00vpnjvwjlklxdwnws5z-python3.14-fastmcp-3.4.7 \
  /nix/store/vgjh14c5mx4j8fx43fwl40zgkcnqayb9-python3.13-aiothreads-1.1.4 \
  /nix/store/m2jklrb8a65sgy3p669ng4w1g7w8vl11-python3.14-ha-mcp-8.6.0-dist \
  /nix/store/fk3s23xfcr2bgb5mr52y97viixa857iv-python3.13-ha-mcp-8.6.0-dist \
  /nix/store/dyx6h9nb9aad30k40yz0jay4d62zqkvr-music-assistant-2.10.6 \
  /nix/store/jzmkb9jm6d9lvhi90isv17xb5yfnx2dd-python3.13-velbus-aio-2026.9.0-dist \
  /nix/store/d9rmczzyi0w8xdflngwsb4f9zc0zffxp-python3.14-py-key-value-aio-0.4.5 \
  /nix/store/rddizl6ch7ggb29i610mksfbhrks5s6s-python3.13-aiofile-3.12.3 \
  /nix/store/vyzs0g89zm1yk08r6bi1r69263g7j48n-python3.14-aiomisc-pytest-2.0.0-dist \
  /nix/store/gii1cib6irlc3a3z8p55gp8f2y6vp3w3-python3.14-caio-0.12.9 \
  /nix/store/zkflj7g4cfm1b2cb78zki9zrn13qwap2-python3.13-aiomisc-18.0.28-dist \
  /nix/store/0vn7dmfgr2xm279cp6njr4clvcpgdck2-python3.13-fastmcp-3.4.7 \
  /nix/store/23qs14ivsh0483hf0mfxcxcddc7abcaa-python3.13-ha-mcp-8.6.0 \
  /nix/store/6616nlv50681kkqvy8fcj4xmqd2gvpp7-python3.14-ha-mcp-8.6.0 \
  /nix/store/brv9k1ldk3v9xrsisyj1k1cfy6822zaq-pdf-mcp-1.21.0-dist \
  /nix/store/nnynzgm8nhkppyxyw2kw7p7ycjlasvw2-python3.14-aiofile-3.12.3 \
  /nix/store/q6mkg1x7gszya41blgv73sx0r13ghfn8-mcp-nixos-3.0.1-dist \
  /nix/store/bbmzc0518zg6lqr1zpqbqcl3fvln77q2-python3.14-ha-mcp-8.6.0 \
  /nix/store/rjk683bigybnc7sf518rqzv5s762dqny-python3.14-pydocket-0.25.2 \
  /nix/store/vlnq85sa9a8jckmz2kz23bahcvhd8ml4-python3.14-pydocket-0.25.2-dist \
  /nix/store/z4vrq2rgw2g097ym0snn6k6qlhvkyw7p-python3.13-aiofile-3.12.3-dist \
  /nix/store/231w4h1k4md2857q02j9c862lj1m0yji-python3.13-py-key-value-aio-0.4.5-dist \
  /nix/store/h2czqkfr0k0xgrlw694pspcv7291cp6k-python3.14-aiothreads-1.1.4-dist \
  /nix/store/gg76rg1ry2yrq0kq4d11b4h4q3kl3yi0-python3.14-aiomisc-pytest-2.0.0 \
  /nix/store/78y01b4qcgyq5sfhdfm9nf7gflhjycdi-python3.14-aiomisc-18.0.28-dist \
  /nix/store/d1m27fgpcv6pgpzjwmj64qhxxk7p3zy6-oterm-0.14.7-dist \
  /nix/store/3kw0rlc3fjj4cgaa6606ppyab78ainqj-python3.13-caio-0.12.9-dist \
  /nix/store/mdc7wh3qpgipn8sbbz52n31v7sx6y87l-python3.14-caio-0.12.9-dist \
  /nix/store/49ap6vhlglghxb87sfsirldggr3kn0k1-python3.14-pylitterbot-2025.7.0 \
  /nix/store/9vd0w7dbp3mfbq077z3msv8yyfa2f25b-python3.14-pylitterbot-2025.7.0-dist \
  /nix/store/bsn501wi7g62v9j834y62xj1hidgdlc3-python3.14-velbus-aio-2026.9.0-dist \
  /nix/store/y1xvlrpzvgkfj8nfvskwa6a76493vpb1-oterm-0.14.7 \
  /nix/store/bgdh76z87v668bsc9vpy1ss1w7d3clfh-python3.13-aiomisc-pytest-2.0.0 \
  /nix/store/n9m2z61f5jxfa15aicdqh6kd6yjdrfpv-python3.13-pylitterbot-2025.7.0 \
  /nix/store/dc6yp00b2bg9a0hx2l1zrpkwyxd5m50b-python3.14-py-key-value-aio-0.4.5-dist \
  /nix/store/8w9aflnlfbrqxdfcsv7gsh15lkfrrcly-homeassistant-test-litterrobot-2026.10.2 \
  /nix/store/k1q2x78pf9wzalg4shc3pzlv6r1a219j-python3.13-caio-0.12.9 \
  /nix/store/wxsw2pjyvd9m6q2jiqz0fdx0x3jy8pzl-python3.13-aiothreads-1.1.4-dist \
  /nix/store/f2xssph8fams5blzqvldjfsrsrdbkxhf-python3.14-fastmcp-3.4.7-dist \
  /nix/store/8v5cm6dalwqd9j8f6ffr6avpbrgwllzf-python3.13-py-key-value-aio-0.4.5 \
  /nix/store/2259ydzdd0rfr7lfkp07v0z9iizxvrfl-python3.13-pydocket-0.25.2 \
  /nix/store/s39awpzq359izj7xqsnaj2asil9r9j33-python3.13-aiomisc-18.0.28 \
  /nix/store/6grhinkf1lml9xy1ybv7fg8r6nkk2ryg-python3.13-fastmcp-3.4.7-dist \
  /nix/store/ajmrs8a0a47n1jgyf0aiapmvlnsn68sg-pdf-mcp-1.21.0 \
  /nix/store/a9wssp8fh4a99lcabqdai5fg0ybp6k0s-python3.14-aiomisc-18.0.28 \
  /nix/store/1jnb1b08b3p2z3fnsczqv0nyp6kmq5vn-python3.14-aiofile-3.12.3-dist \
  /nix/store/qvi7klldsb5dk2dg103amqkdb6qzcm9s-python3.13-pydocket-0.25.2-dist \
  /nix/store/xmpsblb6wxsspqa7jj6xw6yn0iqx51xy-python3.14-velbus-aio-2026.9.0 \
  /nix/store/css2c3194whpv9832sq9pm57rc9dpb69-mcp-nixos-3.0.1 \
  /nix/store/jjkmbswswnpb3yn4v221w0zx2yipbx7r-music-assistant-2.10.6-dist \
  /nix/store/p5kqqj54vz5wpifjy9rq10bsh0hal1c8-python3.13-pylitterbot-2025.7.0-dist \
  /nix/store/s6mkgc78m96ymw05bi9zjkgcg6c2akdj-python3.13-velbus-aio-2026.9.0 \
  /nix/store/s04h8y3np4a15zrvdiz3alxqsp9chn18-python3.14-ha-mcp-8.6.0-dist \
  /nix/store/64z2b2dsynk3z4pfyfm6m6icqgi48bad-python3.13-aiomisc-pytest-2.0.0-dist \
  /nix/store/2f0022w284f7aq0l61lb5zxlkdsj4qq8-python3.14-homeassistant-ai-ha_mcp_tools-8.6.0 \
  /nix/store/hk2prlyw0z65c3v3yqgpwy183jzwkbvd-python3.14-aiothreads-1.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3g7ykw1h1sxl0szzr7qz441q6r36j763-python3.13-pylitterbot-2025.7.0-dist \
  /nix/store/dndcvp03pkwg9khbkpd2n2qm38jx15ny-python3.14-caio-0.12.9 \
  /nix/store/qjnmdsszbmg3hgcgrdkvb49j1p7h2na1-python3.13-aiomisc-18.0.28 \
  /nix/store/j2nacn68113mh01c6nfqic6fp527rrd6-oterm-0.14.7-dist \
  /nix/store/6r87mks8b6m4fapmw711013jbcc8gwal-python3.14-py-key-value-aio-0.4.5-dist \
  /nix/store/gl9fr1x4l742md9ll4cvhgi1yl83x5p0-python3.13-fastmcp-3.4.7 \
  /nix/store/yn1wdhfmylj7vmdcqf89dimf24p4w99y-python3.13-pydocket-0.25.2 \
  /nix/store/3nm9jjh47hzblwqib4hhcwqsd5bna1bc-mcp-nixos-3.0.1 \
  /nix/store/ydpfppqwvms53m59q6mqr9h27hmpf2qg-python3.14-pylitterbot-2025.7.0 \
  /nix/store/w6r81s7w5r3qxpmwmk9swry46jx69w1n-python3.13-velbus-aio-2026.9.0 \
  /nix/store/zqjnf7pi2finc0kig1dlz6raflzr7wm4-python3.14-pylitterbot-2025.7.0-dist \
  /nix/store/nz7nmfrfc4n5im6y170da7j0li530qaq-python3.13-py-key-value-aio-0.4.5-dist \
  /nix/store/450s086gyz5a82z6qdx557n72hgmpnqi-pdf-mcp-1.21.0 \
  /nix/store/hwjdraid3s9fa1f8273rjskgkpf3c85l-pdf-mcp-1.21.0-dist \
  /nix/store/71q0gcfgby27snc02nkgn08bshcifr3b-python3.14-ha-mcp-8.6.0 \
  /nix/store/kqxns6a0ab72g8p4h5s71mg3xag9jn99-python3.13-py-key-value-aio-0.4.5 \
  /nix/store/widkfy570qrv0r5dfss7vz31h80qdpwc-python3.13-aiomisc-pytest-2.0.0-dist \
  /nix/store/79f243ir7y9qd8vdrp21frncrkv2zmsg-python3.14-aiofile-3.12.3 \
  /nix/store/1gy34sks1ybqlv780436ny70siy3dv18-python3.14-aiothreads-1.1.4-dist \
  /nix/store/3i4c33byw1xvg5ws3kqz0zsbfs26nn34-python3.14-aiothreads-1.1.4 \
  /nix/store/g10fqjvhqsl3l0ks2fqxa9a12j3af56y-python3.13-ha-mcp-8.6.0 \
  /nix/store/mbbd1dcm8sf8sp1b9y0smx9g26zlqqsv-python3.13-pylitterbot-2025.7.0 \
  /nix/store/ki49hz0dagz7ldj81pq5h4jprdblpxqd-python3.14-ha-mcp-8.6.0-dist \
  /nix/store/47n5jxrxy3bljgdxrplsb43rv0l83m0s-python3.14-aiomisc-18.0.28 \
  /nix/store/mwlvnnsr55rb3waf2is67dspa0891jrd-python3.14-aiofile-3.12.3-dist \
  /nix/store/ygr14xybhna7w269nk5gvkx16h5jzgv6-python3.13-aiofile-3.12.3-dist \
  /nix/store/y5zwncjlcp5p1jpldydvqfclijmm3rjb-python3.14-aiomisc-pytest-2.0.0-dist \
  /nix/store/z7j182zl71z1g7m4r8my3zbimwc41kyr-python3.14-py-key-value-aio-0.4.5 \
  /nix/store/1aqg7ifdq9x1x5msnwix94lbgnasnxmi-python3.14-ha-mcp-8.6.0-dist \
  /nix/store/8h8ipa9j11rvlrkhbg9axfj3cjri327h-mcp-nixos-3.0.1-dist \
  /nix/store/afhp99x98fnjp7bjqxhgyjjalr82xz80-python3.14-fastmcp-3.4.7-dist \
  /nix/store/shvyq3lcwhbp5p9ni9bsqq6zpx22qx4d-music-assistant-2.10.6 \
  /nix/store/x7ysn0c3xlnkjrlxh2pvb96bbghl7ny3-python3.14-aiomisc-18.0.28-dist \
  /nix/store/x3v5icgpkvvziwsw61fc7ajl3gilrp2x-python3.13-ha-mcp-8.6.0-dist \
  /nix/store/hayhn72283yjsxnfx4kn0x2dsb9hbza1-python3.13-aiomisc-pytest-2.0.0 \
  /nix/store/jji9h8jfr1v95l6d8rmgck8zip9bxznw-python3.13-caio-0.12.9-dist \
  /nix/store/g95b96np5jcsjadh49w46mha8i4pm1df-python3.13-velbus-aio-2026.9.0-dist \
  /nix/store/n16ah90rksjqpxsibgi8ld659kqqpg3y-oterm-0.14.7 \
  /nix/store/wxibmqim3lh5i654l3pkbq8kjnymcpks-python3.13-aiomisc-18.0.28-dist \
  /nix/store/25nfpyylk62x5bxm7zhj6cv84flrckcz-python3.14-fastmcp-3.4.7 \
  /nix/store/27mwdpd41yq3rbhga2jz9a1y06xxff8b-python3.14-pydocket-0.25.2 \
  /nix/store/vd37xh2zv5lbqdfwdxar3zjv35sd0ryy-python3.14-homeassistant-ai-ha_mcp_tools-8.6.0 \
  /nix/store/5rw7mdg85fkpvvalb26vgs7rhx4yvnh4-python3.13-caio-0.12.9 \
  /nix/store/zhkgx8zsppnpbj1qybwpi06bc6hdpjrl-python3.13-aiothreads-1.1.4-dist \
  /nix/store/3xsmlcr6chys3qr385n8q1zq8a1626ks-python3.14-aiomisc-pytest-2.0.0 \
  /nix/store/xpnq9sq8bmj9624hsr1xwcl2m4kyy6yf-python3.14-caio-0.12.9-dist \
  /nix/store/iy3im1vc391y28qasjzq33rcmwc5s9bq-python3.14-velbus-aio-2026.9.0-dist \
  /nix/store/6w1iy1zhf6xdqcpw41qgy34pynvi6yfj-python3.13-aiothreads-1.1.4 \
  /nix/store/xnd7mwa9mgrcwkfgj5gcvw6i1agmkqri-python3.13-pydocket-0.25.2-dist \
  /nix/store/07rjj81c6y40k1vsv39m1vl8pay90fpb-homeassistant-test-litterrobot-2026.10.2 \
  /nix/store/xsg6h81mikqsb2jbycjgq20hjakyrsdx-python3.14-velbus-aio-2026.9.0 \
  /nix/store/x55cqwi0adw1qriicji575hdjpddck20-python3.14-pydocket-0.25.2-dist \
  /nix/store/zksmvip9ycwrx018ysxyymfvqkhnbpmj-music-assistant-2.10.6-dist \
  /nix/store/v99cfps6nxjvqgwh4xgnkk4j9h1d80ni-python3.14-ha-mcp-8.6.0 \
  /nix/store/b4hqyd17n32g9dwd1dhc80cfnwasxsvv-python3.13-fastmcp-3.4.7-dist \
  /nix/store/ibj8z7x0crl8m6isgpr074axvxfyhacr-python3.13-aiofile-3.12.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rfbrk6ac1ghdnhk1hx9y38hfkmqcqlhz-python3.14-ha-mcp-8.6.0-dist \
  /nix/store/zfpynakjsklacpf8ndkarsvqrpp5awhl-python3.14-pylitterbot-2025.7.0-dist \
  /nix/store/l4f8f2f7qh6qg1b3b1cdd2g3zy0f7hxf-python3.13-fastmcp-3.4.7-dist \
  /nix/store/g8g837f3hlip727r086y7kczg17ck12p-python3.13-aiomisc-18.0.28 \
  /nix/store/rh0z5lb9izwi1qwy9qmricfa9ba09971-python3.14-ha-mcp-8.6.0 \
  /nix/store/qf7wziw76xas7x152jxfxlad1lddwz8r-python3.14-aiomisc-pytest-2.0.0-dist \
  /nix/store/wf83lwlyh5r5smi13k1r8w3nvgjvbr52-python3.14-py-key-value-aio-0.4.5-dist \
  /nix/store/nfx3ii2amnjacani32lvan77ksps2all-python3.13-pydocket-0.25.2 \
  /nix/store/1jv682msbfax2vbc0z92y7i16ihs5mrn-python3.14-aiofile-3.12.3 \
  /nix/store/gaswg91r7krhsvcgvly79iz889wgmxmq-oterm-0.14.7-dist \
  /nix/store/09x2kmzkpi8c1s7v00hl7ggbbj0wxfin-python3.13-caio-0.12.9-dist \
  /nix/store/nm5vp5j6g53jasjvlv1hyy6hmnjxrfyi-oterm-0.14.7 \
  /nix/store/vpzs8196nx5x9vnnh68amybncibbd39n-python3.14-pylitterbot-2025.7.0 \
  /nix/store/qmgzjcsc02mhnwaia9w346c3szrv13kb-python3.13-pylitterbot-2025.7.0 \
  /nix/store/c3jjn36zb4qjl8x0lsyh2hzx9n4dcfk1-python3.13-aiofile-3.12.3-dist \
  /nix/store/wg31jd54ii43023aqzddrvpipnx7fb6w-python3.13-aiothreads-1.1.4 \
  /nix/store/hg6f5wj17y6ki1xh7789xq8gqpiy9vxx-python3.14-ha-mcp-8.6.0-dist \
  /nix/store/b4vdan7vifrm2argcwxmcx81sf7bd0yl-python3.14-ha-mcp-8.6.0 \
  /nix/store/zxrls3gz4rg5r8vblg0581j1idb935w7-python3.14-caio-0.12.9-dist \
  /nix/store/xlc4gi9xj54qb41q3widq86abgp4fd31-python3.14-aiomisc-18.0.28 \
  /nix/store/8d7qgl9ymz6hpn9fbf3m8bsx6l06dzgb-mcp-nixos-3.0.1-dist \
  /nix/store/0jnv7ac4slch3lhkwdgq5ix7j7pwiqcc-python3.13-pylitterbot-2025.7.0-dist \
  /nix/store/pb44bf41094a2fjxlqj573861w9bs5pm-python3.13-aiothreads-1.1.4-dist \
  /nix/store/j2jqsifygghzziwmfyjfdsqc13prasmf-pdf-mcp-1.21.0-dist \
  /nix/store/3w2q7vb41q7bv798nq5j9pr8bx5xk8zr-python3.13-aiomisc-18.0.28-dist \
  /nix/store/ggl6xd53caxh5anh0rjjl71igds7b9sh-python3.13-py-key-value-aio-0.4.5-dist \
  /nix/store/bjkcsrdcfkm9gh264fnfw6lx10nlkcp0-python3.13-aiofile-3.12.3 \
  /nix/store/wvq53q4q8378xn36ljjycsgfmsif71b0-python3.13-ha-mcp-8.6.0 \
  /nix/store/l8kzmfvbh2zz50sabw3k728fazcn84n5-python3.13-caio-0.12.9 \
  /nix/store/xg6k088igcbwglbzpcx2pg7vgz2bw8c5-python3.13-ha-mcp-8.6.0-dist \
  /nix/store/h52n58q7x1s8fi98cbpjikx9c207236q-python3.14-aiofile-3.12.3-dist \
  /nix/store/d8kqv81lg66qqpv4yva2y396d46zr5vm-python3.14-pydocket-0.25.2 \
  /nix/store/4fpns82vhm7k74091vwvf4hiwj2avk65-python3.14-aiomisc-pytest-2.0.0 \
  /nix/store/qiv73w36m6wqn61f8yh4a4qa4l2yln6k-python3.13-aiomisc-pytest-2.0.0 \
  /nix/store/r1vhi5m8xqjj3lwnsww68hrz2ka50sij-python3.14-aiothreads-1.1.4-dist \
  /nix/store/cqllm9gcawqxw20yzph7dnz5kdhh8qcd-python3.14-py-key-value-aio-0.4.5 \
  /nix/store/gsl01ll7k8wv87pjkwbj599r9aripp4p-mcp-nixos-3.0.1 \
  /nix/store/vcxjz57dj191nfa25rhrms5zlbkayxi8-python3.14-fastmcp-3.4.7 \
  /nix/store/b0sgsr2v0f155yhdd475hrbb4xwnig98-python3.14-aiomisc-18.0.28-dist \
  /nix/store/xj17sj9sm3pgi737xk8l2vqkmb75f3p9-python3.13-aiomisc-pytest-2.0.0-dist \
  /nix/store/yxk31wvhpifwg6w1bacy2fxaffpgr8y4-python3.13-velbus-aio-2026.9.0-dist \
  /nix/store/xl2b477zqkr4nqi2d3qg2wyl6rc2gvkl-python3.14-fastmcp-3.4.7-dist \
  /nix/store/d3yrvyyhfz8v4r8216gbb6b1hjacr7yb-python3.13-py-key-value-aio-0.4.5 \
  /nix/store/wq2gigr0fh7wprmlwz44acpr63l1zh65-python3.14-caio-0.12.9 \
  /nix/store/mh3n6il3a8kpw0jkj48injmbq96gzzgj-python3.13-fastmcp-3.4.7 \
  /nix/store/fjhx11vzcbmnay06fxdrnvg68aqv8v6q-python3.14-pydocket-0.25.2-dist \
  /nix/store/96qymkpf8fkgaqi7x02imjh3b6rq8xya-pdf-mcp-1.21.0 \
  /nix/store/8rqc11s0362b9hf90gqp9977d97pqs00-python3.13-pydocket-0.25.2-dist \
  /nix/store/vzjkd9x7k0nymrc12k9bqjqqly3bwiwb-python3.14-aiothreads-1.1.4 \
  /nix/store/r6idxkx4j2xr5farncgf458zd5mxhjrq-python3.13-velbus-aio-2026.9.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- python313Packages.caldav_2
- python314Packages.caldav_2

  :x: 15 packages failed to build:

- calendar-cli
- gtg
- errands
- open-web-calendar
- prefect
- python313Packages.caldav
- python313Packages.niquests
- python313Packages.urllib3-future
- python314Packages.caldav
- python314Packages.niquests
- python314Packages.prefect
- python314Packages.urllib3-future
- python313Packages.prefect
- tests.home-assistant-components.caldav
- tests.home-assistant-components.velbus

  :white_check_mark: 29 packages built:

- mcp-nixos
- ha-mcp
- home-assistant-custom-components.ha_mcp_tools
- pdf-mcp
- oterm
- python313Packages.aiofile
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.aiothreads
- python313Packages.caio
- music-assistant
- python313Packages.fastmcp
- python313Packages.py-key-value-aio
- python313Packages.pydocket
- python313Packages.ha-mcp
- python313Packages.velbus-aio
- python314Packages.aiofile
- python314Packages.aiomisc
- python314Packages.aiomisc-pytest
- python314Packages.aiothreads
- python314Packages.caio
- python314Packages.fastmcp
- python314Packages.ha-mcp
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- python313Packages.pylitterbot
- python314Packages.velbus-aio
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

---
### `aarch64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- python313Packages.caldav_2
- python314Packages.caldav_2

  :x: 15 packages failed to build:

- calendar-cli
- gtg
- errands
- open-web-calendar
- prefect
- python313Packages.caldav
- python313Packages.niquests
- python313Packages.urllib3-future
- python314Packages.caldav
- python314Packages.niquests
- python314Packages.prefect
- python314Packages.urllib3-future
- python313Packages.prefect
- tests.home-assistant-components.velbus
- tests.home-assistant-components.caldav

  :white_check_mark: 29 packages built:

- ha-mcp
- mcp-nixos
- home-assistant-custom-components.ha_mcp_tools
- pdf-mcp
- oterm
- python313Packages.aiofile
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.aiothreads
- python313Packages.caio
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python313Packages.py-key-value-aio
- python313Packages.pydocket
- python313Packages.pylitterbot
- python313Packages.velbus-aio
- python314Packages.aiofile
- python314Packages.aiomisc
- python314Packages.aiomisc-pytest
- python314Packages.aiothreads
- python314Packages.caio
- python314Packages.fastmcp
- python314Packages.ha-mcp
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- python314Packages.pylitterbot
- python314Packages.velbus-aio
- tests.home-assistant-components.litterrobot
- music-assistant

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- prefect
- python313Packages.prefect
- python314Packages.prefect
- python314Packages.velbus-aio

  :white_check_mark: 25 packages built:

- ha-mcp
- mcp-nixos
- oterm
- pdf-mcp
- python313Packages.aiofile
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.aiothreads
- python313Packages.caio
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python313Packages.py-key-value-aio
- python313Packages.pydocket
- python313Packages.pylitterbot
- python313Packages.velbus-aio
- python314Packages.aiofile
- python314Packages.aiomisc
- python314Packages.aiomisc-pytest
- python314Packages.aiothreads
- python314Packages.caio
- python314Packages.fastmcp
- python314Packages.ha-mcp
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- python314Packages.pylitterbot
