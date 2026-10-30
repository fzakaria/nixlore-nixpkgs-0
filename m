From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jq: 1.12.0 -> 1.13.0
Date: Fri, 30 Oct 2026 05:55:05 +0000
Message-ID: <580479.c6516062621@nixpkgs.nixlore.dev>
In-Reply-To: <580479@nixpkgs.nixlore.dev>
References: <580479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580479#issuecomment-6516062621
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580479`
Commit: [`3a1c30f0221ee66e72a75e7663be0c6982327cdf`](https://github.com/NixOS/nixpkgs/commit/3a1c30f0221ee66e72a75e7663be0c6982327cdf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a1c30f0221ee66e72a75e7663be0c6982327cdf..pull/580479/head))
Merge: [`1658e114184caa111c3e76e47a4d982af9893240`](https://github.com/NixOS/nixpkgs/commit/1658e114184caa111c3e76e47a4d982af9893240)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41010630634/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c9n5b5mg8xl6hlmgnxdrbsqp6hp6mgqn-python3.14-pysigma-pipeline-sysmon-2.0.0 \
  /nix/store/rnq9qnalyq9iipadv6bq4yz65pg672p6-nvfetcher-0.8.0.0 \
  /nix/store/097b8gn5g9rwvlp53awkjap9dqfyrbf4-python3.14-nvchecker-2.22 \
  /nix/store/dq6904bqw110w6g88jqx8bacdzrdaq5s-python3.14-pysigma-backend-sqlite-1.2.4-dist \
  /nix/store/cfinfhnkrj2c3jr7411mq1z2pnbjg89g-python3.13-pysigma-backend-crowdstrike-3.0.0-dist \
  /nix/store/8q5k10xpjnk5bkmv9wbrms29rfyvhg33-python3.14-pysigma-backend-splunk-2.1.0 \
  /nix/store/6irrxys5p40yfcnw2alfmdm0l5civsqk-python3.14-pysigma-backend-insightidr-0.2.4 \
  /nix/store/601a3msdb0kxnfhaxfhvcbsj7iqfx1pn-python3.13-pysigma-backend-crowdstrike-3.0.0 \
  /nix/store/myck47p9mnp8x4khsxi7w7qhqxh5cydi-python3.13-nvchecker-2.22-dist \
  /nix/store/lg4jspi3a9x0jjx7lap9gx927qkdzmw7-python3.13-pysigma-backend-loki-0.15.1-dist \
  /nix/store/shlzkwhyijbck9fvvidmvjp1920x62az-python3.14-pysigma-backend-qradar-0.3.3 \
  /nix/store/p63sd94pllxgy0rzy5s6478brv4c4pyr-python3.13-pysigma-backend-loki-0.15.1 \
  /nix/store/c0xlmyzmdw9mqip3mvfn65y1b94ik0q5-python3.14-pysigma-backend-crowdstrike-3.0.0-dist \
  /nix/store/sj0xlnn9hkp9qgz673lb71fiv57cid7y-python3.14-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/66cq2qjy4mgcps4q592jnnd5p93x5kq8-nvfetcher-0.8.0.0-doc \
  /nix/store/9x2pvnv308k8iw3zh7j8km2sb969ba2x-python3.13-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/1v8pbma00qf27km324ms7g0w1bvk313w-python3.14-pysigma-1.5.0-dist \
  /nix/store/g2spxx6bvwzpcqp0c17i29iv9qrj9v85-python3.14-nvchecker-2.22 \
  /nix/store/7m1v8m222inawil5cwn4bzyclhi90rj5-python3.14-pysigma-backend-loki-0.15.1 \
  /nix/store/6q7zqs7ha7zhcr7az6dn9npkcgi87q7z-python3.13-jq-1.13.0-dist \
  /nix/store/6snpal1sclk3fsd3d0350xccrmsfndwk-python3.14-pysigma-backend-sqlite-1.2.4 \
  /nix/store/d65rk3c9qihfv8smrjashdxj1b3yj7xb-python3.13-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/gh6v23b9vb3wq43pyil0w3yxnx4grx1j-nvfetcher-0.8.0.0 \
  /nix/store/5717a9gs675nad82z8wdqy7r8spd3p78-python3.14-pysigma-backend-splunk-2.1.0-dist \
  /nix/store/rwb5x9sf63lz3qqkyifyvmshdlhv96ck-python3.13-pysigma-pipeline-sysmon-2.0.0 \
  /nix/store/isiyf7whb73bvky2p3556ffvdvhhfb8n-python3.14-pysigma-backend-opensearch-2.0.3-dist \
  /nix/store/x5fi87zahsi1jwzqsf0ncrjdv4v0jbc1-python3.13-nvchecker-2.22 \
  /nix/store/k3giv0ckg3fay5fvvk8cbr0w5zrv2zn2-sigma-cli-3.1.0 \
  /nix/store/jj684grar50mq9bq69yiigxfiay0slj9-python3.13-pysigma-backend-insightidr-0.2.4-dist \
  /nix/store/ddjqdxsyvil2ynpdzq2f9qfzwxcvwfka-changedetection-io-0.53.6-dist \
  /nix/store/bp9pzhskx4ll8m8bzns8zzgikq6j6lbk-python3.14-jq-1.13.0-dist \
  /nix/store/fwgri3z4bqpcf5mbli0aqcvkfvkrs09k-python3.13-pysigma-backend-sqlite-1.2.4-dist \
  /nix/store/b1gcb3y81gfa81knalpxz69d72i92v6w-python3.14-nvchecker-2.22-dist \
  /nix/store/f0bahcb76fga2wfgpidcaqn9ksvlfdhd-python3.14-jq-1.13.0 \
  /nix/store/sanc3dn60qgfgjvprcq6frr9icszhxlc-python3.13-pysigma-backend-insightidr-0.2.4 \
  /nix/store/bh4dxxzlzjjp10i1j3ld58ksny17qlv3-python3.13-pysigma-backend-sqlite-1.2.4 \
  /nix/store/f11d47i1m3hrbj4mi0k7yi5x0kggchk5-python3.14-pysigma-backend-crowdstrike-3.0.0 \
  /nix/store/zsf0592paxc4q4dadji7023basc99wd1-urlwatch-2.29-dist \
  /nix/store/ah46dc3w56jhk8vrq1bn4dn5xkkw31pc-python3.13-pysigma-backend-qradar-0.3.3-dist \
  /nix/store/79mn3k9iriaj3q8a6cg4cb6z8jal1g7w-python3.13-pysigma-pipeline-sysmon-2.0.0-dist \
  /nix/store/h3rnp9i9imzlad90w46120qr9w66na75-python3.13-pysigma-backend-opensearch-2.0.3-dist \
  /nix/store/4hw6pnn7hdac6h4x6hlnr23fm5ywca55-python3.14-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/16zl0hkf2plnc5widj9vq4xd8rn9k8pq-python3.13-jq-1.13.0 \
  /nix/store/fgncp6lfdw0nk7jrlw51w5qk5k8jdzwf-python3.14-pysigma-backend-qradar-0.3.3-dist \
  /nix/store/wlxzlh7441l1ra8xfax52fsfr8145vpn-python3.14-pysigma-1.5.0 \
  /nix/store/kra0bhnmdbpxaqya37q2fxn3pw47xfg4-sigma-cli-3.1.0-dist \
  /nix/store/1r6xih0h7vl6kvf4n0g22615a28c0v5c-python3.13-pysigma-1.5.0-dist \
  /nix/store/2hkbfbly29bkmraw7snj2zzkf09g2l0c-python3.14-pysigma-pipeline-windows-2.0.1 \
  /nix/store/p874yxw35bk513jas2dchlapyznrq995-python3.14-nvchecker-2.22-dist \
  /nix/store/him6gfif05rk26nanzrvp2sdxhwm4klv-urlwatch-2.29 \
  /nix/store/jkxz5qqlsyr976q38nxb4zd07r4jcy6w-python3.13-pysigma-backend-opensearch-2.0.3 \
  /nix/store/d05vqcbjd3h3cla1c3lxmplbsmhnx9kb-python3.13-pysigma-backend-qradar-0.3.3 \
  /nix/store/2mm9719l887nsx1fvrb9m485b52hhw1i-python3.14-pysigma-backend-opensearch-2.0.3 \
  /nix/store/p7is1fdiwp9bnd3qhy763zsfgk08s0ny-python3.14-pysigma-backend-loki-0.15.1-dist \
  /nix/store/yd1mvkvfmcd6agd6xcyzldhcxn3lhrzw-python3.13-pysigma-pipeline-windows-2.0.1 \
  /nix/store/r2fc7mmpk77278wg36xfj6ml49w5m9pv-python3.14-pysigma-backend-insightidr-0.2.4-dist \
  /nix/store/d7fbl0n7kr2wb895xximzzjgk5wcmk8m-python3.13-pysigma-backend-splunk-2.1.0 \
  /nix/store/mqy9qzlhl0zw9p1icrw7xmjvwpj3l8n7-python3.13-pysigma-1.5.0 \
  /nix/store/426dqamxha2x1q82r4j8izhkv9ywry8g-python3.14-pysigma-pipeline-sysmon-2.0.0-dist \
  /nix/store/hh2i267jm0mi1jwm83vsfvadzpv833km-changedetection-io-0.53.6 \
  /nix/store/20nd6cpfb1fax5jdc6wj3ri9nkyhlcps-python3.14-pysigma-pipeline-windows-2.0.1-dist \
  /nix/store/31r27fvq6fb2z8dj04mjzrrcvaf16pqi-python3.13-pysigma-backend-splunk-2.1.0-dist \
  /nix/store/ji63wdgvwx60h09454bgk52dpxf6n4s7-python3.13-pysigma-pipeline-windows-2.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lsvzpx24q0r89vw1j917npjv94sya4kh-python3.14-pysigma-backend-insightidr-0.2.4-dist \
  /nix/store/5x0i3r8yjykfr4vgir8s8maxbn4q7bbx-python3.13-pysigma-backend-loki-0.15.1-dist \
  /nix/store/lx954wz6wi7g9a2yh33zqk5z38fqjpw1-python3.14-pysigma-backend-sqlite-1.2.4-dist \
  /nix/store/7zzaqcvnja5562pi4ijn67cyl054gi1y-python3.14-pysigma-backend-insightidr-0.2.4 \
  /nix/store/ly41syag58y6jz7922s1djvmqrax7v2y-python3.13-pysigma-backend-crowdstrike-3.0.0-dist \
  /nix/store/jymahblkwybbwffk8cspg4pw5phwwdic-python3.14-pysigma-backend-splunk-2.1.0-dist \
  /nix/store/045ksxf5wmfnqi5ii5b1jgs1g9i2w0ij-python3.14-pysigma-backend-loki-0.15.1-dist \
  /nix/store/nsmyp1qfk7k0yvshbd5hhzh9hnbr0da9-python3.14-pysigma-pipeline-windows-2.0.1 \
  /nix/store/pw6c49misfkjcx8wfpfdb4njh0dbzlkn-python3.13-pysigma-1.5.0-dist \
  /nix/store/b8ph7jc76dm43wrmk532j8xxfk95xqgc-python3.14-pysigma-backend-crowdstrike-3.0.0 \
  /nix/store/jgk81qs5g9jdivvfli15ayp4zcxpsm1y-python3.14-pysigma-1.5.0 \
  /nix/store/ygwama4pbb1fb5p0a7lczjn8w3hqkk5m-nvfetcher-0.8.0.0 \
  /nix/store/j97di83r732xyywgh33mvbjgjgycy6kw-python3.14-pysigma-backend-opensearch-2.0.3 \
  /nix/store/vwi0vnajm7ma4y5xwkxyv7xicd2k1cf7-python3.13-pysigma-backend-opensearch-2.0.3 \
  /nix/store/a530wn9sr25vkwnzp5rzrkw4gc3p59av-python3.14-pysigma-backend-qradar-0.3.3 \
  /nix/store/8nfmvdi1hrgwc942ngq28sp4qjhc139g-python3.14-pysigma-pipeline-sysmon-2.0.0 \
  /nix/store/qs67mqs37ynwg7p5ybypapyh7pndhhhc-python3.14-pysigma-pipeline-windows-2.0.1-dist \
  /nix/store/zal3farfnmqpdqgkc3k98a7kqrwlacpw-python3.14-pysigma-backend-opensearch-2.0.3-dist \
  /nix/store/bwyyjj5y7lkyc07kk9hh5258h6azgl1b-python3.14-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/z925ic7xqmxjqa47cfg8snrl731ap27g-python3.14-nvchecker-2.22 \
  /nix/store/hwhnw38jhszbc2py79hrpvjba4h2yznq-python3.13-pysigma-backend-insightidr-0.2.4-dist \
  /nix/store/wvq5b841r04w1g6zcmz5bxrfax274dsy-python3.14-jq-1.13.0-dist \
  /nix/store/5lyhvc5wv3j1db74wps4nnp21ca990di-python3.13-pysigma-backend-sqlite-1.2.4 \
  /nix/store/8zl8l9hx5vmpxyrgw4k7jx76zscaxbq0-python3.14-pysigma-pipeline-sysmon-2.0.0-dist \
  /nix/store/m5dx85bmvcnkzdwncai9zcb110sicppp-urlwatch-2.29 \
  /nix/store/gznsqw2w0a92d4dwkkks1zd9c7ar0ggb-nvfetcher-0.8.0.0 \
  /nix/store/1gvywpiiv8x66235cdffl71qs9wsnrjr-python3.13-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/zy142qmhabh2kqmqsy2kwr4y7y2b5kkk-python3.13-pysigma-1.5.0 \
  /nix/store/b4404qm83q49byi3kgj80linfmwlf3w1-python3.14-pysigma-backend-loki-0.15.1 \
  /nix/store/li50laiz27ckq2i2ayk3dp8xc55snpcw-python3.13-pysigma-backend-qradar-0.3.3 \
  /nix/store/nbssccpiwy5xl4vx5bi25j1cz7bxjg7y-changedetection-io-0.53.6-dist \
  /nix/store/q4ypw7yd26lnhkrjrxpcg9rzlkf3ihgc-python3.14-jq-1.13.0 \
  /nix/store/f5qjyw8jg56d1lv7fq8yh179pfrxp4fk-python3.14-pysigma-backend-splunk-2.1.0 \
  /nix/store/sgmb7safjia395v2878pjdjjy85gdw9c-python3.13-pysigma-backend-qradar-0.3.3-dist \
  /nix/store/qf3shvjhl52bjkg5axfx208yfr5iamly-changedetection-io-0.53.6 \
  /nix/store/brsyhyrgasb1l8icm59hmfm7ggpmqxb6-sigma-cli-3.1.0 \
  /nix/store/8ilps6ab13lgfl60mhzpd08rkvixpnpr-python3.14-nvchecker-2.22-dist \
  /nix/store/8g1jy01jqfljfhzf62zla33a49i7plwj-python3.14-nvchecker-2.22 \
  /nix/store/ywq7vk8y2mhnhskc579g1p7hqw1g5vk8-python3.13-pysigma-pipeline-sysmon-2.0.0 \
  /nix/store/wk95p53m7s0h0a296p3cxv93shwlvgjg-python3.13-pysigma-backend-splunk-2.1.0 \
  /nix/store/kjxf742zn0xyx5dx0hp0zr2lia98qyl3-python3.14-pysigma-backend-sqlite-1.2.4 \
  /nix/store/5x6j7qibgsc57fjkd7yn2384y23shnbr-python3.13-pysigma-backend-splunk-2.1.0-dist \
  /nix/store/zz95pw1jx2ikfffk0am48sq7cc93dhf8-python3.13-pysigma-backend-opensearch-2.0.3-dist \
  /nix/store/m2j4dsr3bics1whl3786481nyc0pnsc6-python3.13-pysigma-backend-crowdstrike-3.0.0 \
  /nix/store/3ldcf4amxwq5yiw59lrxzn6qw6cca251-python3.14-pysigma-backend-crowdstrike-3.0.0-dist \
  /nix/store/p06r08g0gr73p7vs1m2k6q9638gc0nyq-python3.13-nvchecker-2.22-dist \
  /nix/store/jak46in4r93f88pl9nvzh3c14vkw74ac-sigma-cli-3.1.0-dist \
  /nix/store/rkg2q5bvxpkq4b26q0fw81jhsscnm0q3-python3.14-pysigma-backend-qradar-0.3.3-dist \
  /nix/store/8if82ncglli0nvayry1pqcnp8aizpnd8-urlwatch-2.29-dist \
  /nix/store/7pzgf0dpc560scwmvrwyz8hdn8imfkr7-python3.13-pysigma-backend-sqlite-1.2.4-dist \
  /nix/store/4fnzi9c06xam9anz3lski2aih00y8gsi-python3.13-nvchecker-2.22 \
  /nix/store/6kq0j4lab6wicd6l5m35f0jwszh5g0yq-python3.13-pysigma-backend-loki-0.15.1 \
  /nix/store/3g6f3li3zz7l21v8zzc6r3kvmd38724d-python3.13-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/5nhm91m2hxzr9w7l7j76yn7mxrywr0b8-nvfetcher-0.8.0.0-doc \
  /nix/store/l8yz6di54jc5mwr123ryiv6czrb6n56b-python3.14-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/kpz078rlhrfqinzljxbqjk9579q8aydz-python3.13-pysigma-pipeline-sysmon-2.0.0-dist \
  /nix/store/zf325ccriqj3zpq06xxbyyrs8p63y2j0-python3.14-nvchecker-2.22-dist \
  /nix/store/syvblly1zpm6wgpk4789dr2790pw33lj-python3.14-pysigma-1.5.0-dist \
  /nix/store/00v8wqpds1yvi9b79jdh7flykl8249zv-python3.13-jq-1.13.0 \
  /nix/store/dyjb7hrdp6ak27zv5nynnb08lad23md4-python3.13-pysigma-backend-insightidr-0.2.4 \
  /nix/store/rn0wvr8zlkhxhf20igg8293wvrwi86y5-python3.13-pysigma-pipeline-windows-2.0.1-dist \
  /nix/store/i7lq0sqz6r5gbrnd1jvrfvj8pa22gs9r-python3.13-pysigma-pipeline-windows-2.0.1 \
  /nix/store/kh5r6iqbsv59jh6r4r5axhyh0kl7iaz9-python3.13-jq-1.13.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qx3bm2c3x1agyp63ql2lk0njzvdfxrji-python3.13-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/frng8pqxsaswjllvxji1hwcsfr5v3jjw-sigma-cli-3.1.0-dist \
  /nix/store/pdbjsba822mx8jynlgbk5x06wfsji2hc-python3.14-pysigma-pipeline-sysmon-2.0.0 \
  /nix/store/vv509xrs86nz8i4l4d1is97v0n099mph-python3.14-pysigma-backend-insightidr-0.2.4 \
  /nix/store/vl25pwvy7gw7yb3qax95a4bv0kv7brj7-python3.14-nvchecker-2.22 \
  /nix/store/l92p4l3mp2pqmc3ssjr3jdcg9wzlzqk8-python3.14-pysigma-backend-loki-0.15.1-dist \
  /nix/store/1vwcxl41bzmfcxb8zyr2ylvjknj6g3qk-python3.14-nvchecker-2.22-dist \
  /nix/store/sxrad70fc55s04ih7xilfi8lpypg5bhs-python3.13-nvchecker-2.22 \
  /nix/store/l855f919ssrfg96mg2vczaqa7cbqm3qr-python3.13-pysigma-pipeline-sysmon-2.0.0 \
  /nix/store/dw6sm6v1f79g4rqj1988x8ddr0064ag5-python3.13-pysigma-backend-loki-0.15.1 \
  /nix/store/1bgz3nvh7fgcqvcldqliv6r6r9bqn9hw-python3.13-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/3z3k3kww0w904i5rqhqghsrjkyrnw3ii-python3.14-pysigma-1.5.0-dist \
  /nix/store/fhynzpcvbx3p5m0pl8jvz2jd18320yf7-python3.13-pysigma-pipeline-windows-2.0.1-dist \
  /nix/store/wadc1k4v0a1qjixcf4nym06fydj9f72y-python3.13-pysigma-backend-sqlite-1.2.4 \
  /nix/store/y2zx6afbgjzkmc534gfvnmllg1z3vfvz-changedetection-io-0.53.6 \
  /nix/store/khl1d24nbjsb8q1q02j5virm1l2g724m-python3.14-pysigma-backend-crowdstrike-3.0.0-dist \
  /nix/store/wz1pvlr917mh6rphk24vhbcwv28ygw4c-python3.13-pysigma-backend-splunk-2.1.0 \
  /nix/store/jq1svmg6a5q3s4vy48ihzpv902ahkfyl-python3.14-nvchecker-2.22 \
  /nix/store/mm2z6v0mjds5lhk7yy0p9gwdi8gdqipp-python3.14-pysigma-backend-qradar-0.3.3 \
  /nix/store/cmxc2khg0dvrixc4r85vl90dkyk9j7zw-python3.14-pysigma-backend-opensearch-2.0.3 \
  /nix/store/l901j2krcgmfrq4hmcnxl8xgfkll083i-python3.14-pysigma-backend-splunk-2.1.0-dist \
  /nix/store/cph8z7ql59x98g2pvn92k63gww0fbn40-python3.13-pysigma-backend-sqlite-1.2.4-dist \
  /nix/store/driq976w2j2lwy7f4w4i1zjv16mg9nrz-python3.13-pysigma-pipeline-windows-2.0.1 \
  /nix/store/yklcgihai9iczrmiyshqvkljpd6p745r-python3.13-pysigma-backend-qradar-0.3.3 \
  /nix/store/x3j88xzkpz305khw1g4p2l1y3k1zqgb2-python3.13-pysigma-backend-loki-0.15.1-dist \
  /nix/store/mxbjhdn1jrhx2lyycmmw3m6zi5pmm4yl-python3.13-pysigma-backend-opensearch-2.0.3 \
  /nix/store/2y5qkfj7lms5baxd7920p6gv8vvkalc1-python3.14-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/93b611mg37kskbhn7vrji7cg623dms2j-python3.14-pysigma-backend-insightidr-0.2.4-dist \
  /nix/store/nmv4bdvabcwhp15sa70jkskv5113a94j-python3.14-pysigma-pipeline-windows-2.0.1-dist \
  /nix/store/263vk5a186bbvigpk89p2lad12yaz44c-python3.14-pysigma-backend-splunk-2.1.0 \
  /nix/store/cc20p23qrph6xhjrf8wq3rhkwry6ny8m-python3.14-pysigma-backend-opensearch-2.0.3-dist \
  /nix/store/r3v8lnabs0mxyxwhkh7q644wdqw7cr49-python3.14-pysigma-backend-sqlite-1.2.4 \
  /nix/store/gv5dz345y1s0yb8mi40gkaq6n2qhra6m-python3.14-pysigma-backend-loki-0.15.1 \
  /nix/store/fhjx961y904nl6bmfxbmmh2cpmvd9n37-nvfetcher-0.8.0.0 \
  /nix/store/kdxz9fhda12gv01cak0srx219lzr2rbg-python3.14-pysigma-1.5.0 \
  /nix/store/chy1kasp5din0mgwmp7nr4qcy06acyjh-python3.13-jq-1.13.0-dist \
  /nix/store/0pwvax3sa4mrhvhjfs973h6452abvpk0-python3.13-pysigma-backend-qradar-0.3.3-dist \
  /nix/store/ym1wzqdj81n95janl87w57nz34blscv7-python3.14-pysigma-backend-crowdstrike-3.0.0 \
  /nix/store/q1y1nrywgajkixm1krad0pj244q7lkia-python3.13-pysigma-1.5.0-dist \
  /nix/store/im299fyvshapsaz70h55fqga047a71vh-python3.14-nvchecker-2.22-dist \
  /nix/store/ql60in8jqps5k9bgmdjql32n9iprb58h-nvfetcher-0.8.0.0 \
  /nix/store/9nqh122gpkpwcf97wr299km9lpmj3cbf-python3.13-nvchecker-2.22-dist \
  /nix/store/0b9q4wbw7xag8wj6m17ga6zc7g8rnpip-python3.14-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/2a5rs89pxx0gb3q5p4y2nqx9ix65v2f3-changedetection-io-0.53.6-dist \
  /nix/store/lf3x95l7sclj0z4xwh1dsslravqlyimc-python3.13-pysigma-backend-crowdstrike-3.0.0-dist \
  /nix/store/2hk7s0a47m7ggwnbf1yb1r5d575xsi9p-python3.13-pysigma-backend-crowdstrike-3.0.0 \
  /nix/store/5xk4zvwpi6nxpkv4ywjlcs3k39k7kg3h-python3.14-pysigma-backend-qradar-0.3.3-dist \
  /nix/store/nlsh2lpl16bywp2ca3vy91z0zi4yxmhl-python3.13-jq-1.13.0 \
  /nix/store/9nx22hx93yhfqkj727a3vq3n28l9jq0l-python3.13-pysigma-backend-insightidr-0.2.4 \
  /nix/store/pyr1cdkv8kyjgi0n8vj357cjxclpqb9g-python3.14-pysigma-pipeline-sysmon-2.0.0-dist \
  /nix/store/474k7lzb72qffncry31c8caxwlzw9kzh-python3.13-pysigma-pipeline-sysmon-2.0.0-dist \
  /nix/store/if4r51yij10i1fh9hg6z0cjbfmy5d9jw-python3.14-pysigma-backend-sqlite-1.2.4-dist \
  /nix/store/nh4vmwa65kvs4zyp4a63ky3x04322xcy-python3.13-pysigma-backend-splunk-2.1.0-dist \
  /nix/store/q9amjbzn5m27r5bdp9zg3d24vay20rd9-python3.14-jq-1.13.0-dist \
  /nix/store/kdxgj4s1n9462rifnm221ib52yl97lg3-python3.13-pysigma-1.5.0 \
  /nix/store/g9fiaxv7ybdiildafwgwwcrdjycaxc4r-python3.13-pysigma-backend-insightidr-0.2.4-dist \
  /nix/store/i8cjafk9iqhm81kz9fsb2pllcyzpcxw2-urlwatch-2.29 \
  /nix/store/id72dqmxv5j17cv6vqfcmfh2wphs571k-sigma-cli-3.1.0 \
  /nix/store/5x9pha7ccgi6w49flg622273yaf4rdbh-urlwatch-2.29-dist \
  /nix/store/zvd5zjnzwcjn3ayq7j1hvs721vscawqx-nvfetcher-0.8.0.0-doc \
  /nix/store/ddm074vqd0pa4a0ik6l2ysjv3jahq4av-python3.14-jq-1.13.0 \
  /nix/store/bv8bim5vgwdvvjdbdmd0lzyc2z2r3q0k-python3.13-pysigma-backend-opensearch-2.0.3-dist \
  /nix/store/w06bn3n4lp6yvkaw6m9vrvj52jckl3ya-python3.14-pysigma-pipeline-windows-2.0.1
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- pacu

  :white_check_mark: 32 packages built:

- nvchecker
- nvfetcher
- haskellPackages.nvfetcher
- python313Packages.jq
- python313Packages.nvchecker
- python313Packages.pysigma
- python313Packages.pysigma-backend-elasticsearch
- python313Packages.pysigma-backend-insightidr
- python313Packages.pysigma-backend-loki
- python313Packages.pysigma-backend-opensearch
- python313Packages.pysigma-backend-qradar
- python313Packages.pysigma-backend-splunk
- python313Packages.pysigma-backend-sqlite
- python313Packages.pysigma-pipeline-sysmon
- python313Packages.pysigma-pipeline-windows
- python314Packages.jq
- python314Packages.nvchecker
- python314Packages.pysigma
- python314Packages.pysigma-backend-crowdstrike
- python314Packages.pysigma-backend-elasticsearch
- python314Packages.pysigma-backend-insightidr
- python314Packages.pysigma-backend-loki
- python314Packages.pysigma-backend-opensearch
- python314Packages.pysigma-backend-qradar
- python314Packages.pysigma-backend-splunk
- python314Packages.pysigma-backend-sqlite
- python314Packages.pysigma-pipeline-sysmon
- python314Packages.pysigma-pipeline-windows
- sigma-cli
- python313Packages.pysigma-backend-crowdstrike
- urlwatch
- changedetection-io

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pacu

  :white_check_mark: 32 packages built:

- nvchecker
- nvfetcher
- haskellPackages.nvfetcher
- python313Packages.jq
- python313Packages.nvchecker
- python313Packages.pysigma
- python313Packages.pysigma-backend-crowdstrike
- python313Packages.pysigma-backend-insightidr
- python313Packages.pysigma-backend-loki
- python313Packages.pysigma-backend-opensearch
- python313Packages.pysigma-backend-qradar
- python313Packages.pysigma-backend-splunk
- python313Packages.pysigma-backend-sqlite
- python313Packages.pysigma-pipeline-sysmon
- python313Packages.pysigma-pipeline-windows
- python314Packages.jq
- python314Packages.nvchecker
- python314Packages.pysigma
- python314Packages.pysigma-backend-crowdstrike
- python314Packages.pysigma-backend-elasticsearch
- python314Packages.pysigma-backend-insightidr
- python314Packages.pysigma-backend-loki
- python314Packages.pysigma-backend-opensearch
- python314Packages.pysigma-backend-qradar
- python314Packages.pysigma-backend-splunk
- python314Packages.pysigma-backend-sqlite
- python314Packages.pysigma-pipeline-sysmon
- python314Packages.pysigma-pipeline-windows
- sigma-cli
- python313Packages.pysigma-backend-elasticsearch
- urlwatch
- changedetection-io

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pacu

  :white_check_mark: 32 packages built:

- changedetection-io
- haskellPackages.nvfetcher
- nvchecker
- nvfetcher
- python313Packages.jq
- python313Packages.nvchecker
- python313Packages.pysigma
- python313Packages.pysigma-backend-crowdstrike
- python313Packages.pysigma-backend-elasticsearch
- python313Packages.pysigma-backend-insightidr
- python313Packages.pysigma-backend-loki
- python313Packages.pysigma-backend-opensearch
- python313Packages.pysigma-backend-qradar
- python313Packages.pysigma-backend-splunk
- python313Packages.pysigma-backend-sqlite
- python313Packages.pysigma-pipeline-sysmon
- python313Packages.pysigma-pipeline-windows
- python314Packages.jq
- python314Packages.nvchecker
- python314Packages.pysigma
- python314Packages.pysigma-backend-crowdstrike
- python314Packages.pysigma-backend-elasticsearch
- python314Packages.pysigma-backend-insightidr
- python314Packages.pysigma-backend-loki
- python314Packages.pysigma-backend-opensearch
- python314Packages.pysigma-backend-qradar
- python314Packages.pysigma-backend-splunk
- python314Packages.pysigma-backend-sqlite
- python314Packages.pysigma-pipeline-sysmon
- python314Packages.pysigma-pipeline-windows
- sigma-cli
- urlwatch
