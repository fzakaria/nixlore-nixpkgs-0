From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colcon: 0.21.0 -> 0.21.1
Date: Thu, 06 Aug 2026 14:01:02 +0000
Message-ID: <549865.c5205674358@nixpkgs.nixlore.dev>
In-Reply-To: <549865@nixpkgs.nixlore.dev>
References: <549865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549865#issuecomment-5205674358
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549865`
Commit: [`5ef59ea7f6327f1da3f5ef94ebd9165fa81b0c3a`](https://github.com/NixOS/nixpkgs/commit/5ef59ea7f6327f1da3f5ef94ebd9165fa81b0c3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ef59ea7f6327f1da3f5ef94ebd9165fa81b0c3a..pull/549865/head))
Merge: [`5dcfd44bba1df639df21891c52d6656c6c753f05`](https://github.com/NixOS/nixpkgs/commit/5dcfd44bba1df639df21891c52d6656c6c753f05)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31108125059/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/l4mzhkass97bb4jg1n34s0w768q831aa-python3.13-colcon-cargo-0.2.0 \
  /nix/store/p6yk67y2xhb08va8l6w5d6x4wlkasx8f-python3.13-colcon-installed-package-information-0.2.1 \
  /nix/store/xiglwwj2h8q9xpmcz4ij3s9rb6630zza-python3.13-colcon-package-selection-0.2.10-dist \
  /nix/store/8qrs1cns50ncng683hhswn06q7m5m5lb-python3.13-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/j779ghxd181afa5xbxa42jbad4xzzw2h-python3.13-colcon-python-setup-py-0.2.9-dist \
  /nix/store/m90dys2qzdz1bg0jllj7ng6wch504rry-python3.13-colcon-installed-package-information-0.2.1-dist \
  /nix/store/h98vakc2x3pxvr2dmivf9kpa95avjwfm-python3.13-colcon-package-information-0.4.1-dist \
  /nix/store/b4q04l7kgfl6awcn3382lkc7npgizij4-python3.13-colcon-core-0.21.1 \
  /nix/store/swy2ccgvrir6vljb326ldl5vmsx02j1k-python3.13-colcon-package-information-0.4.1 \
  /nix/store/g1clnsrjz8qzzs3l6a1qr1vafl5yll0l-python3.14-colcon-package-selection-0.2.10-dist \
  /nix/store/vn4bx6szcpn0ygiallfd7ac65rcyhzny-python3.13-colcon-metadata-0.2.5 \
  /nix/store/1wrq985k4y99p4d7ybcahn047midnqsf-python3.13-colcon-test-result-0.3.8 \
  /nix/store/k0xyj2zlnlf8c9x34691q95nrxslzpg0-python3.13-colcon-mixin-0.2.3 \
  /nix/store/ih6i4agzwpv3a5j1wxxaf0jg4ailrw8h-python3.13-colcon-defaults-0.2.9 \
  /nix/store/k3m32gx6cgv8z225k4i1ibkr4scw3217-python3.14-colcon-defaults-0.2.9-dist \
  /nix/store/rjnwkzc2fy52x3b8xmq3bx6yw22iifk8-python3.14-colcon-coveragepy-result-0.0.8 \
  /nix/store/ns0p3wlxl7gmm17nky8n20jny0aq1m91-python3.14-colcon-mixin-0.2.3-dist \
  /nix/store/09gvvx84x7ynpbjpy7d72iz9lvrrg5ph-python3.13-colcon-notification-0.3.1 \
  /nix/store/8g91093p44rdjkrsn8sa97kfydwrficl-python3.14-colcon-python-setup-py-0.2.9 \
  /nix/store/1b7q1i6sndgqz9ib0dciwzqzrgnv3k6p-python3.13-colcon-devtools-0.3.0-dist \
  /nix/store/x7zz6q9bf5991j3wjvgmhy5jkwvjnzpp-python3.13-colcon-recursive-crawl-0.2.3 \
  /nix/store/l41vxbgj80vlnh3v0i06r00rmsc4zbk1-python3.14-colcon-metadata-0.2.5 \
  /nix/store/xvvdn1rfs1sgf4bmci66sm2znsi25kcl-python3.14-colcon-library-path-0.2.1 \
  /nix/store/wjslfl3kwgwyz27ihs51mqh763jrvvb5-python3.14-colcon-package-information-0.4.1 \
  /nix/store/zlgdy84v3dyv00r09n1aw1vmy9hzscl1-python3.14-colcon-output-0.2.14-dist \
  /nix/store/flm6aqfh9wbb9dc19zkvl71c4yzfkmkq-python3.14-colcon-defaults-0.2.9 \
  /nix/store/qzvwxb0jz40hncapy0n4cpmi8f5s82bb-python3.13-colcon-library-path-0.2.1-dist \
  /nix/store/ly6x2bzk5491jz1p8ifjkry53waa0zzs-python3.13-colcon-metadata-0.2.5-dist \
  /nix/store/6lxb7wi8y3vyh7i5w8mrvs5c2bb3qzj4-python3.14-colcon-package-information-0.4.1-dist \
  /nix/store/bkyc9sjxsn3q613s2ly4y8zyqbi04ckn-python3.13-colcon-python-setup-py-0.2.9 \
  /nix/store/r8y6zs2rcm5i3x3adhw87z9kpifnfq8i-python3.13-colcon-hardware-acceleration-0.8.0 \
  /nix/store/ql92g7iwpqcr174x2xkgr9jk74mj7h5m-python3.13-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/vp214rack56bck483hyail07hqncc557-python3.14-colcon-zsh-0.5.0-dist \
  /nix/store/zmsacy4fwd6cz1jzzqidjw9i1llpqkxn-python3.13-colcon-cd-0.2.1-dist \
  /nix/store/bjbi500ji9bdjhsixdlkfv8khk8s9986-python3.14-colcon-cd-0.2.1-dist \
  /nix/store/s3pm0xz4dcrdarv9x12vnaz3l1gyqclb-python3.14-colcon-devtools-0.3.0 \
  /nix/store/bnnzndx885brxhdc7m7bc7wy29vwr7xg-python3.13-colcon-zsh-0.5.0 \
  /nix/store/2aw0d4kvxrl409mziz25lchj51yrgv3m-python3.13-colcon-cd-0.2.1 \
  /nix/store/nzsflw3kgmqaf32hrbs9njhk1mlf4ksb-python3.14-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/n67cv6ghplcdikpa1pp7gh6mbygxfpxf-python3.14-colcon-core-0.21.1-dist \
  /nix/store/9jz9brw5sk3w7704dx6fakscayrdnsli-python3.14-colcon-zsh-0.5.0 \
  /nix/store/f6aira9q8w33fhpsxqbhcpg86irkik7s-python3.14-colcon-python-setup-py-0.2.9-dist \
  /nix/store/ahay9r75ksvywbblh5q2j95k3vaxhrrb-python3.14-colcon-core-0.21.1 \
  /nix/store/y7wgqbr1nyzncngxp8c0innhaj7q6wb7-python3.13-colcon-parallel-executor-0.4.0 \
  /nix/store/drp4fpyb9b2nsxpbdgr780yvzrfmjyd8-python3.13-colcon-output-0.2.14-dist \
  /nix/store/8ai96vczqgdbq0yzln02pw2s4z8x4nl3-python3.14-colcon-cd-0.2.1 \
  /nix/store/ivqpnvn2aziis304x5aajhxjlsd58ar4-python3.13-colcon-defaults-0.2.9-dist \
  /nix/store/ypk085rarj8hzyypy184wvcmc0m0jvqk-python3.13-colcon-library-path-0.2.1 \
  /nix/store/r1jna4gbf36b2c0wjm00hj2bnjidqdiz-python3.13-colcon-devtools-0.3.0 \
  /nix/store/dbkz27m9wj9shvbsskbyp8kfcrgxjd5p-python3.14-colcon-notification-0.3.1-dist \
  /nix/store/k724cqq0iii4xvg1g59rg4c4a040mcag-python3.14-colcon-mixin-0.2.3 \
  /nix/store/rddm9afkzdwfk7q97llx6dpkp13hzb7z-python3.14-colcon-parallel-executor-0.4.0-dist \
  /nix/store/xwci1qsjdsz88cxbbh7bvfxarwdk2fgn-python3.13-colcon-test-result-0.3.8-dist \
  /nix/store/fbc7a3gxsd8i9vv11skaf71rlbmfl561-python3.13-colcon-zsh-0.5.0-dist \
  /nix/store/l3lb1z2l4kg5jyks460wffgvlzx6mmg9-python3.14-colcon-package-selection-0.2.10 \
  /nix/store/9c1hxm25fjy66wgj2y0vvmi3c76d1qw4-python3.13-colcon-output-0.2.14 \
  /nix/store/qgphdssmxzji2nj70z2rgjxnjk55djas-python3.14-colcon-hardware-acceleration-0.8.0 \
  /nix/store/8y1y7j7jd3ff9a4k02v6s39qwf8w2p37-python3.14-colcon-library-path-0.2.1-dist \
  /nix/store/di10a1983mn0gk7xgiiqz3x75rpa47jk-python3.13-colcon-notification-0.3.1-dist \
  /nix/store/xr81x08fpkwvv7zsq4ww7p10cc2dn83r-python3.14-colcon-installed-package-information-0.2.1-dist \
  /nix/store/p54sxs3sw20001q4yk9gqr4znsnfb85f-python3.13-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/8nwrddn02nzsqnylmfg4wixij39a05xh-python3.14-colcon-recursive-crawl-0.2.3 \
  /nix/store/33a4g2217ldysv70gp20d4bpsr6bjzbq-python3.14-colcon-core-0.21.1 \
  /nix/store/0mncz7w1ban24x8rnmq230y044i0qarl-python3.14-colcon-test-result-0.3.8-dist \
  /nix/store/l7il3g7a8jshmsk0zk1fhgwbhdcl1dfn-python3.14-colcon-devtools-0.3.0-dist \
  /nix/store/1sz9q6d9hk2v4zdvimnv7mycfwfnhq2x-python3.14-colcon-cargo-0.2.0 \
  /nix/store/dbxszv8jfb4s28amglfabl0p61dnd3y9-python3.13-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/s05zb3bcjd1gnisz2hm5wxacr1bz68yn-python3.14-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/3ixmkrglv4lbrblbv8w1hys117vmnx76-python3.13-colcon-coveragepy-result-0.0.8 \
  /nix/store/8vnsg5wsmpknjcyrkb4qy5z557ikm82r-python3.13-colcon-package-selection-0.2.10 \
  /nix/store/yp86ncfw7vgsa7mb8mph5shjfmr1qndd-python3.14-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/wmzx5b75xv0f0x8km6s7jyddk3fsr18k-python3.14-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/ndaxv8y1flqac6zsmg0xl6pyasqsk08i-python3.14-colcon-metadata-0.2.5-dist \
  /nix/store/8p9nd72fvabil689famn4bpf01z9qbxv-python3.13-colcon-cargo-0.2.0-dist \
  /nix/store/aihc8d84a71r52ahvdpnd750f14qbvh9-python3.13-colcon-mixin-0.2.3-dist \
  /nix/store/5n51jy13kdpvzkhmgb6inqi3r6bhdf8c-python3.14-colcon-output-0.2.14 \
  /nix/store/fm6x8263qbqp0rl00rpmxnnpg3008010-python3.13-colcon-parallel-executor-0.4.0-dist \
  /nix/store/pfv44wc7mwdazn23l9z1ir326iranvzg-python3.14-colcon-cargo-0.2.0-dist \
  /nix/store/8xfrlkx0yr1i8qlv26b77wxsv58dq1yf-python3.14-colcon-installed-package-information-0.2.1 \
  /nix/store/q5jjd25l56i0n9kd75yn8rlhw4s5n2hb-python3.14-colcon-parallel-executor-0.4.0 \
  /nix/store/5j4vf3ynjpyj76ndpk4dc2xf0ljsrx9f-python3.14-colcon-core-0.21.1-dist \
  /nix/store/q9gbgg8vy2p52jpicpamdcsqi0sppd9c-python3.14-colcon-notification-0.3.1 \
  /nix/store/0mdbzj2q7zfs4xp4k0hjl0hc1ipf65h2-python3.14-colcon-test-result-0.3.8 \
  /nix/store/ahpfplaz3hhjfrfpxha775mbsjk8wp7r-python3.13-colcon-core-0.21.1-dist \
  /nix/store/f8i6dpqb2vgksvfnlndzpr0n4qb4bscq-python3.14-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/v2vn88f2k7jx0myxf4kva06gb0xiqb3l-python3.13-colcon-coveragepy-result-0.0.8-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hgyji7w9y8dpjxd7gah745c722rjg1xj-python3.13-colcon-devtools-0.3.0-dist \
  /nix/store/pv3cwm12sprgjmlzm3s5r4prc9izydwa-python3.13-colcon-metadata-0.2.5 \
  /nix/store/vslgm13wsv7z3lrnd0nk1fqkybzq8rvc-python3.14-colcon-core-0.21.1-dist \
  /nix/store/q8dqpr0f6vmd8c5p34lsqc2lglafkpj4-python3.14-colcon-devtools-0.3.0 \
  /nix/store/his4pqvvcwmy84av2w24qzk0gn0avayl-python3.13-colcon-cargo-0.2.0 \
  /nix/store/30bb2kd2nn00gkz5sfgpcnfaci5hfdag-python3.14-colcon-package-information-0.4.1 \
  /nix/store/f7yqh8i69nhd8jj8w1xghrxalv2zricd-python3.14-colcon-core-0.21.1-dist \
  /nix/store/kfxphl7pd1xxx3x5vkhdzwb7llmq3xj9-python3.14-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/c44jwb696zwlzni4sg7mi400g3d8wbbr-python3.14-colcon-defaults-0.2.9-dist \
  /nix/store/w1xs7fjdv7w1x9944n1iawz9m235dyjy-python3.13-colcon-recursive-crawl-0.2.3 \
  /nix/store/ajxzaq9wk5p35wr97m36hcn660hs2fvx-python3.13-colcon-zsh-0.5.0 \
  /nix/store/bvgzxdiyg3d7klln1qry40g8hwhwaiyz-python3.14-colcon-mixin-0.2.3-dist \
  /nix/store/n5hrx99q5gsc8n3k0vdrzgiv6mv1d8rp-python3.13-colcon-parallel-executor-0.4.0-dist \
  /nix/store/nkj77hcba64lw1i0nhqki53x5c70zyzj-python3.14-colcon-core-0.21.1 \
  /nix/store/rk107imkc8f7nzya9bfbidr9shpi3y8j-python3.14-colcon-parallel-executor-0.4.0-dist \
  /nix/store/rw2iqbvgna3z1nkzn2kaqmw8719vjaa5-python3.13-colcon-test-result-0.3.8 \
  /nix/store/spffghm88n1a61ls1qqhrk71wz9rd67s-python3.14-colcon-python-setup-py-0.2.9 \
  /nix/store/49g15haj6xd56id35vqf5zax9vy156f7-python3.14-colcon-coveragepy-result-0.0.8 \
  /nix/store/fr0m1wawy66i4a2jb4b96likngdyslzv-python3.13-colcon-cd-0.2.1-dist \
  /nix/store/dxx3wx2pyiir2j09sad2wkn1qld13vq7-python3.13-colcon-parallel-executor-0.4.0 \
  /nix/store/zg4dgiy6cjwskil5ww5n3hz4b97d71ld-python3.14-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/dmahaw4y51fwyvas6qv1hjrvjdgs3r5c-python3.14-colcon-mixin-0.2.3 \
  /nix/store/4pih29f8pj710d1zpfqqwp9sxvh638jj-python3.13-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/8hlqwkk3wd2vpllj166wccqdcxfis99w-python3.13-colcon-core-0.21.1-dist \
  /nix/store/0y71z5nxifgrc53viv2vzjs4alh5manf-python3.13-colcon-output-0.2.14-dist \
  /nix/store/h60gijfr61b17ai1mzvkwv0yi8rzgvl6-python3.13-colcon-output-0.2.14 \
  /nix/store/gy4wgrkcadk1vfw1iz945n7n5bqlzywn-python3.13-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/04w8rc1hj7k3p373868j7cxrljr9lcjp-python3.13-colcon-package-selection-0.2.10 \
  /nix/store/qw3f4yfr9xsk1m5zhrc0vmibd5pb5rrm-python3.14-colcon-notification-0.3.1 \
  /nix/store/wxbdqkvmicsszghvlihbxz0pjw5600yv-python3.13-colcon-zsh-0.5.0-dist \
  /nix/store/m540m2g7l2y7vx7ii7vqd5ki9dpm2c0g-python3.14-colcon-package-selection-0.2.10 \
  /nix/store/alg5a9syfqsvfql0fr51lkbhrs1jvqig-python3.13-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/rw2zdazf9abba3k1vyvhwnqvfzpdpwwl-python3.13-colcon-notification-0.3.1-dist \
  /nix/store/5w2d1wzibc3nfj2s001giz2g9n03aa2l-python3.14-colcon-devtools-0.3.0-dist \
  /nix/store/6l8m9r1pddkbvcl1d1ch9zx359zw66xj-python3.13-colcon-notification-0.3.1 \
  /nix/store/vagjh6i9rh9w2krq5pvxl32rxknnkwpn-python3.14-colcon-python-setup-py-0.2.9-dist \
  /nix/store/p7h43lkn5s2p7j6m8m1pk55mkixva6p1-python3.14-colcon-cd-0.2.1 \
  /nix/store/6cr3bamh9bsc59hjjzr66l0yr3rx0kic-python3.14-colcon-output-0.2.14 \
  /nix/store/64kv1alagrm7d5said95c7i0ms96mv7a-python3.14-colcon-package-information-0.4.1-dist \
  /nix/store/hqw4xnv9d32xwaldgpnqdn309ipzi21a-python3.14-colcon-test-result-0.3.8 \
  /nix/store/0sds0n18naz5amg2dxwsgc253gwnp5sr-python3.13-colcon-cargo-0.2.0-dist \
  /nix/store/dlspficmcazfq43ci53h5k9fgmmg2yz0-python3.14-colcon-cargo-0.2.0-dist \
  /nix/store/l1qmfzpv0dnjn2h9s64pqi13xwsq8gbq-python3.14-colcon-hardware-acceleration-0.8.0 \
  /nix/store/82r8kn1603xssj8a7s6bvd68lj515k7w-python3.14-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/60rghndllm9i8hbsv3d9l75m296is1bx-python3.14-colcon-test-result-0.3.8-dist \
  /nix/store/5lix1xssz39xjlw6wlixhlcqsqmi9ixq-python3.13-colcon-library-path-0.2.1 \
  /nix/store/ppx8n91fwacsji4mfdpmsc54hl7vmzi0-python3.13-colcon-coveragepy-result-0.0.8 \
  /nix/store/xilfcrmdc563k9382pclkzm63s4c1hl2-python3.13-colcon-test-result-0.3.8-dist \
  /nix/store/qs0hdggwfvs0z3pm9lshlymik090rqn7-python3.14-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/mvw46lys3h93yilfirab6kqlzf13fk2l-python3.13-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/n38z1yha1pcxpy7943y8r3ivxjp72613-python3.14-colcon-installed-package-information-0.2.1-dist \
  /nix/store/k9hs45bc6kz0p6g1z8kkfqgbs6vmyl04-python3.13-colcon-package-information-0.4.1 \
  /nix/store/yh2vdyrf9k3qma8zxlpr8bi0lh3i4p5p-python3.14-colcon-metadata-0.2.5 \
  /nix/store/rfrp7qf0b3ahs1wr7dlcyp0z7i668x8m-python3.14-colcon-zsh-0.5.0 \
  /nix/store/mhg550q3yl471bh4f30xrjn04jgf02i2-python3.14-colcon-package-selection-0.2.10-dist \
  /nix/store/zhd0adahkh0k38xaggz26qi2fdbpf637-python3.13-colcon-mixin-0.2.3 \
  /nix/store/497lxs346a9mzc5pfhf16lsr7y9xxzqc-python3.14-colcon-parallel-executor-0.4.0 \
  /nix/store/9j5wdq1dxmbgnywh5147yislpipacmvv-python3.13-colcon-package-information-0.4.1-dist \
  /nix/store/vrfgsb74x35132vrhwvfl4rkfcvrqigk-python3.13-colcon-defaults-0.2.9 \
  /nix/store/9xgp8vwnkdp9zzn1mr52arna54zk6hy5-python3.13-colcon-devtools-0.3.0 \
  /nix/store/k5m1hilzxw1vxrp17haqfa0g6l4q58im-python3.13-colcon-python-setup-py-0.2.9 \
  /nix/store/c9id2cdkwhn7m4ml8l8x96bcs55zv4x3-python3.13-colcon-cd-0.2.1 \
  /nix/store/i03s7czkw51qnz5hlbbyfc9vfynb9q5v-python3.14-colcon-library-path-0.2.1 \
  /nix/store/rl1phyyn8n0ynfqzyixblqhm1xvrr8ss-python3.14-colcon-library-path-0.2.1-dist \
  /nix/store/7ccc51a194s2slgan69w66ckdbw12fwx-python3.14-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/q5cx57x9zk8z4v0ig8mr2qg2azcyac7n-python3.14-colcon-notification-0.3.1-dist \
  /nix/store/br4fqjf06wjh4a822mzsx1ajkmgp1qv7-python3.13-colcon-installed-package-information-0.2.1 \
  /nix/store/rilg2ymal9zkdy60nyinm6yj70lz71dq-python3.13-colcon-defaults-0.2.9-dist \
  /nix/store/1mlnsp746vwhrxlgwnyvm94gcg57f9zq-python3.14-colcon-recursive-crawl-0.2.3 \
  /nix/store/22fk8n2j2lq2x2zr5h858j3b10l9wsxc-python3.13-colcon-mixin-0.2.3-dist \
  /nix/store/2v7clwsbhg7lf6802ybda0iisxp030c5-python3.14-colcon-zsh-0.5.0-dist \
  /nix/store/q9dbsmsg8pmnwb8l3zlw1yli969c139w-python3.13-colcon-installed-package-information-0.2.1-dist \
  /nix/store/2rgxd44z768llis6j3iqszdpzl7027sg-python3.14-colcon-installed-package-information-0.2.1 \
  /nix/store/jx8c1024wy5iracxsbkazxabqysplwnz-python3.14-colcon-cargo-0.2.0 \
  /nix/store/92z110i5c6fmgmmkg9vmf0cdsr3fxr3c-python3.13-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/8n4rfi2pvmvcab3lg8vxz0maqgzpp74p-python3.13-colcon-hardware-acceleration-0.8.0 \
  /nix/store/5zz7xvqmjhwyh9cpn9rf1h2m43vcs8zy-python3.14-colcon-output-0.2.14-dist \
  /nix/store/4g1d8h3gw9jf9an5j73fwhnn6srzv8jb-python3.14-colcon-metadata-0.2.5-dist \
  /nix/store/rm8a2rdjlzjhimndlvhs9cpqh0ram2zr-python3.13-colcon-package-selection-0.2.10-dist \
  /nix/store/d1alrcdrp0bidbcz1x484lp0ay2d9k6a-python3.13-colcon-python-setup-py-0.2.9-dist \
  /nix/store/rrhx1nmk00sbf4cijkrsf3zj1gam7i2j-python3.13-colcon-core-0.21.1 \
  /nix/store/g1qw4sdv0s1fyywvbyg676mshhlh3vpr-python3.14-colcon-core-0.21.1 \
  /nix/store/ay3dpl10hyajsadjp871r79dlr99w5rz-python3.14-colcon-cd-0.2.1-dist \
  /nix/store/m4a6h1ga6m03s0fv8m5cvlhhx23gizyl-python3.13-colcon-metadata-0.2.5-dist \
  /nix/store/xhmb3mr6r616hpqlr5k2880iqm46g7jy-python3.13-colcon-library-path-0.2.1-dist \
  /nix/store/sawip7lblyxnx8bxm5q4ppiqm62qjrxj-python3.14-colcon-defaults-0.2.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/19zw8fim5664www66ij6mh9d2ja7mwak-python3.13-colcon-installed-package-information-0.2.1-dist \
  /nix/store/lk0pgxbk5y31zz64v0r4lci3cwkrr8fr-python3.13-colcon-parallel-executor-0.4.0 \
  /nix/store/qcg0g4dyrj4jqlhb5y9aidmyzz5zv08z-python3.13-colcon-cargo-0.2.0 \
  /nix/store/m1cgv9zijj3yym8g1jjz2pnarmb0pa23-python3.13-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/5qp9s82sqsw1zdpx4fvf87zrnxsxhxgs-python3.13-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/3bq32gn031inbqrmr2hczbi8cv0c65r1-python3.14-colcon-hardware-acceleration-0.8.0 \
  /nix/store/g5lkiykbn1drqszz4idqk2kinbnvyg48-python3.13-colcon-output-0.2.14-dist \
  /nix/store/44dmxl8p9pmagb7bxmpyqaw8qg1vi5pj-python3.13-colcon-zsh-0.5.0-dist \
  /nix/store/f4mnbd1zk0ixh9q3f6rd21q8ry8v412p-python3.14-colcon-core-0.21.1-dist \
  /nix/store/86gh2876wryzr7nhax1hrw1cf4cr1gdd-python3.13-colcon-core-0.21.1 \
  /nix/store/78372ycd9k9ljb35hdgg1dm8bxd22y6d-python3.14-colcon-defaults-0.2.9-dist \
  /nix/store/nk7d6c4fdvrj75wz4d4wwg2rlvggygi4-python3.13-colcon-defaults-0.2.9 \
  /nix/store/nb3zdgj7a5hfpn2625ci7vn88m2kw8cx-python3.13-colcon-cargo-0.2.0-dist \
  /nix/store/5198nlay0vd3fhp7ppcvxhapq6hfdl5c-python3.13-colcon-library-path-0.2.1-dist \
  /nix/store/j6dixqc7n8wdp6wg98vizw96qlzrdh07-python3.13-colcon-hardware-acceleration-0.8.0 \
  /nix/store/iiknqv5mi2fc5in5bqwiam2sxizm38hi-python3.14-colcon-notification-0.3.1 \
  /nix/store/yca8fn0b0vzd3bdcrqjlj37ix9037vly-python3.14-colcon-output-0.2.14-dist \
  /nix/store/p85ghrm78bxjagy216lic9i7z4lxkr3p-python3.13-colcon-core-0.21.1-dist \
  /nix/store/6qpdknw0yccfbh1hzm3j2m0lkgxhwzvk-python3.13-colcon-cd-0.2.1-dist \
  /nix/store/y8f977rs62bznnxfp0byh9rzsvx8rvg2-python3.14-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/waw9y2q568qb8k2nirg6lg0qzpxlc0h9-python3.13-colcon-devtools-0.3.0-dist \
  /nix/store/ig6wjipmq4nzd630bn9jrwawnkjbir41-python3.14-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/fafp28hpgi4ybhw39ym1h69sqq1ldwrg-python3.14-colcon-cd-0.2.1-dist \
  /nix/store/xz6l2qwbr0h3p4l4v2zsbys3xka7ydl2-python3.14-colcon-devtools-0.3.0 \
  /nix/store/rikvxrgp9laklbv71v3fbg6f6b3p939b-python3.14-colcon-core-0.21.1 \
  /nix/store/b6cy94gpy7j722xjbcwkx9b8kq4pd1kg-python3.14-colcon-metadata-0.2.5-dist \
  /nix/store/14h1sn6n0rhikwxl29pw7661c8q8lk53-python3.13-colcon-test-result-0.3.8-dist \
  /nix/store/zv2nhm96vp5lb8lbfniw8w3cxk8awq4v-python3.14-colcon-mixin-0.2.3 \
  /nix/store/1ksznbxas5k2hc2ridrj25ska8rn98bk-python3.14-colcon-package-selection-0.2.10-dist \
  /nix/store/s5jgs7mnh57pjjizyyicmar2rgrzfgxv-python3.13-colcon-package-information-0.4.1 \
  /nix/store/bqbsrjxvbfvy6nxch0gknmqxgpsl1pdx-python3.13-colcon-test-result-0.3.8 \
  /nix/store/m4cdhy3hanlsvh5mh6rclnqx7gkxx63n-python3.13-colcon-library-path-0.2.1 \
  /nix/store/ghmw599wlvc51c0lpqb8l3xbhapjh1mc-python3.14-colcon-core-0.21.1-dist \
  /nix/store/g46cc9wh36is3mrivi5vf06lfaj3283i-python3.14-colcon-recursive-crawl-0.2.3 \
  /nix/store/qm5r3mf8yj0v29ls5y6jf9vyn7c61z7z-python3.14-colcon-parallel-executor-0.4.0-dist \
  /nix/store/ch3cfk7qhpylqk08gsd3wbrr7p01g6n2-python3.13-colcon-metadata-0.2.5 \
  /nix/store/4d3ax0xkayhjzhjnq2hw50nms3fi4acl-python3.14-colcon-core-0.21.1 \
  /nix/store/czxyyz8pmfg3jdmkf6hz7r5bxga86y5x-python3.13-colcon-installed-package-information-0.2.1 \
  /nix/store/84dfjkqyyz1i7dmlxzwz3vr29gxs5lc4-python3.14-colcon-installed-package-information-0.2.1-dist \
  /nix/store/xhphdmi3qkb7s1s3vvq300frb66gp9gr-python3.14-colcon-test-result-0.3.8 \
  /nix/store/2s3zrmzfvxshjiqzk9zhi50xd1fjwwvy-python3.13-colcon-zsh-0.5.0 \
  /nix/store/qldhhg9hg3f2mb31cklqv1qgvjfb0bdc-python3.14-colcon-cargo-0.2.0-dist \
  /nix/store/jc8cv1547zv393lj6a8v93pjgg0r48jp-python3.14-colcon-library-path-0.2.1-dist \
  /nix/store/iicm657w31j2r2gf9ckjy70y7j6nrp7x-python3.13-colcon-python-setup-py-0.2.9 \
  /nix/store/fl1fy289g8s0zsxn9kcrm75pybxfbhg9-python3.14-colcon-test-result-0.3.8-dist \
  /nix/store/k2lbizbmjdgiq6zrg8x06xap7pvdwf0a-python3.14-colcon-parallel-executor-0.4.0 \
  /nix/store/6ylzd5hgpx37rw2c8d4cds7gpb5jidlc-python3.14-colcon-python-setup-py-0.2.9-dist \
  /nix/store/djjxjag255yra6b9kigpbqxmryx529qd-python3.14-colcon-python-setup-py-0.2.9 \
  /nix/store/37kbk8l7cl602jxpldyl5r6q91zgwka4-python3.13-colcon-mixin-0.2.3-dist \
  /nix/store/bannlb0p6fq818slh58lfz6xdbyg1mal-python3.13-colcon-recursive-crawl-0.2.3 \
  /nix/store/mbwjnqi8smdnks1x9igd3ny7i589kl9l-python3.14-colcon-metadata-0.2.5 \
  /nix/store/3rfnpp6ngw7yfz33qidsiky1if6d0xzw-python3.13-colcon-cd-0.2.1 \
  /nix/store/j7axb0rkbcljzwc3c5y9z112llkyp0ix-python3.13-colcon-package-information-0.4.1-dist \
  /nix/store/pwnfd20i0sbkmx6a9mwgb8zga4gj6sdl-python3.13-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/i6vmjz4hvpb79lwdvc3xnr7bv3sili0x-python3.14-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/nbgvj2zkd2xvqhw9q8h3v660lm3r4mii-python3.13-colcon-package-selection-0.2.10-dist \
  /nix/store/daq99xjdcjrnjqy3glyvp4fbwribpisy-python3.13-colcon-coveragepy-result-0.0.8 \
  /nix/store/kxxgrxbpb4a7ymxv0kjhb4gg7k9qk1h1-python3.13-colcon-package-selection-0.2.10 \
  /nix/store/aif0197gfr0viapnvd18rbr3ixv8654m-python3.13-colcon-parallel-executor-0.4.0-dist \
  /nix/store/jajgcv5vfkcywam5ll8j31sn9w54f70a-python3.14-colcon-package-information-0.4.1 \
  /nix/store/n4i2rswjk9k6xzqfb84bdh5f8znd6g1b-python3.13-colcon-notification-0.3.1 \
  /nix/store/xld5d8ldknryszz8jm0w772q12n3n5lm-python3.14-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/hr9vfzi16q3nr0qjxnysbxw973rsl3hx-python3.14-colcon-notification-0.3.1-dist \
  /nix/store/mqlvmbd1k0193vy61ijgsjvynpi1lfq0-python3.13-colcon-notification-0.3.1-dist \
  /nix/store/cfkbsljhyqr6pw316y4s54j5vq4j9jmy-python3.13-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/v50xs903ay9rj8yryz5qwszmfk8lsmgy-python3.14-colcon-package-selection-0.2.10 \
  /nix/store/hkpg3y4f0qc5hs1afjm7j9smz69vc99j-python3.14-colcon-zsh-0.5.0-dist \
  /nix/store/0iw5mbslmg8gz3sgssfdwvm3rp1sa8z2-python3.14-colcon-cargo-0.2.0 \
  /nix/store/l779dvn33zrwvzzgaybri79fmv16c5ad-python3.13-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/kr1q1alzk3lhvf0mipbshxsc0ss51xi5-python3.14-colcon-package-information-0.4.1-dist \
  /nix/store/24c2507jxacwfxyckxrhjcxafiays38n-python3.14-colcon-defaults-0.2.9 \
  /nix/store/6y0a9r6apmck14aq1nghkn1q5s1m3xb5-python3.14-colcon-coveragepy-result-0.0.8 \
  /nix/store/0bnhbihfxl8ki05c2czciz0012npjwsy-python3.14-colcon-zsh-0.5.0 \
  /nix/store/3bk42xq92knmsn80wfphdvd5y3dia5f3-python3.13-colcon-defaults-0.2.9-dist \
  /nix/store/bswx79nwdl4lrgl0i13prr74d2pqac8l-python3.14-colcon-cd-0.2.1 \
  /nix/store/cxk7fs19cjmjpj8az1gvmq9jc01l83vd-python3.14-colcon-installed-package-information-0.2.1 \
  /nix/store/yckgm8svq0gyi7zirigvc8f1fhcs37kz-python3.14-colcon-devtools-0.3.0-dist \
  /nix/store/cwvgg32pwgk05pislggiai6cf0dvixf3-python3.13-colcon-python-setup-py-0.2.9-dist \
  /nix/store/y7xhm0r1kyah31l96x8zfcpdssaqiv3c-python3.14-colcon-output-0.2.14 \
  /nix/store/y926p4fb70gnnlz2cxrxzn6il7lcf35n-python3.13-colcon-output-0.2.14 \
  /nix/store/2ylbgf08yvp1ksv0wjab5lb98jrmwr0c-python3.14-colcon-mixin-0.2.3-dist \
  /nix/store/8rcsnz7fa2l34xpb8wj5ia66xmncr3f3-python3.13-colcon-metadata-0.2.5-dist \
  /nix/store/kx0xbvgpzpbfqbsf5414v92hcr28md7m-python3.13-colcon-devtools-0.3.0 \
  /nix/store/mj6m22f6ci29fnrya0nqhvf32l3kq35h-python3.13-colcon-mixin-0.2.3 \
  /nix/store/lsyqw16saqyqqjg13559bydsc814rhsk-python3.14-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/q3fq3xngnig6xxd1z2xw3hlr624y1zhr-python3.14-colcon-library-path-0.2.1
```
---
### `x86_64-linux`
:x: 2 packages failed to build:

- python313Packages.colcon-argcomplete
- python314Packages.colcon-argcomplete
:white_check_mark: 43 packages built:

- colcon
- python313Packages.colcon
- python313Packages.colcon-cargo
- python313Packages.colcon-cd
- python313Packages.colcon-coveragepy-result
- python313Packages.colcon-defaults
- python313Packages.colcon-devtools
- python313Packages.colcon-hardware-acceleration
- python313Packages.colcon-installed-package-information
- python313Packages.colcon-library-path
- python313Packages.colcon-metadata
- python313Packages.colcon-mixin
- python313Packages.colcon-notification
- python313Packages.colcon-output
- python313Packages.colcon-package-information
- python313Packages.colcon-package-selection
- python313Packages.colcon-parallel-executor
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-recursive-crawl
- python313Packages.colcon-ros-domain-id-coordinator
- python313Packages.colcon-test-result
- python313Packages.colcon-zsh
- python314Packages.colcon
- python314Packages.colcon-cargo
- python314Packages.colcon-cd
- python314Packages.colcon-coveragepy-result
- python314Packages.colcon-defaults
- python314Packages.colcon-devtools
- python314Packages.colcon-hardware-acceleration
- python314Packages.colcon-installed-package-information
- python314Packages.colcon-library-path
- python314Packages.colcon-metadata
- python314Packages.colcon-mixin
- python314Packages.colcon-notification
- python314Packages.colcon-output
- python314Packages.colcon-package-information
- python314Packages.colcon-package-selection
- python314Packages.colcon-parallel-executor
- python314Packages.colcon-python-setup-py
- python314Packages.colcon-recursive-crawl
- python314Packages.colcon-ros-domain-id-coordinator
- python314Packages.colcon-test-result
- python314Packages.colcon-zsh

---
### `aarch64-linux`
:x: 2 packages failed to build:

- python313Packages.colcon-argcomplete
- python314Packages.colcon-argcomplete
:white_check_mark: 43 packages built:

- colcon
- python313Packages.colcon
- python313Packages.colcon-cargo
- python313Packages.colcon-cd
- python313Packages.colcon-coveragepy-result
- python313Packages.colcon-defaults
- python313Packages.colcon-devtools
- python313Packages.colcon-hardware-acceleration
- python313Packages.colcon-installed-package-information
- python313Packages.colcon-library-path
- python313Packages.colcon-metadata
- python313Packages.colcon-mixin
- python313Packages.colcon-notification
- python313Packages.colcon-output
- python313Packages.colcon-package-information
- python313Packages.colcon-package-selection
- python313Packages.colcon-parallel-executor
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-recursive-crawl
- python313Packages.colcon-ros-domain-id-coordinator
- python313Packages.colcon-test-result
- python313Packages.colcon-zsh
- python314Packages.colcon
- python314Packages.colcon-cargo
- python314Packages.colcon-cd
- python314Packages.colcon-coveragepy-result
- python314Packages.colcon-defaults
- python314Packages.colcon-devtools
- python314Packages.colcon-hardware-acceleration
- python314Packages.colcon-installed-package-information
- python314Packages.colcon-library-path
- python314Packages.colcon-metadata
- python314Packages.colcon-mixin
- python314Packages.colcon-notification
- python314Packages.colcon-output
- python314Packages.colcon-package-information
- python314Packages.colcon-package-selection
- python314Packages.colcon-parallel-executor
- python314Packages.colcon-python-setup-py
- python314Packages.colcon-recursive-crawl
- python314Packages.colcon-ros-domain-id-coordinator
- python314Packages.colcon-test-result
- python314Packages.colcon-zsh

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- python313Packages.colcon-argcomplete
- python314Packages.colcon-argcomplete
:white_check_mark: 43 packages built:

- colcon
- python313Packages.colcon
- python313Packages.colcon-cargo
- python313Packages.colcon-cd
- python313Packages.colcon-coveragepy-result
- python313Packages.colcon-defaults
- python313Packages.colcon-devtools
- python313Packages.colcon-hardware-acceleration
- python313Packages.colcon-installed-package-information
- python313Packages.colcon-library-path
- python313Packages.colcon-metadata
- python313Packages.colcon-mixin
- python313Packages.colcon-notification
- python313Packages.colcon-output
- python313Packages.colcon-package-information
- python313Packages.colcon-package-selection
- python313Packages.colcon-parallel-executor
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-recursive-crawl
- python313Packages.colcon-ros-domain-id-coordinator
- python313Packages.colcon-test-result
- python313Packages.colcon-zsh
- python314Packages.colcon
- python314Packages.colcon-cargo
- python314Packages.colcon-cd
- python314Packages.colcon-coveragepy-result
- python314Packages.colcon-defaults
- python314Packages.colcon-devtools
- python314Packages.colcon-hardware-acceleration
- python314Packages.colcon-installed-package-information
- python314Packages.colcon-library-path
- python314Packages.colcon-metadata
- python314Packages.colcon-mixin
- python314Packages.colcon-notification
- python314Packages.colcon-output
- python314Packages.colcon-package-information
- python314Packages.colcon-package-selection
- python314Packages.colcon-parallel-executor
- python314Packages.colcon-python-setup-py
- python314Packages.colcon-recursive-crawl
- python314Packages.colcon-ros-domain-id-coordinator
- python314Packages.colcon-test-result
- python314Packages.colcon-zsh
