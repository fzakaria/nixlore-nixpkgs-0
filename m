From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ndindex: 1.10.0 -> 1.10.1
Date: Sun, 23 Nov 2025 06:40:28 +0000
Message-ID: <464047.c3567551520@nixpkgs.nixlore.dev>
In-Reply-To: <464047@nixpkgs.nixlore.dev>
References: <464047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464047#issuecomment-3567551520
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464047`
Commit: [`f640b538ffa4c62d63ab5e2a2bb0f9be05ce7c7a`](https://github.com/NixOS/nixpkgs/commit/f640b538ffa4c62d63ab5e2a2bb0f9be05ce7c7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f640b538ffa4c62d63ab5e2a2bb0f9be05ce7c7a..pull/464047/head))
Merge: [`49aafed9c9fb939ef2fbc19c871ab094d68c9101`](https://github.com/NixOS/nixpkgs/commit/49aafed9c9fb939ef2fbc19c871ab094d68c9101)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19606057925

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464047-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/glx70nc1a795k6a0ra1m49xfw5kbdwpk-contact-1.4.3 \
  /nix/store/mzl3k79zpv5m0ahp17fmvls2zhzcd7gg-contact-1.4.3-dist \
  /nix/store/2hkwxwjnbm91vbmpnkzr9s82b3y1wrsc-python3.13-crewai-0.203.1 \
  /nix/store/3r9166lfw3krfc40lbxfd251gnmpanb8-python3.13-crewai-0.203.1-dist \
  /nix/store/dqyilkvmqid7synsvf0nd2a1c283ha6f-python3.12-apptools-5.3.1 \
  /nix/store/2vxrz138yi72sn5zgz9098kqbs9nv86m-python3.12-apptools-5.3.1-dist \
  /nix/store/zdq0dzs17gydxxwldkfdr8g8yzgv6r8p-python3.12-blosc2-3.11.1 \
  /nix/store/pf4266wp6yfmfazvpciw1khyny3g38gq-python3.12-blosc2-3.11.1-dist \
  /nix/store/6mv8v3id2pnr85ck3lwgf6bkgvc335dg-python3.12-crewai-0.203.1 \
  /nix/store/b88plwjdzg0j9cvazbxg2jzyynx66cdd-python3.12-crewai-0.203.1-dist \
  /nix/store/xalap91h6dfclxhl5zkm4gzcn5hnhhl8-python3.12-deepdish-0.3.7 \
  /nix/store/gz1rkphraaljy0zp137yqcxbbd27bsck-python3.12-deepdish-0.3.7-dist \
  /nix/store/ih3blig2c01rng5kzaj0yxnfjzypfk4a-python3.12-dm-sonnet-2.0.2 \
  /nix/store/1qf5hx32ywr12simnw5pmvm1pi2rfjp6-python3.12-dm-sonnet-2.0.2-dist \
  /nix/store/x6q0rydypnc6a74k92x83kxsaw5g7nh0-python3.12-envisage-7.0.4 \
  /nix/store/vp1zvrw23wymsgznalr7m1f635wbi4ly-python3.12-envisage-7.0.4-dist \
  /nix/store/1js5ymz9dbz9gv8yi99s5g8f78cpbk6b-python3.12-flammkuchen-1.0.3 \
  /nix/store/wfs3bich5z8913187p9csl7abg1h5cxi-python3.12-flammkuchen-1.0.3-dist \
  /nix/store/md61yzfxn9h0w64w6jxc4wwfd9m51smv-python3.12-h5io-0.2.5 \
  /nix/store/2rha94jga5k8gxz8b4mppyk3g5px79j4-python3.12-h5io-0.2.5-dist \
  /nix/store/3cs98c9q93j1xjbymd6nl91kghsvx1x4-python3.12-layoutparser-0.3.4 \
  /nix/store/52gj0kk6c9fx33pmjxj68llhndmm0b8n-python3.12-layoutparser-0.3.4-dist \
  /nix/store/51b0l8gx8ddqp66r05x1m9gqcwkpyb27-python3.12-mayavi-4.8.3 \
  /nix/store/hg4gwqk0k3ghm1wpsnyfr4ml5yhhaydf-python3.12-mayavi-4.8.3-dist \
  /nix/store/6xcsfxh598x2sacdff04945h01ygdcyv-python3.12-mdtraj-1.11.0 \
  /nix/store/7apvjrz0d1hvb5iqvfgwz5vxk02qp7c4-python3.12-mdtraj-1.11.0-dist \
  /nix/store/s0h9ajnlfwdxh8llp5ngrqsr1sbkz526-python3.12-meshtastic-2.7.4 \
  /nix/store/jk4g3xl508w59bqxbrj419kxqakv8jq9-python3.12-meshtastic-2.7.4-dist \
  /nix/store/aj4r453l25w42a9r5bjb8z0kinknkkvy-python3.12-mlcroissant-1.0.22 \
  /nix/store/6lkv1iahpzjvigg8pxy272azwkifqyam-python3.12-mlcroissant-1.0.22-dist \
  /nix/store/l0jjikqpgx5ayb2cq7bx5ihslmfr55j3-python3.12-mne-1.10.2 \
  /nix/store/127yw40a63f5l3f7mrcgbns4qxq7x5yw-python3.12-mne-1.10.2-dist \
  /nix/store/53swdxb4f5fqvbdjzf6cj4s5w39fggk0-python3.12-ndindex-1.10.1 \
  /nix/store/q3r701lwwc61wglgl09r154paji57wh0-python3.12-ndindex-1.10.1-dist \
  /nix/store/xpv9sp9hprrk20i0hd32173zrprjkyg3-python3.12-pandantic-1.0.1 \
  /nix/store/8n7jvffsyh1yq6ffy9yfsbbsdgl0kz19-python3.12-pandantic-1.0.1-dist \
  /nix/store/mnrjpayw1bn25vrxaac4q29q7ipnyqcw-python3.12-pandas-stubs-2.3.2.250926 \
  /nix/store/3kdda8pzgas29jqhmhminxrndgbslk8p-python3.12-pandas-stubs-2.3.2.250926-dist \
  /nix/store/4dy57mfz1cxk6clsfs7i36g8i45z232w-python3.12-pandera-0.26.1 \
  /nix/store/cj2x34mzmrf0y0hag5xdak644qy8nml3-python3.12-pandera-0.26.1-dist \
  /nix/store/234x0naz18v4m6kx2n3yx4s9lv8qwmf2-python3.12-pdfplumber-0.11.8 \
  /nix/store/vb54g7bi3h93am96wzm0kip32i7zs24i-python3.12-pdfplumber-0.11.8-dist \
  /nix/store/8d9m13ka7xvfpd2q8zw8vav5i0ml46f8-python3.12-pyseries-1.0.26 \
  /nix/store/73w5b6hg6hkkjsq0r2jkxghx7l47l80b-python3.12-pyseries-1.0.26-dist \
  /nix/store/axgc3id00nvhd66f2dlpmjhmh9qydpvk-python3.12-sfepy-2024.4 \
  /nix/store/9il9lg0k1704sj2xcdmxwi076n22v21w-python3.12-sfepy-2024.4-dist \
  /nix/store/rcqknw89rixyrgsvwavypvy2yvc7ijhf-python3.12-stytra-0.8.34 \
  /nix/store/kmf4vf32hdvcfsxm63qgy7cfmnfyjwip-python3.12-stytra-0.8.34-dist \
  /nix/store/7i2ccggwmzx5wk0c97yk1zyvz7pwnwqn-python3.12-tables-3.10.2 \
  /nix/store/9dqkm0pssljzbriy7ix66d9aj7pcncc4-python3.12-tables-3.10.2-dist \
  /nix/store/59s1w5iwq8q4dyf5m1j3q8sb4aijsgxv-python3.12-tensorflow-datasets-4.9.9 \
  /nix/store/cakiis8zpqrl6s8ajbf33igq61ky3qrd-python3.12-tensorflow-datasets-4.9.9-dist \
  /nix/store/b0vr3jayvbmqf1lvymwlka4r02drcqc8-python3.12-unstructured-inference-1.1.1 \
  /nix/store/yqpiaq3sr3li2z97s99b8jzp5nnq2jyv-python3.12-unstructured-inference-1.1.1-dist \
  /nix/store/jxyqadzrj0v4a13ayasgrdfcbvi9r4ji-python3.13-apptools-5.3.1 \
  /nix/store/0lj07mhwk9wh7cyq58anva1bn84plzy4-python3.13-apptools-5.3.1-dist \
  /nix/store/s5d5avdv7kr41mkb42ky01xg9sadjfwj-python3.13-blosc2-3.11.1 \
  /nix/store/hnpgc1p9a1qcx5mad1h1yfhxiawp73ss-python3.13-blosc2-3.11.1-dist \
  /nix/store/8fly51d80b99rpz6bpkn3lsklc7jdnvk-python3.13-deepdish-0.3.7 \
  /nix/store/s82zlh5zlcfvyyxwzs75kqvc0nb8jv8x-python3.13-deepdish-0.3.7-dist \
  /nix/store/pjqg7rn3lbhd2bggp1gssqh5hrapnakf-python3.13-dm-sonnet-2.0.2 \
  /nix/store/zxj1y99yj3fph0g57xkn1q3rdgl4dks0-python3.13-dm-sonnet-2.0.2-dist \
  /nix/store/6hqp87853pa2lpirmxk13bcih4qcksmz-python3.13-envisage-7.0.4 \
  /nix/store/a9jxmpvzzzcb925j79xv8mrgw7rv566w-python3.13-envisage-7.0.4-dist \
  /nix/store/0iwmqk292n96mnbvrrgsdp0hk8g41f9r-python3.13-flammkuchen-1.0.3 \
  /nix/store/qmgvn0xnn0wgrpmamw61a4f0fsqvmsqx-python3.13-flammkuchen-1.0.3-dist \
  /nix/store/w7vmj11qc36nnarsbl2bs2js3d74cwyz-python3.13-h5io-0.2.5 \
  /nix/store/nypl4hccsfggv5dvmbgifz5v5ycp87m0-python3.13-h5io-0.2.5-dist \
  /nix/store/jpdyx99q7rjqws9rm82d3d6s8kvw4v3c-python3.13-layoutparser-0.3.4 \
  /nix/store/ssb7h7x30c0vqm1ijxgzkv31g3kz251x-python3.13-layoutparser-0.3.4-dist \
  /nix/store/rfhx8f98lwjkqzghxz0pg4sz1vgglb34-python3.13-mayavi-4.8.3 \
  /nix/store/cglz4dghw6dwc5y3xv4993yg0iyx1hw3-python3.13-mayavi-4.8.3-dist \
  /nix/store/zwrlsllmn7ymlj8p4q4ik9kv2shg19jq-python3.13-mdtraj-1.11.0 \
  /nix/store/2c22rpbbva8nnf59hm5zx7srdcgy1gw8-python3.13-mdtraj-1.11.0-dist \
  /nix/store/h7v9q6x3qh3s0964jbir5wfxf4hjain5-python3.13-meshtastic-2.7.4 \
  /nix/store/yq938b464jzfhx7sbjfrylgzi9aaa76p-python3.13-meshtastic-2.7.4-dist \
  /nix/store/qzanin7fd1sgqs1wb4azpbqppr8nf3l2-python3.13-mlcroissant-1.0.22 \
  /nix/store/pz89jbxz3m3qic1xg8ch3n8r6lwiyim2-python3.13-mlcroissant-1.0.22-dist \
  /nix/store/px2ln4jyfjg288c9j0aqknfw3dhi32j0-python3.13-mne-1.10.2 \
  /nix/store/sx30h4yzcj7k2sxbz0g8hmk91s3785ds-python3.13-mne-1.10.2-dist \
  /nix/store/383nap0kwjvgz6sr6w0l2j8sd34cmqhh-python3.13-ndindex-1.10.1 \
  /nix/store/pv3rymr180sfxwxn91i10r24n00pd7hm-python3.13-ndindex-1.10.1-dist \
  /nix/store/f6g10zrp8p6y511x556i1ppvf3gzabmn-python3.13-pandantic-1.0.1 \
  /nix/store/4dbzpqvjkb29758apz7qwhhfdscjb000-python3.13-pandantic-1.0.1-dist \
  /nix/store/bfjwisx92i262k4ill9dw9vfi9q7vm7b-python3.13-pandas-stubs-2.3.2.250926 \
  /nix/store/8lmxx3q5i09v0zc8adcbvyaz28hk36gr-python3.13-pandas-stubs-2.3.2.250926-dist \
  /nix/store/xwsv28nw08psladmx9pgn25ilylmfpkb-python3.13-pandera-0.26.1 \
  /nix/store/12145d8744spn97jr3si2j36aj06vxzc-python3.13-pandera-0.26.1-dist \
  /nix/store/a1m8kb5rp5ppmicfydr7bc4r1w4ixqjx-python3.13-pdfplumber-0.11.8 \
  /nix/store/mpqy44dhr29lifds4bpsiw3jhbld7idy-python3.13-pdfplumber-0.11.8-dist \
  /nix/store/m9pvjs3xkhr71j738k32v1p0jlqhljza-python3.13-pyseries-1.0.26 \
  /nix/store/qj9v84wb3hmdcps4gpn0w6g0752mm5yw-python3.13-pyseries-1.0.26-dist \
  /nix/store/5sm14fvvfc3yz1cyj6ds81znlmg0z4mv-python3.13-stytra-0.8.34 \
  /nix/store/894af1d19hnvi5wwy7qrvrmh349mlmxz-python3.13-stytra-0.8.34-dist \
  /nix/store/bc75v37bjz0i3jhk7srrlmzicq12yd9f-python3.13-tables-3.10.2 \
  /nix/store/hkc7fz0cwlkcgsikh9gxqxnqfaspwwbi-python3.13-tables-3.10.2-dist \
  /nix/store/ar84kjjlfpxdwsrbvbn7763r8qmwanh5-python3.13-tensorflow-datasets-4.9.9 \
  /nix/store/y9zy50zl8gx2avgh29s06s0zk777nphl-python3.13-tensorflow-datasets-4.9.9-dist \
  /nix/store/wfgdh4phv9j7sl429svbmh86aqm8g7g2-python3.13-unstructured-inference-1.1.1 \
  /nix/store/gblasr0kjibxi72mm027v460xavag2iy-python3.13-unstructured-inference-1.1.1-dist \
  /nix/store/aplg2w0786z78m3rz77hpmwa23lmj09s-tocpdf-0.3.9 \
  /nix/store/z53134cy45xwmfhqc16vnhhv6yhaxlkw-tocpdf-0.3.9-dist \
  /nix/store/7fszzmh77n1czkwwm1vqrgard0spcgy5-unstructured-api-0.0.89
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464047-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/94z9pglhmvyjrw8sj0fjfnrpzmxxkyc1-contact-1.4.3 \
  /nix/store/30j4jh7hfbrsj0appv7kcsar8kq3557i-contact-1.4.3-dist \
  /nix/store/zq9jyik5nli2j12ghr7968jmbpnwz3az-python3.13-crewai-0.203.1 \
  /nix/store/6vp3r16l5r1c23s6rwa03rq3cnabc9c9-python3.13-crewai-0.203.1-dist \
  /nix/store/0gbzgdbjfn36mrb1icsj24lgxvswry94-python3.12-apptools-5.3.1 \
  /nix/store/s8m8yag7qx95jgzry1754i5xvkfgrcvq-python3.12-apptools-5.3.1-dist \
  /nix/store/4jjq9jadcqicd6d7wbmjnc880y6m1z11-python3.12-blosc2-3.11.1 \
  /nix/store/z87kpzy8x1dmsd828j6bc9y9ay1jwglv-python3.12-blosc2-3.11.1-dist \
  /nix/store/2wlbcdc2b4ph54cv6fy04vvalw8ghk73-python3.12-crewai-0.203.1 \
  /nix/store/ya9maxy4h27ya22b5mjk7gl4ywq82asg-python3.12-crewai-0.203.1-dist \
  /nix/store/3as4ahmg2xq3g0rr5b56zl7ijxxgi815-python3.12-deepdish-0.3.7 \
  /nix/store/46xbimzb5yr9qz7z407hd4z8bgppq98h-python3.12-deepdish-0.3.7-dist \
  /nix/store/hshb4ijivggcm99sjfv5rsal0cb6vh59-python3.12-envisage-7.0.4 \
  /nix/store/h9b7jkz33z9jdjr4yh2qd4f1n5ycsyim-python3.12-envisage-7.0.4-dist \
  /nix/store/1ck4cvaq0zrj9mkxxja8nvqiv09k4dda-python3.12-flammkuchen-1.0.3 \
  /nix/store/qn6q7j2gnpa17a9kr4bizyshssigjrwx-python3.12-flammkuchen-1.0.3-dist \
  /nix/store/9v0r1fbghshlgl3r57632d12bkkvm0gs-python3.12-h5io-0.2.5 \
  /nix/store/hrl00p19cmkh66w6yxwq08l6j5p5a8wn-python3.12-h5io-0.2.5-dist \
  /nix/store/8frf4nkq0kjqjgci8rwpafkn4fq86d5h-python3.12-layoutparser-0.3.4 \
  /nix/store/92s1q5zq9cx6x8icy8dkfbac8bwrgg7w-python3.12-layoutparser-0.3.4-dist \
  /nix/store/x0lwjhgnk85slfjxhk7pp8vm54qzh0j3-python3.12-mayavi-4.8.3 \
  /nix/store/y41wnzmnjl77crhr56430fsm4wnr5ggq-python3.12-mayavi-4.8.3-dist \
  /nix/store/gycf8wq494h4ay60sn56yjh7b7ksrqav-python3.12-mdtraj-1.11.0 \
  /nix/store/zr0wgbj847bnwbnvi9dj7cdy2f79aiai-python3.12-mdtraj-1.11.0-dist \
  /nix/store/7c35qwvg9xn7xgn18srw6fd5hwm1a2wv-python3.12-meshtastic-2.7.4 \
  /nix/store/ffwmb17d1vl7g1449dr6vxfsrdxjv767-python3.12-meshtastic-2.7.4-dist \
  /nix/store/iddj60m7s5mv2xcriwappamch2hpj6mx-python3.12-mlcroissant-1.0.22 \
  /nix/store/0l5n5bqqsvyzv19n178gqcs8cadsz1lv-python3.12-mlcroissant-1.0.22-dist \
  /nix/store/av6i80lbyig4rjmn3qahf442r9bqbb6w-python3.12-mne-1.10.2 \
  /nix/store/k3dvvvyh26vg7n5baqdk1zcz14q6ml7m-python3.12-mne-1.10.2-dist \
  /nix/store/6zy9j2k7vb8js94h7395prk1b8vww31a-python3.12-ndindex-1.10.1 \
  /nix/store/f1shn6vmn88dvi3w95kgd9m503y31lhi-python3.12-ndindex-1.10.1-dist \
  /nix/store/pdb2c3lham69r5j7wmrr70g4j20ry5im-python3.12-pandantic-1.0.1 \
  /nix/store/ridzbbnbhdl896b1cf1wcn311adsxhvm-python3.12-pandantic-1.0.1-dist \
  /nix/store/fvkwyv8xsimwy167326whq1imkd05bly-python3.12-pandas-stubs-2.3.2.250926 \
  /nix/store/fayf9y5w11r8hs46av2kl5px5qr0ak60-python3.12-pandas-stubs-2.3.2.250926-dist \
  /nix/store/hbn3zs360alpc0l73y4x4hssrnf712hn-python3.12-pandera-0.26.1 \
  /nix/store/bs4mm8zdal7v599d76piv3svl31p9vz5-python3.12-pandera-0.26.1-dist \
  /nix/store/ccx502i51ddg7wq7c2lf949wr56q6h29-python3.12-pdfplumber-0.11.8 \
  /nix/store/m65mi48f8pncymvfjnqsg5r9ppr48sxq-python3.12-pdfplumber-0.11.8-dist \
  /nix/store/jycngpxyxbdgqnpy18p78pk00zkx3g36-python3.12-pyseries-1.0.26 \
  /nix/store/9r9pldg9m6gf0z2f79m0xidpkpihyhl4-python3.12-pyseries-1.0.26-dist \
  /nix/store/5kvan90zswwbz0rcrbl8sabndbgzhgbh-python3.12-sfepy-2024.4 \
  /nix/store/x76fz9h5h0n384iqly18r7xc4rq6hmk3-python3.12-sfepy-2024.4-dist \
  /nix/store/40368zhrbhc47xlzm0q67srlydhf6x1p-python3.12-stytra-0.8.34 \
  /nix/store/bzl7wisff0kcjfws9ikfvwy67jzqp4mq-python3.12-stytra-0.8.34-dist \
  /nix/store/p8nxfwydgvmlmgw4vbcsrsg5p7xpjlyv-python3.12-tables-3.10.2 \
  /nix/store/nfizbskjc6cvz09v2y8b6vdk35lgzsxc-python3.12-tables-3.10.2-dist \
  /nix/store/345p1q07iqlb8jgiw9scg288n9kijq2y-python3.13-apptools-5.3.1 \
  /nix/store/7mib731igp73y53l9a1v5c9kzxbz61xj-python3.13-apptools-5.3.1-dist \
  /nix/store/3v6s2qzz8yzlg8vwwfadk7h0yfhrc5fc-python3.13-blosc2-3.11.1 \
  /nix/store/dwlh5b6p8n1mp8p1y99vgcm8xfy7ch14-python3.13-blosc2-3.11.1-dist \
  /nix/store/f93lq9fs5l70awfgswj8pzjy7fsca7rb-python3.13-deepdish-0.3.7 \
  /nix/store/gdc7yxy6s71w6g3gm0ysqjz6j64hkky7-python3.13-deepdish-0.3.7-dist \
  /nix/store/974i3x6wgqi4pnql346rsimd20bbc65h-python3.13-envisage-7.0.4 \
  /nix/store/szb38bg69644vq1qdhif3yqm0wl2iv2d-python3.13-envisage-7.0.4-dist \
  /nix/store/h4v459mblh5hiw3jx4wh6md180cwm8rd-python3.13-flammkuchen-1.0.3 \
  /nix/store/livsxv1y46csj0hcbhzx7fzkb4bdm2x1-python3.13-flammkuchen-1.0.3-dist \
  /nix/store/00cklkn7nkmmkpnzs73q7v9kkg222bw5-python3.13-h5io-0.2.5 \
  /nix/store/acw094nnma2hr8bbfkpjsgwchvnnrb4d-python3.13-h5io-0.2.5-dist \
  /nix/store/91qhw9m8iap4vqs9gl4yh65bw3bf5zis-python3.13-layoutparser-0.3.4 \
  /nix/store/9bw5ddpbv4486wqmsr9axifgii2778jn-python3.13-layoutparser-0.3.4-dist \
  /nix/store/md6drv0bnp6gg6p7vg8v8jx0aa2x2wzw-python3.13-mayavi-4.8.3 \
  /nix/store/ibmyphr80nafzygr7pxayqw40n7cx1pr-python3.13-mayavi-4.8.3-dist \
  /nix/store/dq0qxm247h2zzfjjgkg7zrl22d9f542p-python3.13-mdtraj-1.11.0 \
  /nix/store/252kpayhixpp9and8njhj287b3hj3472-python3.13-mdtraj-1.11.0-dist \
  /nix/store/fb8nyqi2f79ay77viglvl163ifi3l07x-python3.13-meshtastic-2.7.4 \
  /nix/store/kcxnbwly49ikafkm22clhsd9m60mh7h6-python3.13-meshtastic-2.7.4-dist \
  /nix/store/594fa9bff5v02mysqbv5b4fd9af4h7g4-python3.13-mlcroissant-1.0.22 \
  /nix/store/3lgarh5gyhypkbsfqawvvcckbhzhx3r3-python3.13-mlcroissant-1.0.22-dist \
  /nix/store/4i6gsahlc0i5zqh4mghh4mdg5qpwqfry-python3.13-mne-1.10.2 \
  /nix/store/f0m9mi7ks2msfapr76wsgh6alf59n9m8-python3.13-mne-1.10.2-dist \
  /nix/store/vf2vi0iywin78wpcr462m5g6xzbrq8v9-python3.13-ndindex-1.10.1 \
  /nix/store/zpi6a4wavp01gag8cq1w95mfzj5zyd4s-python3.13-ndindex-1.10.1-dist \
  /nix/store/ri1mlp2yf30qgrca6zdnd59c8qbwn051-python3.13-pandantic-1.0.1 \
  /nix/store/ablyj30vzfxiplylkbr9gk95jsiy5kd7-python3.13-pandantic-1.0.1-dist \
  /nix/store/hpwdh9fzrwvha46x419pdk367n6b7dz4-python3.13-pandas-stubs-2.3.2.250926 \
  /nix/store/rnfksspvrmy25299j86pn574cb6x2gys-python3.13-pandas-stubs-2.3.2.250926-dist \
  /nix/store/w51cmkbcr1m87s1gm1rk3k6nxfjldk5j-python3.13-pandera-0.26.1 \
  /nix/store/5wqagsnwb4869m2vjizqchkpn0a1ih8r-python3.13-pandera-0.26.1-dist \
  /nix/store/dnwss5gm9plnv7wbjbkqk4jlx7qk4fcn-python3.13-pdfplumber-0.11.8 \
  /nix/store/897ph1nx8nlqfh0zl2rhchxaia84fsdj-python3.13-pdfplumber-0.11.8-dist \
  /nix/store/x4kim9xwdmp8y1rsa5qlf2p68xh0108y-python3.13-pyseries-1.0.26 \
  /nix/store/0ldibia29fh6l69gd5c7446fl3j9hv38-python3.13-pyseries-1.0.26-dist \
  /nix/store/002r0vxg66nig2glpry65qj0yiz648fa-python3.13-stytra-0.8.34 \
  /nix/store/xyiiwdk41qcs25wlxfmpafbllrsjnd2b-python3.13-stytra-0.8.34-dist \
  /nix/store/8n03q4xv99l04sg6ga6yghp9pj8qd4rd-python3.13-tables-3.10.2 \
  /nix/store/f4pvbn6wzbgqjk7ys10da0niny69wmry-python3.13-tables-3.10.2-dist \
  /nix/store/2z2jb999hrk78ww8f0yylszqlxk91477-tocpdf-0.3.9 \
  /nix/store/wzv4zf1dyp3g2r7qiwf6bblwv5qf9k9w-tocpdf-0.3.9-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464047-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yc946dac0rsnl9ddahda3zz7wb4zizb9-python3.12-apptools-5.3.1 \
  /nix/store/gaggqih4blbia3s99xvsplqj5rzx2i4b-python3.12-apptools-5.3.1-dist \
  /nix/store/mpy6alcs2fwm8pbw3rrlfrihv4w8f9bv-python3.12-blosc2-3.11.1 \
  /nix/store/hkqz0jdba65108aq0i844fadywrjhbvc-python3.12-blosc2-3.11.1-dist \
  /nix/store/h953wdqfgy4qsbry5f6wx9kd3d1zdwmd-python3.12-deepdish-0.3.7 \
  /nix/store/4wkxhwgl2szf97jlpjjpxhd5gm3gqylv-python3.12-deepdish-0.3.7-dist \
  /nix/store/473vnfvz3mm6zqgiaxk42yywcrhacpd9-python3.12-envisage-7.0.4 \
  /nix/store/5gzz4zi9ngrf46lb5wdplr40d5d4qaaq-python3.12-envisage-7.0.4-dist \
  /nix/store/7bc8a147gm7qcpd7airp32z0ymnndcnw-python3.12-flammkuchen-1.0.3 \
  /nix/store/hkv15lbkybmcyg6n2afyvi6kms61lfvb-python3.12-flammkuchen-1.0.3-dist \
  /nix/store/xx289xv6cfb74dz94nl6yx8czig5kwq9-python3.12-h5io-0.2.5 \
  /nix/store/zzbf6qrs8klf2z5ww7n56apf2y9zz2a6-python3.12-h5io-0.2.5-dist \
  /nix/store/5zqisrf5gvpjypj7k3yig7iw8a30rjwy-python3.12-ndindex-1.10.1 \
  /nix/store/ii74fi6ghxdbln4r9n4nnl5c34yzyk9l-python3.12-ndindex-1.10.1-dist \
  /nix/store/4ny1d2vxrjahhxsdf7brw67g22zimkwh-python3.12-tables-3.10.2 \
  /nix/store/x4xi1x08phymias8qvzqrapgr09rsda4-python3.12-tables-3.10.2-dist \
  /nix/store/gxx9jwcxr4bppjfq7i9cs13727im5l05-python3.13-apptools-5.3.1 \
  /nix/store/ww52c2bjz8xy2747lhx2fih3j9plyhlb-python3.13-apptools-5.3.1-dist \
  /nix/store/kr6rbgwxd607sz1vhsnpmf6ir8rwmkpb-python3.13-blosc2-3.11.1 \
  /nix/store/9s72gry0lvvmaahp538pbn4z8rdi7hi5-python3.13-blosc2-3.11.1-dist \
  /nix/store/azm9rvr16qalz7wyffyrkdigwf9mh6za-python3.13-deepdish-0.3.7 \
  /nix/store/4yy27ksz0n7pn4bp3yr6qqagwakc02sd-python3.13-deepdish-0.3.7-dist \
  /nix/store/6z20zv4mlfj7mz9sv9c04wj0rpl802fz-python3.13-flammkuchen-1.0.3 \
  /nix/store/5zxnmngkzskpj9rbbkg9d6kp7qzjb770-python3.13-flammkuchen-1.0.3-dist \
  /nix/store/9mzjzllcw6fa2iw6ymij38gqicpf562r-python3.13-h5io-0.2.5 \
  /nix/store/lp1ixxq55m2r9v0xxym7mx85gim4fgn8-python3.13-h5io-0.2.5-dist \
  /nix/store/43qnx44sk56hhcs03lndzaa48lzhp3hi-python3.13-mdtraj-1.11.0 \
  /nix/store/h5l2l1dwqsgrxqgzvif1lfm0p33gpav9-python3.13-mdtraj-1.11.0-dist \
  /nix/store/w1gd6p3487fqra1rgq3sn1g7pv302v9l-python3.13-ndindex-1.10.1 \
  /nix/store/6pxi938fqczbmr738cvh9dbks7rqdrzz-python3.13-ndindex-1.10.1-dist \
  /nix/store/vfm0kgrm7hirk0pd1qcahrxavi4ydlcp-python3.13-tables-3.10.2 \
  /nix/store/3szdhcr8ddxly1zzfpli86khn2hkd1vn-python3.13-tables-3.10.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464047-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jk3pany8allifj03dgk56bpaa4kafr37-python3.12-apptools-5.3.1 \
  /nix/store/ihclx6gyfqkn7flnxrc7rsk9nbskacc5-python3.12-apptools-5.3.1-dist \
  /nix/store/9xqb25865l84vcs8nn63vk606nn84383-python3.12-blosc2-3.11.1 \
  /nix/store/b1b7n7m9qlqf4dfzryc7lp9337w329li-python3.12-blosc2-3.11.1-dist \
  /nix/store/5jx10mmdhx3vv5kc7g8k14r5ng635d6w-python3.12-deepdish-0.3.7 \
  /nix/store/amwg921zrji4wn1b9sa5scv8csfjkbmw-python3.12-deepdish-0.3.7-dist \
  /nix/store/qls7n2aas2a69yqbiz955fm8pb8skk8b-python3.12-envisage-7.0.4 \
  /nix/store/pl3s12anz1bcr8q9x8r33p11wwp5g6kz-python3.12-envisage-7.0.4-dist \
  /nix/store/xm5fdd9jlw1giwqjyvmfb26pb0mys1i7-python3.12-flammkuchen-1.0.3 \
  /nix/store/994scrh9q1j52byffndgy0inxk5j2akn-python3.12-flammkuchen-1.0.3-dist \
  /nix/store/d3amdhrm8sg7iqzyf5p05hrjxvf7fpxy-python3.12-h5io-0.2.5 \
  /nix/store/qq75rczarc91imz1a36s17vlxh0kzcdp-python3.12-h5io-0.2.5-dist \
  /nix/store/46q38phmfd4i1vra10w5ys52mxky8b12-python3.12-ndindex-1.10.1 \
  /nix/store/njgqmyvpf4dig31rqlxwmpbp6xn9hah2-python3.12-ndindex-1.10.1-dist \
  /nix/store/y7b40jjyb70cnhidrdswn2p6w006zraf-python3.12-pandas-stubs-2.3.2.250926 \
  /nix/store/mzqhahgxid5s7vg06fhf82km7f9z9s4v-python3.12-pandas-stubs-2.3.2.250926-dist \
  /nix/store/k606s3wbx6x4rzzaw9pbp6p2m2rydg4g-python3.12-tables-3.10.2 \
  /nix/store/4fxgxvvg1l2a007djbmc3w0m688fzy8c-python3.12-tables-3.10.2-dist \
  /nix/store/6h6khi5awgawspbxpjvxggnn9g798xsf-python3.13-apptools-5.3.1 \
  /nix/store/d2cgrc2l63alclz66j5krgb127hh1625-python3.13-apptools-5.3.1-dist \
  /nix/store/mrzh539shm8kia8alc5d0bj0766aqlba-python3.13-blosc2-3.11.1 \
  /nix/store/174n269ixw3lh3gihkx3x0yyl4b7zgc4-python3.13-blosc2-3.11.1-dist \
  /nix/store/yg5pm1xgyryrk2mx0g5bjbvxca4aj80i-python3.13-deepdish-0.3.7 \
  /nix/store/b10lsaghvhwfwlfw58m2wmhwdmjaw54j-python3.13-deepdish-0.3.7-dist \
  /nix/store/3i8m1iqris75k59zg3hhw7865w54zd7a-python3.13-flammkuchen-1.0.3 \
  /nix/store/7vy0hzg900rhqmggkw0igj8c36vff5m7-python3.13-flammkuchen-1.0.3-dist \
  /nix/store/f55g0qqldxx3yblwp85b5p8i4apxbjj4-python3.13-ndindex-1.10.1 \
  /nix/store/mlvqlycxscgy05ywj84n2r0jfpva2dsi-python3.13-ndindex-1.10.1-dist \
  /nix/store/lr7yk4zg0b8ybc8ndh2819zkmqr461sk-python3.13-tables-3.10.2 \
  /nix/store/1s7kag2vq3sgpqjiiksrpgzapjpzyfa0-python3.13-tables-3.10.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 103 packages built:

- contact
- contact.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- python312Packages.apptools
- python312Packages.apptools.dist
- python312Packages.blosc2
- python312Packages.blosc2.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.deepdish
- python312Packages.deepdish.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.envisage
- python312Packages.envisage.dist
- python312Packages.flammkuchen
- python312Packages.flammkuchen.dist
- python312Packages.h5io
- python312Packages.h5io.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.mdtraj
- python312Packages.mdtraj.dist
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.mne
- python312Packages.mne.dist
- python312Packages.ndindex
- python312Packages.ndindex.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.pyseries
- python312Packages.pyseries.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.tables
- python312Packages.tables.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.apptools
- python313Packages.apptools.dist
- python313Packages.blosc2
- python313Packages.blosc2.dist
- python313Packages.deepdish
- python313Packages.deepdish.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.envisage
- python313Packages.envisage.dist
- python313Packages.flammkuchen
- python313Packages.flammkuchen.dist
- python313Packages.h5io
- python313Packages.h5io.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.mdtraj
- python313Packages.mdtraj.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mne
- python313Packages.mne.dist
- python313Packages.ndindex
- python313Packages.ndindex.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pyseries
- python313Packages.pyseries.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tables
- python313Packages.tables.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tocpdf
- tocpdf.dist
- unstructured-api

---
### `aarch64-linux`

  :white_check_mark: 90 packages built:

- contact
- contact.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- python312Packages.apptools
- python312Packages.apptools.dist
- python312Packages.blosc2
- python312Packages.blosc2.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.deepdish
- python312Packages.deepdish.dist
- python312Packages.envisage
- python312Packages.envisage.dist
- python312Packages.flammkuchen
- python312Packages.flammkuchen.dist
- python312Packages.h5io
- python312Packages.h5io.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.mdtraj
- python312Packages.mdtraj.dist
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.mne
- python312Packages.mne.dist
- python312Packages.ndindex
- python312Packages.ndindex.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.pyseries
- python312Packages.pyseries.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.tables
- python312Packages.tables.dist
- python313Packages.apptools
- python313Packages.apptools.dist
- python313Packages.blosc2
- python313Packages.blosc2.dist
- python313Packages.deepdish
- python313Packages.deepdish.dist
- python313Packages.envisage
- python313Packages.envisage.dist
- python313Packages.flammkuchen
- python313Packages.flammkuchen.dist
- python313Packages.h5io
- python313Packages.h5io.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.mdtraj
- python313Packages.mdtraj.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mne
- python313Packages.mne.dist
- python313Packages.ndindex
- python313Packages.ndindex.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pyseries
- python313Packages.pyseries.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tables
- python313Packages.tables.dist
- tocpdf
- tocpdf.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 53 packages failed to build:

- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.mdtraj
- python312Packages.mdtraj.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.mne
- python312Packages.mne.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.pyseries
- python312Packages.pyseries.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.envisage
- python313Packages.envisage.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mne
- python313Packages.mne.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pyseries
- python313Packages.pyseries.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tocpdf
- tocpdf.dist
- unstructured-api

  :white_check_mark: 32 packages built:

- python312Packages.apptools
- python312Packages.apptools.dist
- python312Packages.blosc2
- python312Packages.blosc2.dist
- python312Packages.deepdish
- python312Packages.deepdish.dist
- python312Packages.envisage
- python312Packages.envisage.dist
- python312Packages.flammkuchen
- python312Packages.flammkuchen.dist
- python312Packages.h5io
- python312Packages.h5io.dist
- python312Packages.ndindex
- python312Packages.ndindex.dist
- python312Packages.tables
- python312Packages.tables.dist
- python313Packages.apptools
- python313Packages.apptools.dist
- python313Packages.blosc2
- python313Packages.blosc2.dist
- python313Packages.deepdish
- python313Packages.deepdish.dist
- python313Packages.flammkuchen
- python313Packages.flammkuchen.dist
- python313Packages.h5io
- python313Packages.h5io.dist
- python313Packages.mdtraj
- python313Packages.mdtraj.dist
- python313Packages.ndindex
- python313Packages.ndindex.dist
- python313Packages.tables
- python313Packages.tables.dist

---

Error logs: `x86_64-darwin`

python312Packages.mdtraj
<pre>test_trajectory.py::test_iterload_skip[pdb]
[gw0] [ 89%] XFAIL test_trajectory.py::test_iterload_skip[pdb]
test_trajectory.py::test_iterload_skip[pdb.gz]
[gw0] [ 89%] XFAIL test_trajectory.py::test_iterload_skip[pdb.gz]
test_trajectory.py::test_iterload_skip[ncrst]
[gw0] [ 89%] XFAIL test_trajectory.py::test_iterload_skip[ncrst]
test_trajectory.py::test_iterload_skip[rst7]
[gw0] [ 89%] XFAIL test_trajectory.py::test_iterload_skip[rst7]
test_trajectory.py::test_iterload_skip[gro]
[gw0] [ 89%] XFAIL test_trajectory.py::test_iterload_skip[gro]
test_trajectory.py::test_iterload_chunk_dcd
[gw0] [ 89%] PASSED test_trajectory.py::test_iterload_chunk_dcd
test_trajectory.py::test_save_load[nc]
[gw0] [ 90%] PASSED test_trajectory.py::test_save_load[nc]
test_trajectory.py::test_save_load[h5]
[gw0] [ 90%] PASSED test_trajectory.py::test_save_load[h5]
[gw1] [ 90%] PASSED test_mdconvert.py::test_pairwise[from-pdb]
test_mdconvert.py::test_pairwise[from-h5]
[gw1] [ 90%] PASSED test_mdconvert.py::test_pairwise[from-h5]
test_mdconvert.py::test_pairwise[from-lh5] </pre>

python312Packages.mne
<pre>mne/io/besa/tests/test_besa.py .....                                     [ 23%]
mne/io/boxy/tests/test_boxy.py ssssssss                                  [ 23%]
mne/io/brainvision/tests/test_brainvision.py ........................ss. [ 24%]
sss.s                                                                    [ 24%]
mne/io/bti/tests/test_bti.py s...............ssssss                      [ 25%]
mne/io/cnt/tests/test_cnt.py ssssss                                      [ 25%]
mne/io/ctf/tests/test_ctf.py sssssssss                                   [ 25%]
mne/io/curry/tests/test_curry.py sssssssssssssssssssssssssssssssssssssss [ 26%]
                                                                         [ 26%]
mne/io/edf/edf.py sss                                                    [ 26%]
mne/io/edf/tests/test_edf.py ...s.sssssssssssss....s....sss............. [ 28%]
...............ss......ssss.....sssss...............ss                   [ 29%]
mne/io/edf/tests/test_gdf.py ssssss                                      [ 29%]
mne/io/eeglab/tests/test_eeglab.py sssssssssssssssssss                   [ 30%]
mne/io/egi/tests/test_egi.py ssssssss.sssssssssssssss                    [ 31%]
mne/io/eximia/tests/test_eximia.py s                                     [ 31%]
mne/io/eyelink/tests/test_eyelink.py .sssssss.sssss                      [ 31%]
mne/io/fieldtrip/tests/test_fieldtrip.py ssssssssssssssssssssssssssssss  [ 32%]
mne/io/fiff/tests/test_raw_fiff.py s..ssssssss..ss....ssssssss.sss.ss... [ 33%]
...sss.sssss..</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 55 packages failed to build:

- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.mdtraj
- python312Packages.mdtraj.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.mne
- python312Packages.mne.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.pyseries
- python312Packages.pyseries.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.envisage
- python313Packages.envisage.dist
- python313Packages.h5io
- python313Packages.h5io.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.mdtraj
- python313Packages.mdtraj.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mne
- python313Packages.mne.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pyseries
- python313Packages.pyseries.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tocpdf
- tocpdf.dist
- unstructured-api

  :white_check_mark: 30 packages built:

- python312Packages.apptools
- python312Packages.apptools.dist
- python312Packages.blosc2
- python312Packages.blosc2.dist
- python312Packages.deepdish
- python312Packages.deepdish.dist
- python312Packages.envisage
- python312Packages.envisage.dist
- python312Packages.flammkuchen
- python312Packages.flammkuchen.dist
- python312Packages.h5io
- python312Packages.h5io.dist
- python312Packages.ndindex
- python312Packages.ndindex.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.tables
- python312Packages.tables.dist
- python313Packages.apptools
- python313Packages.apptools.dist
- python313Packages.blosc2
- python313Packages.blosc2.dist
- python313Packages.deepdish
- python313Packages.deepdish.dist
- python313Packages.flammkuchen
- python313Packages.flammkuchen.dist
- python313Packages.ndindex
- python313Packages.ndindex.dist
- python313Packages.tables
- python313Packages.tables.dist

---

Error logs: `aarch64-darwin`

python312Packages.mdtraj
<pre>ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.4/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/s1qdgw08hh8l9mmsjrwh139j7xqmlihn-tzdata-2025b/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib&#x27;
building &#x27;mdtraj.formats.dcd&#x27; extension
creating build/temp.macosx-14.0-arm64-cpython-312/mdtraj/formats/dcd
creating build/temp.macosx-14.0-arm64-cpython-312/mdtraj/formats/dcd/src
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -I/nix/store/i35391v6khzmvzqz74n27fvy4mj33v3y-libxcrypt-4.5.2/include -Imdtraj/formats/dcd -Imdtraj/formats/dcd/include/ -Imdtraj/formats/dcd/ -I/nix/store/x2ij7c58vq7cw1j5fvxfcm6r7ixanrwl-python3.12-numpy-2.3.4/lib/python3.12/site-packages/numpy/_core/include -I/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/include/python3.12 -c mdtraj/formats/dcd/dcd.c -o build/temp.macosx-14.0-arm64-cpython-312/mdtraj/formats/dcd/dcd.o -Wno-unused-function -Wno-unreachable-code -Wno-sign-compare
In file included from mdtraj/formats/dcd/dcd.c:1164:
In file included from mdtraj/formats/dcd/include/dcdplugin.h:1:
mdtraj/formats/dcd/include/fastio.h:401:14: warning: variable &#x27;len&#x27; set but not used [-Wunused-but-set-variable]
  401 |   fio_size_t len = 0;
      |              ^
mdtraj/formats/dcd/include/fastio.h:436:14: warning: variable &#x27;len&#x27; set but not used [-Wunused-but-set-variable]
  436 |   fio_size_t len = 0;
      |              ^
</pre>

python312Packages.mne
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 1.10.2
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built mne-1.10.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mne-1.10.2-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing pypaInstallPhase</pre>
