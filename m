From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.configargparse: 1.7.1 -> 1.7.5
Date: Wed, 08 Jul 2026 04:58:46 +0000
Message-ID: <539414.c4911515876@nixpkgs.nixlore.dev>
In-Reply-To: <539414@nixpkgs.nixlore.dev>
References: <539414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539414#issuecomment-4911515876
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 539414`
Commit: [`6901a9203aa625cc8dd37fe94e75af7b8bcea8d6`](https://github.com/NixOS/nixpkgs/commit/6901a9203aa625cc8dd37fe94e75af7b8bcea8d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6901a9203aa625cc8dd37fe94e75af7b8bcea8d6..pull/539414/head))
Merge: [`0a29d31e467446100a8de44ff6a7a80bb9292944`](https://github.com/NixOS/nixpkgs/commit/0a29d31e467446100a8de44ff6a7a80bb9292944)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28917308463/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0m6lsjyzrakk9faqc43pki0yi55a8cn3-rofi-rbw-1.6.1-dist \
  /nix/store/56pqpzl0wfia27bwlkzi0wx4djnhbbhn-aider-chat-help-0.86.1 \
  /nix/store/8mlp0s75j1dcas6hd1908x0658pmi10r-python3.13-snakemake-interface-report-plugins-1.3.0 \
  /nix/store/r3n0hjfir0mwv69ynvpdx140wj447b0n-python3.14-locust-2.43.1 \
  /nix/store/f873lz03l4w0bz02gnpgl0062kdsxic1-aider-chat-bedrock-0.86.1 \
  /nix/store/gfslv1j0ld7imxr4jd3hs2kpkbm143y5-acpilight-1.2 \
  /nix/store/i8m0g33fa9rwxzjm9xpjdmmmlwacbd50-python3.13-locust-cloud-1.30.0-dist \
  /nix/store/fq02bn305f9izwq0hn3ncpz8rka5i0kn-python3.13-snakemake-interface-report-plugins-1.3.0-dist \
  /nix/store/7wd32vpaqgh12nbik31fja903d9gycwc-python3.13-snakemake-logger-plugin-rich-0.4.2 \
  /nix/store/azi29hyad680kch8dmznw0xk9sp5npn9-python3.14-xml2rfc-3.33.0-dist \
  /nix/store/lj2dgsg1gac3yl9fhvicwr96j7rcs6q2-python3.13-certbot-5.4.0 \
  /nix/store/bkmbkqxzq2riqxpk78pssg0qxv8vy0jl-python3.14-certbot-dns-google-5.4.0-dist \
  /nix/store/1yp3iydwpfm3sa9n22k832z4xkgg9ggy-aider-chat-bedrock-0.86.1-dist \
  /nix/store/ya46h114s9ka0a8hk2shr7dl39pdwlm8-python3.14-certbot-dns-ovh-5.4.0-dist \
  /nix/store/a7r12qb5izmf0r4nh1ky6hnp6cirk1ka-yle-dl-20260624-dist \
  /nix/store/qzjqsam9vjppcbwl3a5f09r83x1jb1yn-python3.14-snakemake-interface-scheduler-plugins-2.0.2-dist \
  /nix/store/wq9ifc2wyqs38zwdi67lffcdg1sq15sk-python3.13-certbot-dns-wedos-2.4-dist \
  /nix/store/0y95yxwqjsbg1dsvakjk9mvlw7wa84j8-python3.14-certbot-5.4.0 \
  /nix/store/bdbsvm4p2vf1w4946cibkf40144knmny-python3.14-locust-cloud-1.30.0 \
  /nix/store/5ji71wnlv24wfdwaqp6kxnwwf87qhyr9-aider-chat-playwright-0.86.1 \
  /nix/store/lldkiarph6m4q66nln8070j3l1ghllnw-aider-chat-0.86.1-dist \
  /nix/store/5bwrn6cs325ghrqydd2hmfikkarhy5wc-fprettify-0.3.7-dist \
  /nix/store/qpna91xzibdp8nkkhgpwzbg32qhwrd1y-python3.14-snakemake-interface-executor-plugins-9.4.0-dist \
  /nix/store/87y2ry69b8xhmdnlqmcihyknq9w7g4rs-python3.14-snakemake-interface-common-1.23.0 \
  /nix/store/mwrgwqdm09lg937gar05pwqaadpd3zq4-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/fi59khx7q8m34iqdqz8m44psaf1ddh7p-fprettify-0.3.7 \
  /nix/store/21wh5hp2a6gsyclyc03wn4fm66c6y7q9-python3.14-certbot-dns-google-5.4.0 \
  /nix/store/aigy20asynpw1jzbqnsb26ssda4hal2q-python3.14-snakemake-interface-executor-plugins-9.4.0 \
  /nix/store/spqpyqv5l41qrv8mhd4fv5id6fg7j0sq-vm-test-run-testers-lychee-link-check-run \
  /nix/store/svyzxm97k4c87sl5c7w1bm4hira64x3x-python3.13-certbot-dns-inwx-3.0.3 \
  /nix/store/gbfk3hlybzib30iys6h2fg7cyxlp00lh-python3.13-certbot-dns-google-5.4.0-dist \
  /nix/store/53i3y9jmpmhvhhkqbhci7s7vi2z4j72n-python3.13-snakemake-interface-executor-plugins-9.4.0-dist \
  /nix/store/cqfabghvsgj2d3hm0p92236x6a0krrqw-python3.13-mace-torch-0.3.16 \
  /nix/store/6kiv9pp55dqb8ga7x3kfc27lx4knyaqs-python3.13-certbot-nginx-5.4.0 \
  /nix/store/s73qa68qs90jnj9d9wzwx6p66732b69v-python3.14-mace-torch-0.3.16 \
  /nix/store/70k3alx18h046xrvp45i16c13gd7rrbf-python3.14-certbot-dns-wedos-2.4 \
  /nix/store/ls3nvq0flvq9qzpmdzqfk4qz0v7jqjva-python3.14-mace-torch-0.3.16-dist \
  /nix/store/fdxsyg766z4p553500x35h1gw0kk5llj-marge-bot-1.1.0 \
  /nix/store/g7b63ad32aisc2sghy2h4wb1s7pfwix6-python3.13-snakemake-interface-common-1.23.0-dist \
  /nix/store/vhp5h1d894y289fj4d6j1hkhp5n3ppli-python3.13-mace-torch-0.3.16-dist \
  /nix/store/9622dx62gqnr0vc96nr2262wnqnla8jj-python3.14-snakemake-interface-logger-plugins-2.1.0-dist \
  /nix/store/k97hw9zp2i81i9fsrxq6v7q53zm4zjrw-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/w93mx2zhd1xk515x3rmwhpggym0qk2zn-gixy-0.1.21 \
  /nix/store/nmvnszpgh8zb3c4r07hhdwp5wh9vwpgb-python3.14-snakemake-interface-storage-plugins-4.4.1 \
  /nix/store/8sni1yj1rvpzxc60wqqybq54gdihp4zy-python3.13-snakemake-interface-logger-plugins-2.1.0 \
  /nix/store/a5hbrz52xg1ppjhxzhbzvbcx3pfylmhc-babeldoc-0.5.22-dist \
  /nix/store/kq89pdq6j55sp9bm843xwvx430hcdp5m-python3.13-certbot-dns-route53-5.4.0 \
  /nix/store/75yf4zkx4iw5gcv2kqdwshsrlsyqvbrl-python3.13-snakemake-interface-logger-plugins-2.1.0-dist \
  /nix/store/jbvksagp2w75ikb0qz6fm5x1n7pvsf3b-python3.13-locust-2.43.1-dist \
  /nix/store/w17q9n4zrkhb4zzjk6dz798xfx7491l4-python3.13-certbot-dns-inwx-3.0.3-dist \
  /nix/store/lzngxwgw32kksb553ww9544pppph38dp-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/xgddhkjcri6khs7nxcsvcl1a2x7bww1n-python3.14-snakemake-interface-scheduler-plugins-2.0.2 \
  /nix/store/fwzcmlajl1g8g8gghh6fjy2hjr4m7s31-python3.13-snakemake-interface-common-1.23.0 \
  /nix/store/mizi4ib7fh2x0fanf5xlvmbspkrn0k1c-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/jl65w69c5zvf88234ms4rla3yfaviqbh-python3.13-snakemake-interface-storage-plugins-4.4.1-dist \
  /nix/store/jvwik37afh4p00kbq3syva7wjljipkvj-rofi-rbw-1.6.1-dist \
  /nix/store/1zvx1yqijz394jlviv4qlc2llijb1942-python3.14-certbot-nginx-5.4.0-dist \
  /nix/store/yiwmspyb8r4qsqh98vky8n8h740yaykh-python3.13-locust-cloud-1.30.0 \
  /nix/store/qrjil7q1dh9pd80mdyx0hsn0db88rl7k-python3.13-certbot-dns-ovh-5.4.0 \
  /nix/store/8w2i5670f4p3dms4mnp8lx0n7xqh27i0-python3.14-certbot-dns-route53-5.4.0 \
  /nix/store/8wkgh3i2anbgbqhscx71fdg4xrjwn771-python3.14-locust-cloud-1.30.0-dist \
  /nix/store/viiy945ffnk79awi105ssfg80w2sgbzp-aider-chat-browser-0.86.1 \
  /nix/store/1chn0qypml9699qyxs8lyjbiz23rhzsa-python3.13-snakemake-interface-scheduler-plugins-2.0.2-dist \
  /nix/store/fjc3m8zym95qx530kl7p5sqr07fi09r3-python3.14-certbot-nginx-5.4.0 \
  /nix/store/l747kniahv8d89zizxaf49b7ar8njk8y-python3.13-snakemake-storage-plugin-xrootd-1.1.0 \
  /nix/store/yx94d98y78c1a59hffb07yj57abj150v-python3.13-certbot-dns-rfc2136-5.4.0 \
  /nix/store/4q4q22cm884hn0nd4ch19sgn8jpl080m-python3.14-certbot-dns-ovh-5.4.0 \
  /nix/store/3q33ybbpjwjfs3zamrylfg9djmklisyf-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/1wmh93yb95k17filxa62pfd9qw7afma6-python3.13-certbot-dns-google-5.4.0 \
  /nix/store/szav8p0q0s03p6r6zfjw0w2sjlfigr9h-babeldoc-0.5.22 \
  /nix/store/7512xjqilprqmgcxfr1c7gszbda5pqzb-python3.13-configargparse-1.7.5 \
  /nix/store/5307w6jxvijdahanvjk9qkp6q03kj4mb-python3.14-xml2rfc-3.33.0 \
  /nix/store/3sx9ygndqwbnf0zqhfgh8d5qhcvs307d-aider-chat-browser-0.86.1-dist \
  /nix/store/vw6kc84caaakvq4pxdpm0wgq1agjggdd-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/1r5hx00a4x1dq6jjbv88g8dgbb6p1k3i-python3.13-locust-2.43.1 \
  /nix/store/pykm7wj1v15fyfhkz6dm9c83askpd30c-python3.14-snakemake-interface-report-plugins-1.3.0-dist \
  /nix/store/c3say6p2dppd8b3j136yhwr5l1pk34jl-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/3drrsf61sbpm0dmx6fpx7q0yjgh84v16-python3.13-certbot-nginx-5.4.0-dist \
  /nix/store/dm3hfsid1vxvassfg2ywd43c207lwrj3-python3.13-snakemake-logger-plugin-rich-0.4.2-dist \
  /nix/store/zpplg35i8nkzd8sas88sv4g4124aqv9n-snakemake-9.23.1-dist \
  /nix/store/jclv9rw2m6yrr19arbg6sbfd8744f59p-python3.14-certbot-dns-inwx-3.0.3 \
  /nix/store/6vlrcibj2jnb5frzbf8rc74a6c60ibkq-aider-chat-help-0.86.1-dist \
  /nix/store/imlwsycq75qg6h7zgyy4vvanbppfhzkz-python3.13-snakemake-interface-storage-plugins-4.4.1 \
  /nix/store/rqbjq8w4fpd1fx6lp31yl81v599pl4cb-marge-bot-1.1.0-dist \
  /nix/store/m7l3fkgngvyghc962gar7j7ggljlbln9-python3.14-certbot-5.4.0-dist \
  /nix/store/m7h02b353ij2rkjs6zn2gbllhflb506c-python3.13-certbot-dns-ovh-5.4.0-dist \
  /nix/store/hmyiwqggdqmm384czvg59wqi3gkscg56-python3.14-snakemake-interface-logger-plugins-2.1.0 \
  /nix/store/p7f6xprk19xqr0iqif7q8zq73a1sxiph-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/3p87brgcd3xlmgh2p30nf51zka940d4j-python3.13-snakemake-interface-scheduler-plugins-2.0.2 \
  /nix/store/rp7kl7f1v9f1mmqaa313csyisl0j0gix-python3.14-snakemake-interface-report-plugins-1.3.0 \
  /nix/store/yrqipi7fjfxn7abgz6my62dka7fv424k-python3.13-certbot-dns-route53-5.4.0-dist \
  /nix/store/a5y1i7zl9s3dqmw9p5p82q12arjjnfi0-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/rgsambaxbarbyafm6nrnhyp87l21f2xn-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/hx7nhw206vahfwdia0xyj0yrfvxr5qpf-yle-dl-20260624 \
  /nix/store/xar8n9c1c8wjywc43hsm7i2qybjk95mw-rofi-rbw-1.6.1-dist \
  /nix/store/mischdcbnarmklc82h7dqscbhq2wd0ar-python3.13-certbot-5.4.0-dist \
  /nix/store/s2vqd4zk7m23cq9hnn9pgbb7nmi8ffrm-python3.14-certbot-dns-rfc2136-5.4.0-dist \
  /nix/store/0yp28pjkjb86gf28zmvvcf32sdri0j24-python3.14-certbot-dns-rfc2136-5.4.0 \
  /nix/store/3bkg9yfqrywn61b1amk1yci2fn1bywi8-python3.13-certbot-dns-rfc2136-5.4.0-dist \
  /nix/store/6cq50bbndhnlihfgkn53fh37x12ijr3g-snakemake-9.23.1 \
  /nix/store/spha1h16f0hvs9mf7s7r78pk3js79dcz-python3.13-xml2rfc-3.33.0-dist \
  /nix/store/p6ay93khh1y25m34gk88xmb7pm3acp0s-aider-chat-playwright-0.86.1-dist \
  /nix/store/wdpn1q99gmcdxz6kjkjpnh6cdd6bc0pm-python3.14-certbot-dns-inwx-3.0.3-dist \
  /nix/store/dkwzwv3ay69zq18q0srkdj03n1zmvbxi-rofimoji-6.8.0-dist \
  /nix/store/vwqjxrp1prwhqamvzjj7s8gwfdr4ylnv-python3.13-xml2rfc-3.33.0 \
  /nix/store/g8gz88vrx2l57g08w2fd5h8rxd6p82wa-certbot-with-plugins-5.4.0 \
  /nix/store/d9lx7b7ka9dcnv1sfbwdh6abasa0py8y-python3.13-snakemake-storage-plugin-xrootd-1.1.0-dist \
  /nix/store/f9mm0j9cf0pwlvz2i7knylz4mc05jyz0-python3.14-certbot-dns-wedos-2.4-dist \
  /nix/store/9zmi8yma1inpzvblcrpvh2wcqyrqb4zd-python3.14-configargparse-1.7.5-dist \
  /nix/store/gqm8191kwlpdbpgp0ram80xk497jrr0r-rofi-rbw-1.6.1 \
  /nix/store/zyxril5z43khbb9m6c8khjbdcw6ww5n5-python3.14-locust-2.43.1-dist \
  /nix/store/vi0q4diimxmim7jggqpfp9874pp49qhf-python3.13-snakemake-interface-executor-plugins-9.4.0 \
  /nix/store/1a5c0ga9yi575ydfi99g7gp6bbxag5p2-rofimoji-6.8.0 \
  /nix/store/rfpr89fzcxhjl9s7fv637l79zghgadzr-python3.14-snakemake-interface-common-1.23.0-dist \
  /nix/store/miqhqvnp8ghhcpykqbwa05rc7a6b1qbc-aider-chat-0.86.1 \
  /nix/store/a5dgz1pal1y74c5gaz97s6wpmni46v3q-coursera-dl-0.11.5-dist \
  /nix/store/12xi5ygsjr0a56744wjq5pl7xjygichx-rofi-rbw-1.6.1 \
  /nix/store/m79mfgzvzk2bjxnrj0kv8s4wb8g4nd6r-python3.14-configargparse-1.7.5 \
  /nix/store/daw2mbmzakry7r0f9nk46xgp28lqw2b8-gixy-0.1.21-dist \
  /nix/store/wsl1r79drxxr3bl5psf27hlgq5mcv98c-python3.13-certbot-dns-wedos-2.4 \
  /nix/store/89x9dvack04nz7z6i6p32vahriibjylb-python3.14-certbot-dns-route53-5.4.0-dist \
  /nix/store/braqv2sqrqqla5j73d1vnd9r0il9xqni-python3.14-snakemake-interface-storage-plugins-4.4.1-dist \
  /nix/store/1f3wqqj8c7hpyl1nx6n8gaw7s9qf2f9j-rofi-rbw-1.6.1 \
  /nix/store/79zs32h5avrbcf8fmch3xwwqqxgj6rap-coursera-dl-0.11.5 \
  /nix/store/gcp5rq7w0mx2w98g59qh8kpqx26g2dyf-python3.13-configargparse-1.7.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/i1bh8rai314vi85a1mxbq9bj6qwhnbp0-python3.14-snakemake-interface-common-1.23.0 \
  /nix/store/aa4k2fwgwqmvi0cvw5nrp1h2d4ls43lf-python3.14-mace-torch-0.3.16-dist \
  /nix/store/f6sfjzh9ddn3w5zknalrp2743h8cjzwg-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/p16wnd4zd6sx1vc2qmk3rvn1d8yy42qx-python3.13-snakemake-interface-scheduler-plugins-2.0.2 \
  /nix/store/v54hqbv61vzm67k9nyxbf5i730g4k5f9-aider-chat-help-0.86.1-dist \
  /nix/store/2mngncc86wzzrf2q0nf6k8h90qr3lrgg-python3.13-snakemake-interface-storage-plugins-4.4.1 \
  /nix/store/axr81fbi2846ikk5kiafh5kca0c1k24p-rofi-rbw-1.6.1-dist \
  /nix/store/xw1rnj6plznm87x7k9xgvixakwxcv019-python3.13-configargparse-1.7.5 \
  /nix/store/2zv749gbm73wxjz693hramkh6kl6cgg5-python3.13-xml2rfc-3.33.0-dist \
  /nix/store/zjp46mw69fimxbfxwxl4ywsc51nw2zs5-aider-chat-0.86.1 \
  /nix/store/lv6rw1jqg76kw03snqgg8g9mwd6k21hx-marge-bot-1.1.0 \
  /nix/store/cpwkbknfmqi1lrx5332virdilg7cj5cw-python3.14-snakemake-interface-scheduler-plugins-2.0.2 \
  /nix/store/zmb3zhv31bbpi65ziizkdciz0bzcvdyc-python3.14-snakemake-interface-logger-plugins-2.1.0-dist \
  /nix/store/45d09x5y0j81vfj7ddmc2a89qkjm6ifj-aider-chat-help-0.86.1 \
  /nix/store/6a7mffa2pz8776hqk4l0c8brf0xlq5x6-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/s7ix4zqhrc4qfqhjsi9gwf1i91qwicsl-rofimoji-6.8.0-dist \
  /nix/store/9ki2pzyc69vxcyhqy1m4y5c4dj0783aj-python3.13-snakemake-interface-scheduler-plugins-2.0.2-dist \
  /nix/store/gq098ggjr2p2m2kkmzsiznir9m6rhp4s-python3.14-configargparse-1.7.5-dist \
  /nix/store/10xnkgj299k2s9909r39nd37n0dqpai0-python3.13-mace-torch-0.3.16-dist \
  /nix/store/nndm5v9imph2gbn0vimr09c4mwmaj4kr-python3.14-certbot-dns-route53-5.4.0-dist \
  /nix/store/9hrhfwb0p377ya49kn90nm83n2x5r0gy-aider-chat-bedrock-0.86.1 \
  /nix/store/c7c0sd88cfj9nkml2i0r9lcakii0hbkh-python3.14-snakemake-interface-executor-plugins-9.4.0-dist \
  /nix/store/2np4z068alj0cpk0dxxdm65rbgmgwiw6-python3.14-xml2rfc-3.33.0 \
  /nix/store/qgzqjsk1gas32317p3h5fhxfb20s9sjw-python3.13-certbot-dns-google-5.4.0-dist \
  /nix/store/1sg03l5lha4fgy7q3vx9fgwm2dcpvxf6-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/g39hnc7jcgrmig7ck1b34rb7afmx3cr0-python3.13-snakemake-storage-plugin-xrootd-1.1.0-dist \
  /nix/store/wfdi3m65wvcd4ggvzr88gcg9yny0ff1p-python3.13-locust-cloud-1.30.0 \
  /nix/store/95w2w81r6rq7j093j9yzx98g11iwrj1h-python3.14-certbot-dns-route53-5.4.0 \
  /nix/store/lry48hcsgzqmm6sga716vw0fg89vcr9d-python3.14-locust-cloud-1.30.0 \
  /nix/store/02pnpgw6w0fsmyiaj5y46bccm5qmvbqs-python3.13-certbot-dns-rfc2136-5.4.0-dist \
  /nix/store/2zlycksywc2q5cwhwjwkhwf0ssfkpywy-aider-chat-bedrock-0.86.1-dist \
  /nix/store/0fq17qrpyf6ccffj7vx2bpbyrfnjpnzh-python3.13-configargparse-1.7.5-dist \
  /nix/store/3v5rlpbpnz9jlipzljp8c7wk8b3y9k92-python3.13-certbot-dns-inwx-3.0.3 \
  /nix/store/pq41dy98m91r5jsckvxibc15dkz2djyh-python3.13-snakemake-interface-logger-plugins-2.1.0-dist \
  /nix/store/0vn83gs1g5zn27v5j08a573izlfx8nvy-python3.14-locust-cloud-1.30.0-dist \
  /nix/store/kqqk83nmvvzwh6p0a9z3yn1rjgkwd3fr-python3.13-snakemake-interface-common-1.23.0-dist \
  /nix/store/fp7zi1dzhqa2b4xhm7mw8rby9vln76xf-python3.13-certbot-dns-rfc2136-5.4.0 \
  /nix/store/5x2cmwnbjaf92bhikz6cnxaqvki3w902-rofi-rbw-1.6.1 \
  /nix/store/1k8la95nacaz7p5sbbgzv9l77x4d07d2-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/3y7738z438k09wjvr9dwmszwv5342hik-python3.13-certbot-dns-ovh-5.4.0-dist \
  /nix/store/y6s57pw63zcys5hfxhc86qzjb5b32ypk-python3.13-certbot-nginx-5.4.0 \
  /nix/store/v4rc42gxyrmj1p1x5izl0nzlpa459qqq-python3.14-certbot-dns-wedos-2.4 \
  /nix/store/xqxv5zf9mh3i947lvnpyh7v9gpyw9aji-python3.13-certbot-dns-route53-5.4.0 \
  /nix/store/9m5ywjc000vqq8wffqs36xmlxpgwff2a-python3.14-certbot-5.4.0-dist \
  /nix/store/8sn44mknggrvzpg9idfbnvhn2v83iy1y-python3.13-snakemake-interface-executor-plugins-9.4.0-dist \
  /nix/store/dsd0hmmsvpsbbp1w4mrmqz8pycw9cglf-python3.13-locust-2.43.1-dist \
  /nix/store/a0sngxzik3akb85wwbavbzxagzl4dysw-python3.14-certbot-dns-inwx-3.0.3-dist \
  /nix/store/q27n4zlg24brqdyxly6x7yfn2sfhy1fy-python3.14-certbot-dns-google-5.4.0 \
  /nix/store/daibwz36816p37g56lhh4nbyqch75l9k-aider-chat-browser-0.86.1 \
  /nix/store/7lv8skkpavm86qhr8fh2skwyzilz8cbf-gixy-0.1.21 \
  /nix/store/nzaaksx60lk7iwyc069gpdzffq19hq11-python3.14-xml2rfc-3.33.0-dist \
  /nix/store/445sy3rkq2cb8njv1x8j7m7srljm5l1n-python3.14-certbot-dns-ovh-5.4.0 \
  /nix/store/pxrwrpk6m61x2kjknfg240rmszqmmyvl-python3.13-snakemake-interface-report-plugins-1.3.0-dist \
  /nix/store/b7aysdv0j7i3h11ssygvkyp99c6vp6vh-python3.13-certbot-dns-wedos-2.4 \
  /nix/store/zhvaw8hplp448k0h2as6cs1x97dvbx06-aider-chat-playwright-0.86.1 \
  /nix/store/8215vl1n3agdcmkqrl9yyzbky2w781xl-python3.14-locust-2.43.1 \
  /nix/store/h1b6c36g8bb0q2rcs4n40vr6f1jvrf0i-coursera-dl-0.11.5-dist \
  /nix/store/2zq22m6rlkcagj3hdsgb9js96hcb89z2-rofi-rbw-1.6.1-dist \
  /nix/store/jy1mcdbblsfl3f9b366lfxbcx9zjfchs-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/gl7n5vyrwa6ddjim42cs4gy1cncq8l0b-python3.13-certbot-dns-wedos-2.4-dist \
  /nix/store/kxzqa32qah98a6d4yilm104qqzpwfkrd-snakemake-9.23.1 \
  /nix/store/lbn9l3ahnm18h9wwj4xl1848wkwxcji8-aider-chat-playwright-0.86.1-dist \
  /nix/store/an27d8g2xrqcf00n2x0r7l6yljljjrwv-python3.14-snakemake-interface-executor-plugins-9.4.0 \
  /nix/store/lygwr7zjhcgf2nz7iv46vggb2x9yfnm8-python3.14-certbot-nginx-5.4.0-dist \
  /nix/store/f04yx95i4lcg4b9aqlcp4f7450ls0i54-acpilight-1.2 \
  /nix/store/ps5kj5c6hraxhv5rx1nns21j422p8074-python3.14-certbot-dns-google-5.4.0-dist \
  /nix/store/vy7i2w3waa9j9vqsw7137ahai73c5xdz-python3.14-certbot-dns-rfc2136-5.4.0 \
  /nix/store/syb6aszavil1w77lq790313dxx6fvdw8-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/s39g3kggjjkcdh63vqcv4xapj2lrpzcb-python3.14-certbot-dns-wedos-2.4-dist \
  /nix/store/xblaarqs2wbwlgg5lg8la47p4fg3f571-python3.14-snakemake-interface-storage-plugins-4.4.1 \
  /nix/store/q6x2rkf1jhcbmsnvqnl1y6z8ya5sl4rd-python3.13-snakemake-logger-plugin-rich-0.4.2 \
  /nix/store/c51z9xyraz6sncsbfgp3ar7nilhkjlp4-python3.14-certbot-nginx-5.4.0 \
  /nix/store/9g2izhhp244svs8nm5hwj3dj34zplaf7-snakemake-9.23.1-dist \
  /nix/store/61lgbi3ip8drnzkrw69av5l07j3c33pc-python3.14-certbot-dns-ovh-5.4.0-dist \
  /nix/store/df6pmdxq8gc6l9ibk4qcf583f2ac798h-python3.14-snakemake-interface-scheduler-plugins-2.0.2-dist \
  /nix/store/1vhi4cg6jszdq9ir89z0ws0fhxa5jrxf-python3.14-certbot-5.4.0 \
  /nix/store/2yjmxq7bi30f900f1d70nkwra04xym7m-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/jszgfsn1m07bxy8jwbhvddcaz0x2jrfz-python3.14-snakemake-interface-report-plugins-1.3.0-dist \
  /nix/store/g8kl91xx6cmy4m02nx1d5yk4ak6qb1cs-python3.13-certbot-dns-ovh-5.4.0 \
  /nix/store/45p3xlxnbwdagwh6z7h5m46iqi1nbmv1-python3.13-locust-cloud-1.30.0-dist \
  /nix/store/m1jbbf0mklvhrb5dqw28hrpg82lwpzrx-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/zhjhqbmq9y703w5lfm1nldyhznby04as-fprettify-0.3.7-dist \
  /nix/store/1y5igcvnd40l15ns366a4ff0d400myk3-python3.14-snakemake-interface-report-plugins-1.3.0 \
  /nix/store/aiv0vvch5z42ki1h9mym024yv6gh8qb8-python3.14-locust-2.43.1-dist \
  /nix/store/mq70vxvpcrq5zyg1888hyfgc3ysy033h-python3.13-certbot-nginx-5.4.0-dist \
  /nix/store/08bjk3v2s6g7zp8grcxji910zi2appdw-rofi-rbw-1.6.1 \
  /nix/store/j5nn8mz0qyxdrskk11nliw5zmsa6wdl1-coursera-dl-0.11.5 \
  /nix/store/5y7cs3dm22sqgjyh3zvmykncf2x6px59-python3.13-xml2rfc-3.33.0 \
  /nix/store/8g0ni5vhfpaf80d3lb6rc98m09n43afs-python3.13-snakemake-storage-plugin-xrootd-1.1.0 \
  /nix/store/6i2qx6spk9r9zy08xb3wvn027sg7ci27-python3.14-mace-torch-0.3.16 \
  /nix/store/wg4jkkj95hbx4zyss1ph8x9ixz1imjxf-python3.13-certbot-dns-google-5.4.0 \
  /nix/store/zkragv0nss765pfzdrscy8abjhwjrf29-python3.13-certbot-5.4.0-dist \
  /nix/store/m80nrd8yw9ndlrvwn1ip2xinc7j5n87i-python3.14-certbot-dns-rfc2136-5.4.0-dist \
  /nix/store/90zblglxkrr92jxw02xcwcraqyfgc46z-python3.14-snakemake-interface-storage-plugins-4.4.1-dist \
  /nix/store/qm4pkagggw24swjln0v5bww39s0lm80s-python3.13-snakemake-interface-executor-plugins-9.4.0 \
  /nix/store/i5bm6mg1c2j91jpq7p9948nydifcjn5k-rofi-rbw-1.6.1-dist \
  /nix/store/pg8cr3ghxlc28cvdv0z2b82g984zm3sy-python3.13-certbot-dns-inwx-3.0.3-dist \
  /nix/store/g1hn1knwngq4f135j5nscaw68pgz0489-rofi-rbw-1.6.1 \
  /nix/store/mksh2qa77blk69gim618rmq361xrqazc-python3.13-snakemake-interface-logger-plugins-2.1.0 \
  /nix/store/6dnr3hvj6yf873q7jbj2w0j98jp4ipwz-aider-chat-browser-0.86.1-dist \
  /nix/store/mn4gk09dxsspkd41c7396dl5cg715ig0-python3.13-mace-torch-0.3.16 \
  /nix/store/0b1nvklf18fwgk7d68mc8hk3592sf017-yle-dl-20260624 \
  /nix/store/93lmq9awby3l7rw0pqjyl6a990gvsq9y-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/zpj2d27swp33h39sjgn3v9aw3jwwlhd3-python3.14-snakemake-interface-logger-plugins-2.1.0 \
  /nix/store/c9nxbywsj70jpcp8id15lwfv7am6bnc8-python3.13-certbot-dns-route53-5.4.0-dist \
  /nix/store/38qid6dq3fkcagbwq9vici7kki9cr0aw-fprettify-0.3.7 \
  /nix/store/8r7mgc0f7q53hgr36nnpf1x42xzsc7kw-python3.14-configargparse-1.7.5 \
  /nix/store/1na1x11yzgfvmbabdsmmwk9xnjvmfa1m-rofimoji-6.8.0 \
  /nix/store/7bnj2s9lqdgvxvppsb964nx8lrk6ak2d-yle-dl-20260624-dist \
  /nix/store/yyw0nhkigycpjqh0zihmqb5i2dwm4s2n-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/75gwm2nrrnjzscsgkdris4jdrbm981bp-python3.14-snakemake-interface-common-1.23.0-dist \
  /nix/store/avvf3fd4acf0x8zavajhb0ryxwgwsm1p-python3.13-snakemake-interface-report-plugins-1.3.0 \
  /nix/store/hn7p19w44sls495ykh6j4j2km085p4ih-python3.13-snakemake-interface-storage-plugins-4.4.1-dist \
  /nix/store/fd2mnsr67ia0shl8wc7426pzvnfslphg-aider-chat-0.86.1-dist \
  /nix/store/9d07pvdkvssxphn86r50b69sk4833lng-python3.14-certbot-dns-inwx-3.0.3 \
  /nix/store/66441bi6lk9ymgf888llv8f0fg07wi15-python3.13-snakemake-interface-common-1.23.0 \
  /nix/store/26vv15nf84dd3yfrzqb1ig855mvxfy47-certbot-with-plugins-5.4.0 \
  /nix/store/grq1g17wvmx4pqylxracf7f22253c5pg-python3.13-certbot-5.4.0 \
  /nix/store/7bf3yb3vgcyzm6f56q5vcxla3sdz9dij-gixy-0.1.21-dist \
  /nix/store/skh8vcqzy6q1ynghhx8b4gj8jw9sc5kb-marge-bot-1.1.0-dist \
  /nix/store/vq32n78g8hn21jbcc333l6f1pd6gww28-python3.13-snakemake-logger-plugin-rich-0.4.2-dist \
  /nix/store/lwk5n57v8y8fi7mdz4ggbzvl20dgqqfp-python3.13-locust-2.43.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hw9ka06a8pqbns9fpb1irw25fhljgmwy-python3.14-snakemake-interface-report-plugins-1.3.0 \
  /nix/store/sirm1ismxhcihirh9b91mhivar031w9b-python3.13-snakemake-storage-plugin-xrootd-1.1.0-dist \
  /nix/store/4xz49igqwbflrv2la5jrzv7bw4sb679c-python3.13-snakemake-interface-logger-plugins-2.1.0 \
  /nix/store/jwdis4ld7mn3wkj2nhq5vzcs87zi0xgl-python3.14-locust-cloud-1.30.0-dist \
  /nix/store/9a63rxv2gj30nd4snxfvni679qp498ph-python3.13-snakemake-interface-common-1.23.0 \
  /nix/store/k6vxazsf1nli00kpb3lqmw933rjlfcfw-aider-chat-browser-0.86.1-dist \
  /nix/store/fvyxz9x1qnifr4r6vn3y11w7pyn3l1jj-gixy-0.1.21-dist \
  /nix/store/sm6y66pc1bcmqqw5bx1fifmfi3w7nv70-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/s89a6915lrynb1mwh1w7arszdkfk6q4q-aider-chat-0.86.1 \
  /nix/store/a61242qz9n5lnk5cmkfkhfx4apn5gjb3-python3.14-certbot-dns-wedos-2.4 \
  /nix/store/z3bn3c8sq5py1whxn07cswjqc7h89qgv-python3.14-snakemake-interface-scheduler-plugins-2.0.2-dist \
  /nix/store/xgx6w4vng72jfcjysxy0pbps9wfsf8p0-python3.13-certbot-dns-route53-5.4.0 \
  /nix/store/525z606nzjwgzwikf1s1ah7456yvks9l-snakemake-9.23.1-dist \
  /nix/store/ass83ai4awkz7cvndyys2q0d7h7ypi4b-python3.13-certbot-dns-wedos-2.4-dist \
  /nix/store/5kq9jxglgkdl49fhpxgvw5cjpnlvppsq-certbot-with-plugins-5.4.0 \
  /nix/store/vkz9649n6l80h5kcp6hywn1b5xgw8m43-python3.13-mace-torch-0.3.16 \
  /nix/store/0blxngirrl8pc7c9glmxflw8jv8l7fwz-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/gzqhac9f31sv97cq037c3029f9rj2qz6-python3.13-certbot-dns-route53-5.4.0-dist \
  /nix/store/jrhpw9vb73ry98hglg9qsrq3nz97yjva-python3.14-certbot-5.4.0-dist \
  /nix/store/3a60lvv2lnx3578kn6dpdlqrd4aj27n9-aider-chat-0.86.1-dist \
  /nix/store/0g7dghahlxc4gs7x25xcsc5622pbv0gx-python3.13-xml2rfc-3.33.0-dist \
  /nix/store/bhjgn292wpnfw7dsfn2j70s763iqh3i3-python3.13-certbot-dns-rfc2136-5.4.0 \
  /nix/store/ff1iab7qcz0k02h8n8p84q2s24dzaw2d-python3.13-mace-torch-0.3.16-dist \
  /nix/store/ny8qf0c2infgzrwasxgjnf7ssyc2vh1w-gixy-0.1.21 \
  /nix/store/wgfngykvv35d1wvxar7jsmpnpdx1k6rd-python3.13-snakemake-interface-executor-plugins-9.4.0 \
  /nix/store/1iahzx0a7qlw67v8yb0clbnmnjwqi3mn-python3.13-snakemake-interface-report-plugins-1.3.0-dist \
  /nix/store/1pwcng8wghd7gva18dlqa0sbcl37yqp4-python3.14-certbot-dns-route53-5.4.0-dist \
  /nix/store/plh6xf51idw32jhpm8a32wp497w1zq2h-python3.13-locust-cloud-1.30.0 \
  /nix/store/3qq1hbc5sfa8v4fyah32svqn33r2qr2y-python3.13-certbot-dns-wedos-2.4 \
  /nix/store/fq6mfp2mn9f9and26pb7jgp896rsm26g-python3.14-certbot-dns-google-5.4.0 \
  /nix/store/l32s5y4wrvfcybji45mxcjaxxak9ph4f-python3.14-certbot-dns-ovh-5.4.0-dist \
  /nix/store/6qrrqfmawv9nxwhkwd502n2z3lbs7qxy-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/b26a8s2ccgwgiywk8zabm8l2b4c92d4g-python3.13-snakemake-interface-storage-plugins-4.4.1-dist \
  /nix/store/ngyif62axv3z9lvaqjyl2z4sf105bqcs-python3.13-snakemake-interface-scheduler-plugins-2.0.2-dist \
  /nix/store/2vzg8cj4ws7i9v9apjm61phi91wr7r2d-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/nzqfg5f6zrf0875pvyf2dyn3pyp33rlb-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/9cxl9dvk44iphniwxqmxza4ikp5687hl-python3.13-locust-cloud-1.30.0-dist \
  /nix/store/f3anxvnbzr59g6l7zc44039205ahsign-rofimoji-6.8.0-dist \
  /nix/store/f1b979g9gf0x2r85iqj6lh2gsm32a12k-python3.14-snakemake-interface-report-plugins-1.3.0-dist \
  /nix/store/4mavqfwfpwg1a7aq4026mbradq3hrkam-python3.14-configargparse-1.7.5-dist \
  /nix/store/44mr53zcp5qij28gm5xlnp3frs3ni9q0-marge-bot-1.1.0-dist \
  /nix/store/6i802msa2i9ykmfqlwxg2y55awc80if7-python3.13-certbot-dns-google-5.4.0 \
  /nix/store/16ylwwfinfw91ghpnjs3j3981y57s0ks-python3.14-certbot-dns-ovh-5.4.0 \
  /nix/store/cswgdf5r4x2figfmhf6mfjyi82mc8anh-python3.14-certbot-dns-route53-5.4.0 \
  /nix/store/zsizmzbq1cq3vak067cdjrqc6n1l608i-python3.13-snakemake-interface-report-plugins-1.3.0 \
  /nix/store/y1vc166ja9yn8an6n2dmxaq7skwkna5g-python3.14-locust-cloud-1.30.0 \
  /nix/store/qabjin9892jk0b0a83hnh7kblmf0ax33-python3.13-snakemake-logger-plugin-rich-0.4.2-dist \
  /nix/store/7iyls7p3q4jyhwaj1v5qw2nwr3k5igm0-python3.14-snakemake-storage-plugin-xrootd-1.1.0-dist \
  /nix/store/zc52n1d93i5asd2ylw741qarc299sf52-python3.13-snakemake-interface-logger-plugins-2.1.0-dist \
  /nix/store/5xjnyzpd3fizzwr1phzpk27crkr3gp57-aider-chat-playwright-0.86.1-dist \
  /nix/store/bldh4jqcp67nd98qfdrp1l1k8gcnp3ih-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/br0kb38zphwk1y3igcddnkb964d74lps-python3.14-snakemake-interface-logger-plugins-2.1.0 \
  /nix/store/l79khgwdgc4xwnbqacz2b9d98ryqk01p-python3.13-certbot-dns-google-5.4.0-dist \
  /nix/store/rq16455fi84dj3mn5rkk8ciavidi48y5-python3.14-snakemake-interface-scheduler-plugins-2.0.2 \
  /nix/store/547lpf0q1336akiz2vl1lgqyn8ghw9xb-python3.14-certbot-dns-inwx-3.0.3 \
  /nix/store/s7npshb4q1z3v6pgyzcd4m04kdwdg40z-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/jfhmm74ri77kc1lgx4ling3cxy3mi683-python3.13-snakemake-interface-executor-plugins-9.4.0-dist \
  /nix/store/ig83r20ml73nwlvsjqq8bxjafv1qwq36-python3.14-certbot-dns-rfc2136-5.4.0 \
  /nix/store/7yfvdxililqgw7hv5fx3pjc39fk5ks6x-python3.13-certbot-dns-inwx-3.0.3-dist \
  /nix/store/k1kkba0abd0cdhazkbz52x3n0dhbm2w9-python3.14-locust-2.43.1-dist \
  /nix/store/mv462qs4qrpf4f6y9bawka8pi1wf4p66-rofimoji-6.8.0 \
  /nix/store/kcik4bks5inci6ischd576wia1dp9k4n-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/zx63r70qzka1mpp5gc404v1ar1h40bdf-python3.14-snakemake-interface-common-1.23.0-dist \
  /nix/store/ci1lb5567kfz9g02fpn57l21jmgdcr91-python3.14-mace-torch-0.3.16 \
  /nix/store/qdfvvr5l4fw5fjass97zxw0ddlik65ba-python3.13-certbot-dns-ovh-5.4.0-dist \
  /nix/store/phv9j9lav7ih2hq1lam3ywwq1dmy7hsl-aider-chat-browser-0.86.1 \
  /nix/store/cwq8sjnxsnzz3k6bzb3gf4vpj5ssxrdh-python3.14-certbot-dns-rfc2136-5.4.0-dist \
  /nix/store/pll5401719lq07i5dfg5ilpckp2s6vbw-python3.13-snakemake-storage-plugin-xrootd-1.1.0 \
  /nix/store/3218ma7gsn163785y8mp7hj70h7nygwc-python3.14-certbot-5.4.0 \
  /nix/store/4j0db521i2fj9fikk6pwc3jdxzagkxhl-python3.14-snakemake-interface-storage-plugins-4.4.1 \
  /nix/store/yrqmbsy6lg95p943mxg4l9s8dzp7xv1g-python3.14-xml2rfc-3.33.0 \
  /nix/store/ziq1sks9l7ifykxiaxd6ji79x5gghp1v-python3.14-snakemake-interface-logger-plugins-2.1.0-dist \
  /nix/store/b3rijrwy2dxmrrz2q1lgkbyvn0w03rnr-coursera-dl-0.11.5-dist \
  /nix/store/f8qinh3xz3pp2ky1b61bzzii2z6h99w3-python3.13-xml2rfc-3.33.0 \
  /nix/store/ijqvw8kl0ca7xgg4h713179wv1xyxmba-python3.13-certbot-nginx-5.4.0 \
  /nix/store/bf5sw503y20zr63ixqaijn0msyyhpim5-python3.13-certbot-5.4.0 \
  /nix/store/44ka0g64kzynzn7pq85gdid19505hg0c-python3.13-certbot-dns-ovh-5.4.0 \
  /nix/store/jaab5xhma2a4pz3iy6pkm2h45lccyfw7-aider-chat-bedrock-0.86.1-dist \
  /nix/store/jyxnl590rd6jdzrdy09in8l4psdkkl4m-python3.14-certbot-nginx-5.4.0 \
  /nix/store/ng597fjqmxhlk1xzp9vcx7jr8pnjwnky-python3.14-configargparse-1.7.5 \
  /nix/store/s9vriz6vbhjx3rfs0xn02q84x2nx13d2-python3.13-snakemake-interface-scheduler-plugins-2.0.2 \
  /nix/store/29y02n2cg2dsl1n4snf1m6dwln94bsjx-aider-chat-playwright-0.86.1 \
  /nix/store/xb2kffvlmv4pqb78bif581c7q8w3syvk-python3.14-snakemake-storage-plugin-xrootd-1.1.0 \
  /nix/store/9vfbsxqhsa9h1yswh3l3p8vsz19zg76s-python3.14-certbot-dns-google-5.4.0-dist \
  /nix/store/l6g19y2fz4iw8f3npxv06mdkpqdy9gib-python3.13-certbot-dns-inwx-3.0.3 \
  /nix/store/l3p6rg34myijba34b1v713qpxwx7fsmb-coursera-dl-0.11.5 \
  /nix/store/i8jhi3q8cgqsc4qcjd2hxm9qqn533ki9-python3.14-snakemake-interface-executor-plugins-9.4.0 \
  /nix/store/q0gcjh873lc7fd4s02g0m4nbj4il0phq-fprettify-0.3.7-dist \
  /nix/store/f26xzshx2jy8v23cyrkiclvs41inkksf-python3.14-xml2rfc-3.33.0-dist \
  /nix/store/58cv2k4ibdww3qwpcjgn8gddmy6zkwzp-python3.13-certbot-dns-rfc2136-5.4.0-dist \
  /nix/store/k82asizzb6pl48x3z8pd5iqfxzjyspf4-python3.13-certbot-5.4.0-dist \
  /nix/store/4a5sjhgdp0ndy7immgjn2swdk4n0nsab-python3.14-certbot-dns-wedos-2.4-dist \
  /nix/store/6pn5pngq6krx7xpyz3c1hiir0ll7mgf9-python3.14-certbot-dns-inwx-3.0.3-dist \
  /nix/store/yiplnss1sbggz4nki0l0hv39gr37cbqn-python3.13-configargparse-1.7.5 \
  /nix/store/dm4l950axiddg9ggs9m7h1cfmpl7cfg1-python3.14-locust-2.43.1 \
  /nix/store/brijkdbryzxcgn3d3pk7p4ppdaj04md2-python3.13-configargparse-1.7.5-dist \
  /nix/store/ffq5w8hxswjf3lps55863x9gai30pni3-python3.13-certbot-nginx-5.4.0-dist \
  /nix/store/aciwjiiqgn30nb8jqi3pk9z6r9l9yv9v-yle-dl-20260624 \
  /nix/store/a66k49m3kxdk79lqkxsidw1gxy6q5a6w-python3.14-snakemake-interface-common-1.23.0 \
  /nix/store/lcbd6fknmgbsvm88v4nbsfvc6f3z9b06-fprettify-0.3.7 \
  /nix/store/zpw7fr7xki60syb2xf19mikk3h1inydm-python3.13-snakemake-logger-plugin-rich-0.4.2 \
  /nix/store/wrgh00p3d002pxdm6fvgrhjlglb5z6bn-python3.14-snakemake-interface-storage-plugins-4.4.1-dist \
  /nix/store/mqsj59i85ysa4hsqfimhwfk8qphcqdsl-marge-bot-1.1.0 \
  /nix/store/3nlgkaw0iixsphsvf1pd93lyvmm3q0ps-python3.13-locust-2.43.1-dist \
  /nix/store/f3hspg9ks2sgq7s8zsb8fjgmr20z7q61-python3.13-snakemake-interface-storage-plugins-4.4.1 \
  /nix/store/12pnnz8606sms4xarmbzpkkcywgcldb7-python3.13-snakemake-interface-common-1.23.0-dist \
  /nix/store/4hrw2g9ql1c69azr5a20d1r83fgyhssb-python3.14-snakemake-interface-executor-plugins-9.4.0-dist \
  /nix/store/w72cmkf98xij67bpbhayhvhrwla3fggg-python3.14-certbot-nginx-5.4.0-dist \
  /nix/store/kby3yrvpi9l528hm3qfmm7p6xqlhcaqw-aider-chat-bedrock-0.86.1 \
  /nix/store/xzanqygj7gh01055yjidi2jcliyydv26-snakemake-9.23.1 \
  /nix/store/mk69s0x52mr3i7dda4ffh5bdhhjxgmp8-python3.13-locust-2.43.1 \
  /nix/store/rjv6q8rai67n9752whp73rhih0wkww0y-yle-dl-20260624-dist \
  /nix/store/wi6g89fyscjvqbndg6p9f4x5f8hkpkkb-python3.14-mace-torch-0.3.16-dist
```
---
### `x86_64-linux`
:fast_forward: 7 packages marked as broken and skipped:

- checkov
- onlykey-agent
- python313Packages.libagent
- python313Packages.trezor-agent
- python314Packages.libagent
- python314Packages.trezor-agent
- trezor-agent
:white_check_mark: 64 packages built:

- acpilight
- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- babeldoc
- certbot (python313Packages.certbot)
- certbot-full
- coursera-dl
- fprettify
- gixy
- marge-bot
- python313Packages.certbot-dns-google
- python313Packages.certbot-dns-inwx
- python313Packages.certbot-dns-ovh
- python313Packages.certbot-dns-rfc2136
- python313Packages.certbot-dns-route53
- python313Packages.certbot-dns-wedos
- python313Packages.certbot-nginx
- python313Packages.configargparse
- python313Packages.locust
- python313Packages.locust-cloud
- python313Packages.mace-torch
- snakemake (python313Packages.snakemake)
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
- xml2rfc (python313Packages.xml2rfc)
- python314Packages.certbot
- python314Packages.certbot-dns-google
- python314Packages.certbot-dns-inwx
- python314Packages.certbot-dns-ovh
- python314Packages.certbot-dns-rfc2136
- python314Packages.certbot-dns-route53
- python314Packages.certbot-dns-wedos
- python314Packages.certbot-nginx
- python314Packages.configargparse
- python314Packages.locust
- python314Packages.locust-cloud
- python314Packages.mace-torch
- python314Packages.snakemake-interface-common
- python314Packages.snakemake-interface-executor-plugins
- python314Packages.snakemake-interface-logger-plugins
- python314Packages.snakemake-interface-report-plugins
- python314Packages.snakemake-interface-scheduler-plugins
- python314Packages.snakemake-interface-storage-plugins
- python314Packages.xml2rfc
- rofi-rbw
- rofi-rbw-wayland
- rofi-rbw-x11
- rofimoji
- tests.testers.lycheeLinkCheck.network
- yle-dl

---
### `aarch64-linux`
:fast_forward: 7 packages marked as broken and skipped:

- checkov
- onlykey-agent
- python313Packages.libagent
- python313Packages.trezor-agent
- python314Packages.libagent
- python314Packages.trezor-agent
- trezor-agent
:x: 1 package failed to build:

- tests.testers.lycheeLinkCheck.network
:white_check_mark: 62 packages built:

- acpilight
- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- certbot (python313Packages.certbot)
- certbot-full
- coursera-dl
- fprettify
- gixy
- marge-bot
- python313Packages.certbot-dns-google
- python313Packages.certbot-dns-inwx
- python313Packages.certbot-dns-ovh
- python313Packages.certbot-dns-rfc2136
- python313Packages.certbot-dns-route53
- python313Packages.certbot-dns-wedos
- python313Packages.certbot-nginx
- python313Packages.configargparse
- python313Packages.locust
- python313Packages.locust-cloud
- python313Packages.mace-torch
- snakemake (python313Packages.snakemake)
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
- xml2rfc (python313Packages.xml2rfc)
- python314Packages.certbot
- python314Packages.certbot-dns-google
- python314Packages.certbot-dns-inwx
- python314Packages.certbot-dns-ovh
- python314Packages.certbot-dns-rfc2136
- python314Packages.certbot-dns-route53
- python314Packages.certbot-dns-wedos
- python314Packages.certbot-nginx
- python314Packages.configargparse
- python314Packages.locust
- python314Packages.locust-cloud
- python314Packages.mace-torch
- python314Packages.snakemake-interface-common
- python314Packages.snakemake-interface-executor-plugins
- python314Packages.snakemake-interface-logger-plugins
- python314Packages.snakemake-interface-report-plugins
- python314Packages.snakemake-interface-scheduler-plugins
- python314Packages.snakemake-interface-storage-plugins
- python314Packages.xml2rfc
- rofi-rbw
- rofi-rbw-wayland
- rofi-rbw-x11
- rofimoji
- yle-dl

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 7 packages marked as broken and skipped:

- checkov
- onlykey-agent
- python313Packages.libagent
- python313Packages.trezor-agent
- python314Packages.libagent
- python314Packages.trezor-agent
- trezor-agent
:white_check_mark: 57 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-playwright
- certbot (python313Packages.certbot)
- certbot-full
- coursera-dl
- fprettify
- gixy
- marge-bot
- python313Packages.certbot-dns-google
- python313Packages.certbot-dns-inwx
- python313Packages.certbot-dns-ovh
- python313Packages.certbot-dns-rfc2136
- python313Packages.certbot-dns-route53
- python313Packages.certbot-dns-wedos
- python313Packages.certbot-nginx
- python313Packages.configargparse
- python313Packages.locust
- python313Packages.locust-cloud
- python313Packages.mace-torch
- snakemake (python313Packages.snakemake)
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
- xml2rfc (python313Packages.xml2rfc)
- python314Packages.certbot
- python314Packages.certbot-dns-google
- python314Packages.certbot-dns-inwx
- python314Packages.certbot-dns-ovh
- python314Packages.certbot-dns-rfc2136
- python314Packages.certbot-dns-route53
- python314Packages.certbot-dns-wedos
- python314Packages.certbot-nginx
- python314Packages.configargparse
- python314Packages.locust
- python314Packages.locust-cloud
- python314Packages.mace-torch
- python314Packages.snakemake-interface-common
- python314Packages.snakemake-interface-executor-plugins
- python314Packages.snakemake-interface-logger-plugins
- python314Packages.snakemake-interface-report-plugins
- python314Packages.snakemake-interface-scheduler-plugins
- python314Packages.snakemake-interface-storage-plugins
- python314Packages.snakemake-storage-plugin-xrootd
- python314Packages.xml2rfc
- rofimoji
- yle-dl
