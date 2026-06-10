From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apacheHttpd: 2.4.67 -> 2.4.68
Date: Wed, 10 Jun 2026 05:06:46 +0000
Message-ID: <530173.c4666748815@nixpkgs.nixlore.dev>
In-Reply-To: <530173@nixpkgs.nixlore.dev>
References: <530173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530173#issuecomment-4666748815
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 530173`
Commit: [`8bae9e015bc75289968a93d039efd5099a214240`](https://github.com/NixOS/nixpkgs/commit/8bae9e015bc75289968a93d039efd5099a214240) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8bae9e015bc75289968a93d039efd5099a214240..pull/530173/head))
Merge: [`8ca8835ca8a3a864d6298dd2a5530cd671d5e342`](https://github.com/NixOS/nixpkgs/commit/8ca8835ca8a3a864d6298dd2a5530cd671d5e342)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27252809129

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-530173-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4frm0bxxg3h62dx0dr35v9h72g0qm9cs-apache-httpd-2.4.68 \
  /nix/store/h8y983wbx4zayv7d8axi5qbdcwfkxdq2-apache-httpd-2.4.68-dev \
  /nix/store/zf53wy2r071r7h9z7kvadnhjqn8mdcnk-apache-httpd-2.4.68-doc \
  /nix/store/ywryzpgnw4j1rb27kz4g76lygqqr0pd7-apache-httpd-2.4.68-man \
  /nix/store/xd2v6a8c07b25cwqgchw9a1iw3h22x6a-mod_auth_mellon-0.19.1 \
  /nix/store/0zpi9bwqizisl34a1b27nr1qsfm4q312-mod_ca-0.2.3 \
  /nix/store/j2bmh4m8cnlld1mcp0di58gjyqz6hsq1-mod_crl-0.2.4 \
  /nix/store/bs41yzg18ih3ywflzqql6w14zrwcf3di-mod_cspnonce-1.4 \
  /nix/store/nl4fmxzm3izg1rjzja9hma0201ybaa47-mod_csr-0.2.4 \
  /nix/store/g17i9gxv2miikd63rs2jvn84ffsjwz0d-mod_dnssd-0.6 \
  /nix/store/whdijm4dl4p2axns1j5xprasb1agmymb-mod_fastcgi-2.4.7.1 \
  /nix/store/g28rz7cjyqshpgzshv4nkm9kfxqi8851-mod_itk-2.4.7-04 \
  /nix/store/0yvrwxp17m0wxg7kx9jkjl0rllahrj3h-mod_jk-1.2.50 \
  /nix/store/hfxh890c763919npm0q4spshgiaj7vp1-mod_mbtiles-unstable-2022-05-25 \
  /nix/store/wa1aaqa56qw3sz6mjppsys24jq197hw9-mod_ocsp-0.2.3 \
  /nix/store/fznknhwchv7fbc4fjqxlayg5p00j9zhb-mod_perl-2.0.13 \
  /nix/store/9yp2x2k9plj79dryli6vskhdxpck3irc-mod_pkcs12-0.2.3 \
  /nix/store/aj5qf4d2dknr91cps1zy2r7ksfyyl9qy-mod_python-3.5.0.7 \
  /nix/store/r0icc27d489gzsfb9xh6a9dnbnwmx0rf-mod_scep-0.2.4 \
  /nix/store/dsviw8qfc15zvwsq6frpq3c5xj3g6m8c-mod_spkac-0.2.3 \
  /nix/store/crs56xj604l4fpq1vq7x17c2njyj68fh-mod_tile-0.8.1 \
  /nix/store/s5l14xp3a4r10ww5ixamqfb8bs22k1f8-mod_timestamp-0.2.3 \
  /nix/store/ha5d00qlypvxdwr4fb87a1dn78dyvhzz-mod_wsgi-5.0.2 \
  /nix/store/r48gncfdah8cf00s4li650j340bny7hq-subversion-1.14.5 \
  /nix/store/srwfijyxpyb6g31nnn0r3y82f1zpmv4n-subversion-1.14.5-dev \
  /nix/store/8jn9415a29knprsk1ndrr1krdzf2h4pc-subversion-1.14.5-man \
  /nix/store/vk5h2zj9pbzmna1wmxs74n5y150464fa-cinnamon-gsettings-overrides \
  /nix/store/nmiir6f3hg0j5b8xjyvzi8fjqb1cyckr-code-nautilus-0-unstable-2024-09-11 \
  /nix/store/whf3vrm7h2vzw67sr6pakvkdcf0db48z-Collision-3.14.0 \
  /nix/store/vkmmg7q5z34g1jw447p98g6kg4j51ply-dropbox-cli-2024.04.17 \
  /nix/store/9x8ran3c7nrlbx0n2z302cn3v4knz78k-dropbox-cli-2024.04.17-nautilusExtension \
  /nix/store/9sz4qj6hdm6l44sppy29dv6xl9hhqz6c-eiciel-0.10.1 \
  /nix/store/nn3ls9h9rjr2ncmxqwxakx3lg72g9ld1-eiciel-0.10.1-nautilusExtension \
  /nix/store/i8dlkzlv9r402rljwx9nhmqx1lp4wkjl-file-roller-44.6 \
  /nix/store/85r7g5kiq2fw2g8x0xc2hphgdw3zggk2-gnome-control-center-50.1 \
  /nix/store/a3kcl5w8cg4452hi4vxyincjp41w3d9q-gnome-control-center-50.1-debug \
  /nix/store/sh7wkslhnmd8h61am2iqh2rpx7qk9cfa-gnome-terminal-3.60.0 \
  /nix/store/5z89dlc5yrc06952bdvi81h99shgcms7-gnome-user-share-48.2 \
  /nix/store/jskwdd2brmvmcniadj3ywki69z6cjw0l-gnome-shell-extension-desktop-icons-ng-ding-84 \
  /nix/store/a9nci5iviy1i1xcs6as4g59gjx5bgmi9-gnome-shell-extension-gtk4-desktop-icons-ng-ding-136 \
  /nix/store/1csqz6ypshlqqv688md2yp8q59d4bz75-insync-nautilus-3.9.5.60024 \
  /nix/store/zny3y4hvqr83mi4cgwjbxdmqkjnb508l-mapcache-1.16.0 \
  /nix/store/h3jac1hcnavg3lijykgv6mmvw1h3gjby-mate-user-share-1.28.0 \
  /nix/store/b8v7v2agmlvj3zlli17x8sbkkia4425n-modsecurity-2.9.12 \
  /nix/store/ypwr2dmhm3ny998ikf811y3g2qhmc2mc-modsecurity-2.9.12-nginx \
  /nix/store/wv3xx388qz1qnp7ykn6n978yq8hx7fq3-python3.13-nautilus-open-any-terminal-0.8.1 \
  /nix/store/i023acs2s1gixzghdh3rpsfx7kw58l75-python3.13-nautilus-open-any-terminal-0.8.1-dist \
  /nix/store/j6ic58dvas16y6d9hvp4n7hydccbaypg-nautilus-open-in-blackbox-0.1.1 \
  /nix/store/bbxnmn4fjxsy4gya9p51axa8fjvsy928-nautilus-python-4.1.0 \
  /nix/store/b1cwgadq0rcp6blvcmfm0vnpq1zanqvs-nautilus-python-4.1.0-dev \
  /nix/store/zp838drcm3ck5lan9321w2nl2zvsaxxq-nautilus-python-4.1.0-devdoc \
  /nix/store/zcry8yhkl0dc8mz72rwvfwa18lr6zlb3-nautilus-python-4.1.0-doc \
  /nix/store/2y5bni9a6bbr9lm9baxqn1c6w7jylkh6-nautilus-50.1 \
  /nix/store/jqhw8srrrijfkyqj4002sdhyf00mlmx8-nautilus-50.1-dev \
  /nix/store/3zcp7f2b4c6s959wg4ivyz5i1x5k99gd-nautilus-50.1-devdoc \
  /nix/store/zqp6bzsbdj22z9vn5sxs1k00cw28j8vn-nemo-fileroller-6.6.0 \
  /nix/store/cx1xypc4w667fac470s5m0q89ishfa99-nemo-with-extensions-6.6.4 \
  /nix/store/fni4lp087jgw04xpv6ac599ba289y7b2-file-roller-contract-0-unstable-2021-02-22 \
  /nix/store/jl5rrgqqmd3nb4jnzddmq40bzsf48hsm-papers-50.0 \
  /nix/store/49s9v1ixybjga78lk4xdn2a6zwwlydf3-papers-50.0-dev \
  /nix/store/awsjqbnv0nl7cwn5vwj84xbjfybbvg9y-papers-50.0-devdoc \
  /nix/store/i9bpq8dy6qyixwkhxpk0h6dd1qi3j3bi-perl5.42.0-GoferTransport-http-1.017 \
  /nix/store/zvvmmn69hdnf75qgmyhk5ln331nnkxy3-perl5.42.0-GoferTransport-http-1.017-devdoc \
  /nix/store/lb7022qbj5x1i5n5qkyb9rbvmj1bx8gy-perl5.42.0-libapreq2-2.17 \
  /nix/store/iw9rln41y86c0r8av2k4ccdz10anc1vf-perl5.42.0-mod_perl-2.0.13 \
  /nix/store/a0hz3i36i7nd2cpzic5wym9nf09i3jw5-perl5.42.0-mod_perl-2.0.13-devdoc \
  /nix/store/g1hfmfrz2jmfq1kqqj17sz5av4rv1m89-phosh-mobile-settings-0.54.0 \
  /nix/store/b2pkhq6gfccphrzpapfhx77ql7mcqwpc-phosh-0.54.0 \
  /nix/store/s5bw9ag8frwp1j3kkqjrl43838hzf6d5-themechanger-0.12.1 \
  /nix/store/i0cwfspyyrz8632mkxgqh8m89cx6r3v8-xsecurelock-1.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-530173-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7hn9n69w6dn57yrhz7mbqgrz60jpbl2s-apache-httpd-2.4.68 \
  /nix/store/gprkz6i7ajiy3dlzk4i0kg2s8gmj8n0a-apache-httpd-2.4.68-dev \
  /nix/store/rz9bslk5cm51qpbi1yl7rq0wdymrd545-apache-httpd-2.4.68-doc \
  /nix/store/88h6javyz4zvlk0nk07fl4xz6hyvrb18-apache-httpd-2.4.68-man \
  /nix/store/vwy4jv8r3jam5p07f9gz61wlv6kbyssj-mod_auth_mellon-0.19.1 \
  /nix/store/8m1xkws70scp2201f3kj25qhb1lf6mgh-mod_ca-0.2.3 \
  /nix/store/qi7zam7588f6in1pzf5yanjzxgy5iyzn-mod_crl-0.2.4 \
  /nix/store/20z2kncqb0z2wr58dd1pfbyh3nxh0hpv-mod_cspnonce-1.4 \
  /nix/store/axfi86z3vrazm6gqly6xq8f4rhl8x8gd-mod_csr-0.2.4 \
  /nix/store/4wp47d3ql8qmvnygn099cfssr2q9n23k-mod_dnssd-0.6 \
  /nix/store/024j8s0nmmq8dl4ydr9nfvqfx76dphry-mod_fastcgi-2.4.7.1 \
  /nix/store/d0hsymyadhbncpzvjpdcd2knljafqrpa-mod_itk-2.4.7-04 \
  /nix/store/v1223arrhkmx8rh57bp18rnsyhv4z1c1-mod_jk-1.2.50 \
  /nix/store/kswkppr70kh72m360mgbzlrfw3ks6ic4-mod_mbtiles-unstable-2022-05-25 \
  /nix/store/v1h51paz2xwjrqkmn3wm35dkr2mw6w60-mod_ocsp-0.2.3 \
  /nix/store/k4m2nd57zg4fxvql1vfjygfp1lh33cnn-mod_perl-2.0.13 \
  /nix/store/4rli667m3fzixa98airma1ygnvqsnrkl-mod_pkcs12-0.2.3 \
  /nix/store/6br5igf3vq654i78qavddd068rskfhj3-mod_python-3.5.0.7 \
  /nix/store/19pb16lazq3293lknk0vslydflishr5g-mod_scep-0.2.4 \
  /nix/store/f7sfav8qw7syd9dsi47f77zbq433sqby-mod_spkac-0.2.3 \
  /nix/store/gfm80awg96ix9a3yfg8wbk06sw95bkrs-mod_tile-0.8.1 \
  /nix/store/whga59sjjhysxfwkhfypl62jb2430w12-mod_timestamp-0.2.3 \
  /nix/store/bphfwp0czh0w2ifa006pkz98pm6fxw7f-mod_wsgi-5.0.2 \
  /nix/store/v6j66y03l9j6zwvn5lywxy9m2899qh4w-subversion-1.14.5 \
  /nix/store/wx9h6rmd69hl6jxyrwjzm02q97wywizk-subversion-1.14.5-dev \
  /nix/store/76abahxqqkjkfikyk9fwbw2a7p1skj7y-subversion-1.14.5-man \
  /nix/store/pd5skl1c09y9jdv3gfrj1li7mkl1y5bh-cinnamon-gsettings-overrides \
  /nix/store/0dpyjkqsibg6q391i5bzva5v6jh60aqv-code-nautilus-0-unstable-2024-09-11 \
  /nix/store/922mgxss8iv7sfavwxa222r770djdfa6-Collision-3.14.0 \
  /nix/store/nbf5sh4lh83r8i6cf1zkqa3lgimckrdk-eiciel-0.10.1 \
  /nix/store/9k73c7z98v7fn45hi08ga5q7gm9j5a1w-eiciel-0.10.1-nautilusExtension \
  /nix/store/spjxz2vamcp1hiqssqij2jj14b43dbpj-file-roller-44.6 \
  /nix/store/wqj8nqv408gppmxjzsjcdwisgz6dnwz0-gnome-control-center-50.1 \
  /nix/store/spi7vb73908g2qyssz980m4dndrlphfa-gnome-control-center-50.1-debug \
  /nix/store/2azrpimj445jx4gn71hm6niysyqpkv8p-gnome-terminal-3.60.0 \
  /nix/store/c0ajj88k7mgxwia7wg3fdzkw20kgy3dx-gnome-user-share-48.2 \
  /nix/store/cn6z6qkgjs5mdvl43ci3zhwmaz1k64ym-gnome-shell-extension-desktop-icons-ng-ding-84 \
  /nix/store/5wzl7ad6514l48w355ydqd4gdrwxb871-gnome-shell-extension-gtk4-desktop-icons-ng-ding-136 \
  /nix/store/qw24m98a8yw3g3ii1by6vjvp6kwc6hlg-haxe-4.3.7 \
  /nix/store/37qaydhj0n1wb0qai86b4y8vqd13a8ip-format-3.5.0 \
  /nix/store/nkz3rysbcxmfq9m6xsbz4827k27kl2w4-heaps-1.9.1 \
  /nix/store/ikm2wfmkjja3xx3f8flr276rs8kl2n5l-hlopenal-1.5.0 \
  /nix/store/v9xjzjwwx4x411sb3j71zhm53gqz2aan-hlsdl-1.10.0 \
  /nix/store/0wa92179d1xbx4ha03r8w12w6h7ff6wn-hxcs-3.4.0 \
  /nix/store/ldfgqwkyrj7725n03s60k3vjc3g11zbv-hxjava-3.2.0 \
  /nix/store/z1ai8x6lvk74v0fv20mjyndcxq2a7j93-hxnodejs-4.0.9 \
  /nix/store/4aqn6hzwrv60p84pgy7cbn22jvy2d9gc-hxcpp-4.1.15 \
  /nix/store/84a5cwdqyll6kjr0bkm204q976a1rsil-mapcache-1.16.0 \
  /nix/store/r4zn7bzkpcjm0sbjm30mdydsdjr7qsjy-mate-user-share-1.28.0 \
  /nix/store/ni1zyh4l41fy9c34h935rhzj6hjn2405-modsecurity-2.9.12 \
  /nix/store/1lfgk8p3fs52k6g0l77s0853d72q8fhz-modsecurity-2.9.12-nginx \
  /nix/store/i5dcgxz5bfwbj9x01scy58r3pk9z50vd-nautilus-50.1 \
  /nix/store/qcima5h25i1g5w065svc6466cayypcf8-python3.13-nautilus-open-any-terminal-0.8.1 \
  /nix/store/jl7y738hj75gw9pmb8ivwqc2qrqdjvqj-python3.13-nautilus-open-any-terminal-0.8.1-dist \
  /nix/store/xnpily0yn6pp12fh6yzrlg891rbdz4g7-nautilus-open-in-blackbox-0.1.1 \
  /nix/store/wghzs7h69gs2i5ibv06bgl8qp7lb0bna-nautilus-python-4.1.0 \
  /nix/store/2slj3szg6wxp04265fl4xbiinfqm2rrl-nautilus-python-4.1.0-dev \
  /nix/store/08p6qddcq2ms1l3la8qvwbvii1yd8151-nautilus-python-4.1.0-devdoc \
  /nix/store/47bjihni5y2hcmcc745a0z6rdx78lv8p-nautilus-python-4.1.0-doc \
  /nix/store/m2f7ygc97ky1mivaay6g9sqc1h0g688j-nautilus-50.1-dev \
  /nix/store/hipdm1a95w1c4njrsncpmi0v1m0n80fj-nautilus-50.1-devdoc \
  /nix/store/b7lylz6h12m7d4n68kl7irgj9mpy5mk2-neko-2.4.1 \
  /nix/store/8hhrwdwvfbp84f6xp3dznxwn1qrr1aym-nemo-fileroller-6.6.0 \
  /nix/store/lm0i91imkvny7vsmg7jpxyvyhjmgdn72-nemo-with-extensions-6.6.4 \
  /nix/store/mpvz05wx8723dg6cilr1md2zg1cff2jb-file-roller-contract-0-unstable-2021-02-22 \
  /nix/store/hz858hzq3gjm2kh5vklyl51qpvlc2p3i-papers-50.0 \
  /nix/store/jwxhf8pamc0j0c3d5ak7ljdwxh200s0a-papers-50.0-dev \
  /nix/store/d7w4w5285k6nk50l9p93s0pays92slv9-papers-50.0-devdoc \
  /nix/store/p2ir6cc4xi7mhhy9s3w9h592kg697s2p-perl5.42.0-GoferTransport-http-1.017 \
  /nix/store/zmykbbpiw0q3whb9zxgv9vzg63204ha8-perl5.42.0-GoferTransport-http-1.017-devdoc \
  /nix/store/1m87i7qh4lpix4851sva75jpkxb06yv2-perl5.42.0-libapreq2-2.17 \
  /nix/store/0p0hl6i616swggd6dm6liikk2v11drfm-perl5.42.0-mod_perl-2.0.13 \
  /nix/store/7nn7zg1bjwkvmify22zzicd5xss7dxdq-perl5.42.0-mod_perl-2.0.13-devdoc \
  /nix/store/0y4yi6rqy9bi9f218wx83c3f1vfrydx4-phosh-0.54.0 \
  /nix/store/161n0w5sgvxvaxmq7a69rly29h4q4p93-phosh-mobile-settings-0.54.0 \
  /nix/store/w0apghxcb0mvk2n3iix2lx9icis8mcdf-themechanger-0.12.1 \
  /nix/store/36azrk1hg1ipnvxyzyy35l0vc4hwk2i6-xsecurelock-1.9.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-530173-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/f4lsn0sdc3p4cka6qhn3lqxx5s832ig5-apache-httpd-2.4.68 \
  /nix/store/sb70w2ccz0wdy7grn6pdjr7ciha5my0q-apache-httpd-2.4.68-dev \
  /nix/store/v1ns514kvyz53w0p972p5wv5i0bnizds-apache-httpd-2.4.68-doc \
  /nix/store/9p1sg9pd6hnicyclkbg6ap9ymgiyjc5p-apache-httpd-2.4.68-man \
  /nix/store/r61966ik0z6wlsw2zm085v78dhw43fmm-mod_ca-0.2.3 \
  /nix/store/d8767w4vgvjnd988344f1gzc51wwwpsy-mod_crl-0.2.4 \
  /nix/store/s9gqjzrw2lizqj9qh5k08zyg0yiaszar-mod_cspnonce-1.4 \
  /nix/store/p704yc407aciln1ahvpvy6hvaig2xbq5-mod_csr-0.2.4 \
  /nix/store/ipk2lqzr589r4m8bsqxkr5da9i03crrv-mod_itk-2.4.7-04 \
  /nix/store/65gja9g475lvb8j526bqwqdpbz46bwlx-mod_jk-1.2.50 \
  /nix/store/wx935lg7y64s8qsfbyg6hiiisdi112s9-mod_mbtiles-unstable-2022-05-25 \
  /nix/store/9ai2x2zrs052gjbbja67bsnz47q9rgfn-mod_ocsp-0.2.3 \
  /nix/store/il9w33frjv0v739ilj5215x2b9qx6ac6-mod_perl-2.0.13 \
  /nix/store/cby75bzzr891xbs1z4303rm9div98y1v-mod_pkcs12-0.2.3 \
  /nix/store/yn1bn0cbkbkbqk8inx4x47r3kd6gr1ch-mod_scep-0.2.4 \
  /nix/store/i1ysd4nk7hxxiw3qq93mzr1rv4c5v15j-mod_spkac-0.2.3 \
  /nix/store/868gcgcm6bn47s1kc6wmb7qx230hpcg1-mod_timestamp-0.2.3 \
  /nix/store/3b35bli6nwrwhrdm3l5vywys3c1rxs38-mod_wsgi-5.0.2 \
  /nix/store/0kqa15zmp0r6c5v9llp9fc038p8rgri9-subversion-1.14.5 \
  /nix/store/n1zj7vxqmg4blsk1bcc6s5vz9nqzm8zk-subversion-1.14.5-dev \
  /nix/store/cym1jszfc92qk7a8q1cxmnykz2759qka-subversion-1.14.5-man \
  /nix/store/ja9b26s95lfx6yj75fs1dvhlkg70dhf1-haxe-4.3.7 \
  /nix/store/hiv8p7s88qnpmi6qjrdly6wp6fyfv2b3-format-3.5.0 \
  /nix/store/jm82q1d84h0wg67z2arg5kp4zykqk8rr-heaps-1.9.1 \
  /nix/store/ax2dv9kxrqzcxcshwzbhh9w8xqnfqzym-hlopenal-1.5.0 \
  /nix/store/4zmf4p1bi52ign7v7yxn8vrpjz55zzvq-hlsdl-1.10.0 \
  /nix/store/6r323d6vn28h2ic5x6d6i4786b2amxac-hxcs-3.4.0 \
  /nix/store/j1was53c2qrg10k89ac0jywmsbj8p7hm-hxjava-3.2.0 \
  /nix/store/72c57dhgv5iqagkai8yfm41f0b1087b2-hxnodejs-4.0.9 \
  /nix/store/5yh2wd6a3cv1gm38y3k7aq99s1i79574-hxcpp-4.1.15 \
  /nix/store/h36xqzy4rf3n6vnkqsi4yh4zrsg3cl4i-modsecurity-2.9.12 \
  /nix/store/372ka66rri36s5d3czrgm56jh6pslaff-modsecurity-2.9.12-nginx \
  /nix/store/pdf5dcfy1rxvyw6s2k60sx4fnqxvrbj0-neko-2.4.1 \
  /nix/store/v5llpglnmxf8s5xk4vmcj4pd4nch3w6f-perl5.42.0-libapreq2-2.17
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-530173-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/439wd6rdiiy7bwhkfaai9b9jfs0ywy81-apache-httpd-2.4.68 \
  /nix/store/ss4sxxmm336pl3zskqjk3nc4a2fyabsv-apache-httpd-2.4.68-dev \
  /nix/store/23pf3vd9x1q15sv21iq7vm5i9cgsphiw-apache-httpd-2.4.68-doc \
  /nix/store/r96ih4brji0m130ci15g1876rjjfli98-apache-httpd-2.4.68-man \
  /nix/store/6hrl0pyr7y56iv61ndqx8jacs408xing-mod_ca-0.2.3 \
  /nix/store/h857qxhma9v4mpcyfa0njvwb3jkl3ciq-mod_crl-0.2.4 \
  /nix/store/bjicksjpp7fnr636ms47j7ixr07p4skh-mod_cspnonce-1.4 \
  /nix/store/kkj94g82360fdz7i8b7dssavhwi9imav-mod_csr-0.2.4 \
  /nix/store/lz721sxzaba96frwac5krqysvhwrwiql-mod_itk-2.4.7-04 \
  /nix/store/hglnvzr5r1v84vz5jy61cxdi0xm08md5-mod_jk-1.2.50 \
  /nix/store/mmzysx76m5043y72jq0l2jq4d1h3nrci-mod_mbtiles-unstable-2022-05-25 \
  /nix/store/xv13zclz2wq3517sjhlawnizb79fkqxa-mod_ocsp-0.2.3 \
  /nix/store/4fkdvjjnspr38qq3sprnd62d52w38xig-mod_perl-2.0.13 \
  /nix/store/xzdiznsijfxrakxfqk75n4flsxixq98z-mod_pkcs12-0.2.3 \
  /nix/store/ppxmrnm95byalm48i4rwxjdnil3wqp9l-mod_scep-0.2.4 \
  /nix/store/cwqn0fagfs4y06zp8vh9hsr1725x4f62-mod_spkac-0.2.3 \
  /nix/store/9l94465shvpx4ks4f0xghphz9fl2skpd-mod_timestamp-0.2.3 \
  /nix/store/l657b83wrnm4fqcmgjq05lbq4qpr5f3x-mod_wsgi-5.0.2 \
  /nix/store/akrx4lkgfnqcw9p7qr71fihsdk33hjpd-subversion-1.14.5 \
  /nix/store/ipcdbvn4xb5j7mlcaf17fia37zphk8mc-subversion-1.14.5-dev \
  /nix/store/7iavgxp007qb1pzbr81xjbd0v5spdc8a-subversion-1.14.5-man \
  /nix/store/5x5dddkdy4cv8ypm0nd6w1a73gwpr5j7-haxe-4.3.7 \
  /nix/store/2aa1zqbx6bp1nmwvgxz1dz1ba0m6gpx8-format-3.5.0 \
  /nix/store/g7izqa9qnrpyy0k20xbd6ar8ia5g0lwl-heaps-1.9.1 \
  /nix/store/s7sj0fc46alac019s1w3ng877pzlnbm8-hlopenal-1.5.0 \
  /nix/store/5rf0yzizza7xldabvcw0y6j20k05dfhn-hlsdl-1.10.0 \
  /nix/store/xv449291jhrbjdhih82r8xrnvy75v78v-hxcs-3.4.0 \
  /nix/store/i9ls4a3ixmyjq8mhdh78gam3z88yw8l8-hxjava-3.2.0 \
  /nix/store/k53wz4mg1bjk39d2rmhsfk9fz7b781v4-hxnodejs-4.0.9 \
  /nix/store/vv2zcc1zlwdi5hcs6axqbqs1q859my2j-hxcpp-4.1.15 \
  /nix/store/z6jic3nccm6arbs29ligqncj98n8d3lh-mapcache-1.16.0 \
  /nix/store/jg837yx03djvjqy4sn3gjix7zbaj2j97-modsecurity-2.9.12 \
  /nix/store/bsi12jpnhncidy6rf07hzd3gvykwlc55-modsecurity-2.9.12-nginx \
  /nix/store/sxqybqw911hgjd40fknpm1n6k6rjsl58-neko-2.4.1 \
  /nix/store/djzk52y01xpgvg4p2ng9qnfbbarjbzf5-perl5.42.0-libapreq2-2.17
```
---
### `x86_64-linux`

  :x: 10 packages failed to build:

- haxe (haxe_4_3)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- neko

  :white_check_mark: 51 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd, apacheHttpdPackages_2_4.apacheHttpd, apacheHttpd_2_4)
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- apacheHttpdPackages.mod_ca (apacheHttpdPackages_2_4.mod_ca)
- apacheHttpdPackages.mod_crl (apacheHttpdPackages_2_4.mod_crl)
- apacheHttpdPackages.mod_cspnonce (apacheHttpdPackages_2_4.mod_cspnonce)
- apacheHttpdPackages.mod_csr (apacheHttpdPackages_2_4.mod_csr)
- apacheHttpdPackages.mod_dnssd (apacheHttpdPackages_2_4.mod_dnssd)
- apacheHttpdPackages.mod_fastcgi (apacheHttpdPackages_2_4.mod_fastcgi)
- apacheHttpdPackages.mod_itk (apacheHttpdPackages_2_4.mod_itk)
- apacheHttpdPackages.mod_jk (apacheHttpdPackages_2_4.mod_jk)
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- apacheHttpdPackages.mod_ocsp (apacheHttpdPackages_2_4.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- apacheHttpdPackages.mod_pkcs12 (apacheHttpdPackages_2_4.mod_pkcs12)
- apacheHttpdPackages.mod_python (apacheHttpdPackages_2_4.mod_python)
- apacheHttpdPackages.mod_scep (apacheHttpdPackages_2_4.mod_scep)
- apacheHttpdPackages.mod_spkac (apacheHttpdPackages_2_4.mod_spkac)
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- cinnamon-gsettings-overrides
- code-nautilus
- collision
- dropbox-cli
- eiciel
- file-roller
- gnome-control-center
- gnome-terminal
- gnome-user-share
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- insync-nautilus
- mapcache
- mate-user-share
- modsecurity_standalone
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- nemo-fileroller
- nemo-with-extensions
- pantheon.file-roller-contract
- papers
- perlPackages.GoferTransporthttp (perl5Packages.GoferTransporthttp)
- perlPackages.libapreq2 (perl5Packages.libapreq2)
- perlPackages.mod_perl2 (perl5Packages.mod_perl2)
- phosh
- phosh-mobile-settings
- themechanger
- xsecurelock

---

neko
<pre>[ 75%] Linking C shared module ../../bin/std.ndll
[ 76%] Linking C shared module ../../bin/mod_tora2.ndll
[ 76%] Built target std.ndll
[ 77%] Generating bin/nekoc.n, bin/nekoml.n
[ 78%] Generating bin/nekoc.n, bin/nekoml.n
[ 80%] Generating bin/nekoc.n, bin/nekoml.n
[ 81%] Generating bin/nekoboot.n
Uncaught exception - load.c(181) : Module not found : /build/source/build/bin/nekoc.n
make[2]: *** [CMakeFiles/nekoc.dir/build.make:86: bin/nekoboot.n] Error 1
make[1]: *** [CMakeFiles/Makefile2:496: CMakeFiles/nekoc.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 82%] Generating bin/nekoboot.n
[ 83%] Generating bin/test.n
[ 84%] Generating nekoml.c
[ 84%] Built target test.n
[ 85%] Building C object CMakeFiles/nekoml.dir/nekoml.c.o
[ 85%] Built target mod_tora2.ndll
[ 87%] Linking C executable bin/nekoml
[ 87%] Built target nekoml
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-linux`

  :white_check_mark: 59 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd, apacheHttpdPackages_2_4.apacheHttpd, apacheHttpd_2_4)
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- apacheHttpdPackages.mod_ca (apacheHttpdPackages_2_4.mod_ca)
- apacheHttpdPackages.mod_crl (apacheHttpdPackages_2_4.mod_crl)
- apacheHttpdPackages.mod_cspnonce (apacheHttpdPackages_2_4.mod_cspnonce)
- apacheHttpdPackages.mod_csr (apacheHttpdPackages_2_4.mod_csr)
- apacheHttpdPackages.mod_dnssd (apacheHttpdPackages_2_4.mod_dnssd)
- apacheHttpdPackages.mod_fastcgi (apacheHttpdPackages_2_4.mod_fastcgi)
- apacheHttpdPackages.mod_itk (apacheHttpdPackages_2_4.mod_itk)
- apacheHttpdPackages.mod_jk (apacheHttpdPackages_2_4.mod_jk)
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- apacheHttpdPackages.mod_ocsp (apacheHttpdPackages_2_4.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- apacheHttpdPackages.mod_pkcs12 (apacheHttpdPackages_2_4.mod_pkcs12)
- apacheHttpdPackages.mod_python (apacheHttpdPackages_2_4.mod_python)
- apacheHttpdPackages.mod_scep (apacheHttpdPackages_2_4.mod_scep)
- apacheHttpdPackages.mod_spkac (apacheHttpdPackages_2_4.mod_spkac)
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- cinnamon-gsettings-overrides
- code-nautilus
- collision
- eiciel
- file-roller
- gnome-control-center
- gnome-terminal
- gnome-user-share
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- haxe (haxe_4_3)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- mapcache
- mate-user-share
- modsecurity_standalone
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- neko
- nemo-fileroller
- nemo-with-extensions
- pantheon.file-roller-contract
- papers
- perlPackages.GoferTransporthttp (perl5Packages.GoferTransporthttp)
- perlPackages.libapreq2 (perl5Packages.libapreq2)
- perlPackages.mod_perl2 (perl5Packages.mod_perl2)
- phosh
- phosh-mobile-settings
- themechanger
- xsecurelock

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- perlPackages.GoferTransporthttp (perl5Packages.GoferTransporthttp)
- perlPackages.mod_perl2 (perl5Packages.mod_perl2)

  :white_check_mark: 28 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd, apacheHttpdPackages_2_4.apacheHttpd, apacheHttpd_2_4)
- apacheHttpdPackages.mod_ca (apacheHttpdPackages_2_4.mod_ca)
- apacheHttpdPackages.mod_crl (apacheHttpdPackages_2_4.mod_crl)
- apacheHttpdPackages.mod_cspnonce (apacheHttpdPackages_2_4.mod_cspnonce)
- apacheHttpdPackages.mod_csr (apacheHttpdPackages_2_4.mod_csr)
- apacheHttpdPackages.mod_itk (apacheHttpdPackages_2_4.mod_itk)
- apacheHttpdPackages.mod_jk (apacheHttpdPackages_2_4.mod_jk)
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- apacheHttpdPackages.mod_ocsp (apacheHttpdPackages_2_4.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- apacheHttpdPackages.mod_pkcs12 (apacheHttpdPackages_2_4.mod_pkcs12)
- apacheHttpdPackages.mod_scep (apacheHttpdPackages_2_4.mod_scep)
- apacheHttpdPackages.mod_spkac (apacheHttpdPackages_2_4.mod_spkac)
- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- haxe (haxe_4_3)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- modsecurity_standalone
- neko
- perlPackages.libapreq2 (perl5Packages.libapreq2)

---

perlPackages.mod_perl2
<pre>patching ./t/apr-ext/table.t...
patching ./t/apr-ext/util.t...
patching ./t/apr-ext/brigade.t...
patching ./t/apr-ext/string.t...
patching ./xs/APR/APR/apr-test...
patching ./Apache-Test/t/log_watch_for_broken_lines.t...
patching ./Apache-Test/t/cgi-bin/cookies.pl.PL...
patching ./Apache-Test/t/import.t...
patching ./Apache-Test/t/sok.t...
patching ./build/config.pl...
patching ./build/make_rpm_spec...
patching ./build/win32_fetch_apxs...
Reading Makefile.PL args from @ARGV
   MP_AP_DESTDIR = $out
no conflicting prior mod_perl version found - good.
Using APXS =&gt; /nix/store/sb70w2ccz0wdy7grn6pdjr7ciha5my0q-apache-httpd-2.4.68-dev/bin/apxs
Configuring Apache/2.4.68 mod_perl/2.0.13 Perl/v5.42.0
cpp: warning: argument unused during compilation: &#x27;-E&#x27; [-Wunused-command-line-argument]
[  error] Can&#x27;t resolve host: &#x27;localhost&#x27; (check /etc/hosts)
[  error] Can&#x27;t resolve host: &#x27;localhost&#x27; (check /etc/hosts)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- perlPackages.GoferTransporthttp (perl5Packages.GoferTransporthttp)
- perlPackages.mod_perl2 (perl5Packages.mod_perl2)

  :white_check_mark: 29 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd, apacheHttpdPackages_2_4.apacheHttpd, apacheHttpd_2_4)
- apacheHttpdPackages.mod_ca (apacheHttpdPackages_2_4.mod_ca)
- apacheHttpdPackages.mod_crl (apacheHttpdPackages_2_4.mod_crl)
- apacheHttpdPackages.mod_cspnonce (apacheHttpdPackages_2_4.mod_cspnonce)
- apacheHttpdPackages.mod_csr (apacheHttpdPackages_2_4.mod_csr)
- apacheHttpdPackages.mod_itk (apacheHttpdPackages_2_4.mod_itk)
- apacheHttpdPackages.mod_jk (apacheHttpdPackages_2_4.mod_jk)
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- apacheHttpdPackages.mod_ocsp (apacheHttpdPackages_2_4.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- apacheHttpdPackages.mod_pkcs12 (apacheHttpdPackages_2_4.mod_pkcs12)
- apacheHttpdPackages.mod_scep (apacheHttpdPackages_2_4.mod_scep)
- apacheHttpdPackages.mod_spkac (apacheHttpdPackages_2_4.mod_spkac)
- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- haxe (haxe_4_3)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- mapcache
- modsecurity_standalone
- neko
- perlPackages.libapreq2 (perl5Packages.libapreq2)

---

perlPackages.mod_perl2
<pre>patching ./t/apr-ext/table.t...
patching ./t/apr-ext/util.t...
patching ./t/apr-ext/brigade.t...
patching ./t/apr-ext/string.t...
patching ./xs/APR/APR/apr-test...
patching ./Apache-Test/t/log_watch_for_broken_lines.t...
patching ./Apache-Test/t/cgi-bin/cookies.pl.PL...
patching ./Apache-Test/t/import.t...
patching ./Apache-Test/t/sok.t...
patching ./build/config.pl...
patching ./build/make_rpm_spec...
patching ./build/win32_fetch_apxs...
Reading Makefile.PL args from @ARGV
   MP_AP_DESTDIR = $out
no conflicting prior mod_perl version found - good.
Using APXS =&gt; /nix/store/ss4sxxmm336pl3zskqjk3nc4a2fyabsv-apache-httpd-2.4.68-dev/bin/apxs
Configuring Apache/2.4.68 mod_perl/2.0.13 Perl/v5.42.0
cpp: warning: argument unused during compilation: &#x27;-E&#x27; [-Wunused-command-line-argument]
[  error] Can&#x27;t resolve host: &#x27;localhost&#x27; (check /etc/hosts)
[  error] Can&#x27;t resolve host: &#x27;localhost&#x27; (check /etc/hosts)</pre>
