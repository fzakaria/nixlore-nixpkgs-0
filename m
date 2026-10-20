From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-servicebus: 7.14.3 -> 7.15.0
Date: Tue, 20 Oct 2026 02:21:55 +0000
Message-ID: <575310.c6281839399@nixpkgs.nixlore.dev>
In-Reply-To: <575310@nixpkgs.nixlore.dev>
References: <575310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575310#issuecomment-6281839399
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575310`
Commit: [`d9f069570dcc26d5933dcbafcf2961174078d890`](https://github.com/NixOS/nixpkgs/commit/d9f069570dcc26d5933dcbafcf2961174078d890) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9f069570dcc26d5933dcbafcf2961174078d890..pull/575310/head))
Merge: [`9852c06cf93095b9ac173d7c984d8b4acbdd4539`](https://github.com/NixOS/nixpkgs/commit/9852c06cf93095b9ac173d7c984d8b4acbdd4539)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39343700080/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9j1ff1zdjwsi54wqpvhb5f252k5v0vgx-inventree-1.5.6-dist \
  /nix/store/izlg47ck3wg8lksjp18bn8i53f528mj1-python3.14-flower-2.2.0 \
  /nix/store/ab477w9j6axh9z40q8dbxb4l6i0hwzrv-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/h9wfqi6gmk390q0z83x1vjlrqdsk9ix0-python3.14-celery-redbeat-2.4.2-dist \
  /nix/store/r2c7sfay601iw353jdc3xa31k4kd1mbb-python3.13-celery-singleton-0.3.1-dist \
  /nix/store/k218bbak2kvwwzi40x6v9s28669y1mny-python3.13-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/2qf1qpxdizf8a57gb4p9aawnl15pyv71-python3.14-azure-servicebus-7.15.0-dist \
  /nix/store/s8f8w1bv0ws9i84jw8k8kzfvksdbwvhh-python3.14-django-structlog-10.1.0-dist \
  /nix/store/avhfsm7myn47z2qpn08z9fh13mkx4h6g-python3.14-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/lwy15aaqr3pr7hjc62vfz3b45m6qv5k3-python3.14-django-google-analytics-app-6.0.0 \
  /nix/store/jhh2j0yd3inbg1fj921lzdyl1mwl91vy-python3.13-celery-redbeat-2.4.2-dist \
  /nix/store/1fh4aqafyddfznsgfcv6zwa2isdp8a39-python3.13-django-google-analytics-app-6.0.0 \
  /nix/store/cx3w86hd3hd9m357003lkgj3lbggrzqy-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/ibq6p6ch2sapqnvkinya80pch4kpbqfw-python3.14-celery-5.6.3-dist \
  /nix/store/smc31r194pqbp4gni54ywbc7m65xhg2d-python3.14-celery-batches-0.11 \
  /nix/store/yakdkksjqpc2g2yj9xnrrx95231xdf4p-python3.13-pytest-celery-1.3.0-dist \
  /nix/store/hzyyjgxazja4if500q2pyi79s1shrxdl-python3.13-djmail-2.0.0 \
  /nix/store/ws63b6cjdg9800pgd385s8p8agngr1s0-python3.13-flower-2.2.0 \
  /nix/store/qph03yqd21np5jc1spvvb6sx31qc98d5-python3.14-nameko-2.14.1-dist \
  /nix/store/zv4bnbg15ns2czdhjl955q3z8d8qx6gh-lasuite-meet-1.35.0-dist \
  /nix/store/jam0jw1x8j7widg0mz445wf100jcp49l-python3.13-django-celery-email-3.0.0 \
  /nix/store/zdiqbhsxy9vafz5vzy0mp6q5gbh72ns8-weblate-2026.9.1 \
  /nix/store/lk0k9vqnyxha6w26jljs9x18n6lf7dgc-python3.13-nameko-2.14.1-dist \
  /nix/store/ibaakpv6w3dkhf01w7ilbapbv5nwb7k6-python3.14-django-celery-beat-2.9.0-dist \
  /nix/store/nm7y9hgjcndbmhbmaj2s91ny80wm5bpd-paperless-ngx-3.3.2 \
  /nix/store/jn5gkhaidizmwcs0y9h6425ak3am0dic-python3.14-dvc-task-0.40.2-dist \
  /nix/store/jsh9b5jagf6z45gb2cxbinnmklx4jqv2-python3.14-nameko-2.14.1 \
  /nix/store/1rb5riadk3a5kr57xl1d1ph4bq9f4l6q-python3.13-kombu-5.6.2 \
  /nix/store/x3apz4m7xgykmybcf2afmfklcpd4bw4a-python3.14-celery-5.6.3 \
  /nix/store/nkfsa51m3pb5v6mhrwbjr48ac8rvfxxp-python3.13-django-celery-results-2.6.0-dist \
  /nix/store/1sfmgzrpa8mx0khp9ygfshk3sg135kxz-python3.14-celery-batches-0.11-dist \
  /nix/store/ahknmbf337rvjk7nzws6pajdilsciacc-python3.13-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/bcw7qv7hd7c0pgkkv0mrlj0733myxmjf-python3.14-django-lasuite-0.0.29-dist \
  /nix/store/mcwani8m9vh03fcrav8kmaybn7nb67pm-mediagoblin-0.15.0 \
  /nix/store/b9njs6wmr408bi119ygn4ld8jh9ilw6x-pretix-2026.8.0 \
  /nix/store/brhj55jplyl76fkyb76k69qwlnsq72yc-python3.13-django-structlog-10.1.0 \
  /nix/store/z1qdicf1zmvx5wgckj7lyc55bhv642g4-python3.14-azure-servicebus-7.15.0 \
  /nix/store/nvy18c7hzcbf05099rxxbxxi2dqm1wc8-lasuite-drive-0.19.0-dist \
  /nix/store/gq5cl95id6lzik2g7b6y4lmbbg3snlgl-python3.14-django-celery-email-3.0.0-dist \
  /nix/store/5dzmihp2f4aqdyd9m9jhihq6jh66ad2s-python3.13-djmail-2.0.0-dist \
  /nix/store/ps2smm397kxz8s1l1df7v5x865lkdq0s-python3.13-kombu-5.6.2-dist \
  /nix/store/19x1xwc99wqgwl8m5jrasdn52gyvpm2z-python3.14-swh-scheduler-3.3.2 \
  /nix/store/xjaidmzb35vgj5ng2c0gxr1mma1xfsfh-python3.14-djmail-2.0.0-dist \
  /nix/store/gldagy9pacah9s1bwqv3xg09bh64kpa5-python3.14-django-celery-results-2.6.0-dist \
  /nix/store/gilm6kaa7pffir5zgz7fl54b1kwfhbp1-python3.13-django-celery-results-2.6.0 \
  /nix/store/d0bi4wch2il27iymzij8kwivv05kndw6-python3.13-django-structlog-10.1.0-dist \
  /nix/store/87q147xj3vnh9c9i1q8cdpgwv71hvlmg-python3.13-flower-2.2.0-dist \
  /nix/store/v1v1inwk8vl439rlh4nr8y41i8rsafh2-inventree-1.5.6 \
  /nix/store/q3hwijp63sywjysrrvi52awmpv992sdq-python3.14-pytest-celery-1.3.0-dist \
  /nix/store/wnl8cm489v3icbqjf2601q5dc8li8psn-python3.14-opentelemetry-instrumentation-celery-0.64b0 \
  /nix/store/rdq1fdj3ay26a3411rrkf9prqdk2xbg2-python3.13-azure-servicebus-7.15.0-dist \
  /nix/store/pgkv9vgr0wgsbm51zd0vykd58nai75lf-python3.13-celery-singleton-0.3.1 \
  /nix/store/47ja4alrlsn602z8xgwz4vmvijbn5i9l-python3.14-celery-singleton-0.3.1-dist \
  /nix/store/q4szqv4gahv5rd791vzgzlfw3r2mwv15-python3.13-nameko-2.14.1 \
  /nix/store/nqm6s8s16dv1fbnrn41gi7346wv57sg8-python3.14-kombu-5.6.2-dist \
  /nix/store/rb5xz9637619mvvldp4nn5vy8l65kfrh-python3.13-django-lasuite-0.0.29-dist \
  /nix/store/2xzf9x13h116m1dnrh9p9ksq05qk3wiy-python3.13-celery-5.6.3 \
  /nix/store/laqyfapqg4v4lj1ffg9kbarfajsfsy5h-lasuite-drive-0.19.0 \
  /nix/store/52jqqpsqpq1c4svks61v0d07gb9p3k86-python3.14-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/x1nvmgfzf4sgzac6ycsz4av9cf408xph-python3.14-django-google-analytics-app-6.0.0-dist \
  /nix/store/wdwxy4rh2jbxgqn039f5yfvh3nkc1cdj-python3.13-opentelemetry-instrumentation-celery-0.64b0-dist \
  /nix/store/cdz6jnva6v36r60yy8k58lmq6q11g2m5-lasuite-docs-5.7.0-dist \
  /nix/store/cfr4gbkb3myx1cz5wn31iv8xhlbv8kqh-pretalx-2026.2.1 \
  /nix/store/v7vxccgkmqrw2bqdfprfjzsifracjffp-python3.13-pytest-celery-1.3.0 \
  /nix/store/qf2lca1x5ki28wcrwl7xv7lbndg1c5ls-pretalx-2026.2.1-static \
  /nix/store/6dh3pamnsax856wfqdg4s968hcb3870r-python3.13-azure-servicebus-7.15.0 \
  /nix/store/9b6pb3xd5vj7g6x6rbaxgk782i906yzr-python3.14-djmail-2.0.0 \
  /nix/store/yvzyxy4gjkyjrx5abp7ahb2pl94ljcbs-paperless-ngx-3.3.2-dist \
  /nix/store/pnv82pw68psnjqgjjn0r0ld0wyz4x1vm-python3.13-django-celery-beat-2.9.0 \
  /nix/store/4vw2ra1dnj065wmz0k444h0bn9lym5ps-python3.13-celery-redbeat-2.4.2 \
  /nix/store/1ghc3g5fxrq39w6l578ipmlhby11i601-python3.14-celery-redbeat-2.4.2 \
  /nix/store/8cmaj0292dzn8754jfz5lx811i6x9isj-weblate-2026.9.1-static \
  /nix/store/c398b6aj3xi652x49i5h1fpgl16g9kph-python3.14-pytest-celery-1.3.0 \
  /nix/store/4kwx602lw1bfsqxc42hk5zs0v5cv1gkp-python3.14-django-celery-results-2.6.0 \
  /nix/store/xnsyn6pl34jjci723w06inl6l3b10j92-python3.14-celery-singleton-0.3.1 \
  /nix/store/8lb4fzmjls9ja2yw09qzxh36c7imx4cv-python3.14-django-celery-beat-2.9.0 \
  /nix/store/wz6z1797cfk2vfggjyp3lx3p7683d1bi-python3.13-tenant-schemas-celery-5.0.0-dist \
  /nix/store/pmnh47y7767m68arxykgzjm3cpm5a5ka-python3.13-tenant-schemas-celery-5.0.0 \
  /nix/store/ij0nvkin7g1jay4rg3kz53nq1aw36msf-python3.14-django-lasuite-0.0.29 \
  /nix/store/rm88gjn0ih1xprmib0ji8brgc8cr93y4-python3.13-celery-5.6.3-dist \
  /nix/store/9442zwrm590rv3z3isv8qwn5105f95mj-python3.13-django-lasuite-0.0.29 \
  /nix/store/6y0cw9dlm9s0sji4zfk31kq5hv3sicv9-python3.13-dvc-task-0.40.2-dist \
  /nix/store/zk9rj5vdffqdrbr1xz92ddl8m7sd53yy-pretalx-2026.2.1-dist \
  /nix/store/bbhndb6l6d6lfr8kll7cyls4z8k253ch-python3.14-kombu-5.6.2 \
  /nix/store/czlk4aryrjb4laplpgdvysxc4x3fl920-python3.13-celery-batches-0.11-dist \
  /nix/store/99f9jcwa590z12fzzsrlmwdkdanbwgrm-python3.13-celery-batches-0.11 \
  /nix/store/rh7x4d7y4j1gk2l4z4rrymqmwnprxb1l-python3.14-tenant-schemas-celery-5.0.0 \
  /nix/store/jjbj0j4zyvg7a3f8ky0hyyf9q3jwcb7b-mediagoblin-0.15.0-dist \
  /nix/store/543k2kfadlyal7kafjn79i23rqpv92yn-python3.14-tenant-schemas-celery-5.0.0-dist \
  /nix/store/r88gcpa5gapdr8j0fhbpsppfpigd7i8f-python3.14-django-celery-email-3.0.0 \
  /nix/store/flc6jpbbzda54zvwzcabkl06zjp8ygkd-lasuite-docs-5.7.0 \
  /nix/store/ps1bd5aavzf5ii03213v28wgnzkyd1z7-python3.13-django-celery-beat-2.9.0-dist \
  /nix/store/g84i5xyjfa6fm41b3d7ynjy6bjxb33n4-python3.14-opentelemetry-instrumentation-celery-0.64b0-dist \
  /nix/store/2clamrbns0i3hr8sschmss8al3xjfgrf-lasuite-meet-1.35.0 \
  /nix/store/fdl2nlax18l3agn5154yb52km83an70g-python3.13-opentelemetry-instrumentation-celery-0.64b0 \
  /nix/store/yb3a70ndp3ycp36c2aawxqfwhb52wc3z-python3.13-django-celery-email-3.0.0-dist \
  /nix/store/88w5pd8bi7k61iafcmyz67wqj3whk8y8-python3.13-django-google-analytics-app-6.0.0-dist \
  /nix/store/z4zlrlfix933vh0mja022qb58x9avyzy-python3.14-flower-2.2.0-dist \
  /nix/store/lps5ckp0gk6iyicd2jiavfg0nj66xd37-python3.14-dvc-task-0.40.2 \
  /nix/store/k06ks1w9c6qv2wadaa89ikwwwpgbbf1d-pretix-2026.8.0-dist \
  /nix/store/nfjz4v35lx9jbn1k4vr1yw6hqm3v6jiz-weblate-2026.9.1-dist \
  /nix/store/1rg9w7kjjz71aiaqpm8dirf6srmgyz0g-python3.13-dvc-task-0.40.2 \
  /nix/store/p5fc7gbrrkv8nb18m4wxw0n00smkwh39-python3.14-django-structlog-10.1.0 \
  /nix/store/jkmbkjkiydalc1y315nqw10bzkaih8li-python3.13-swh-scheduler-3.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/89x5vyslrwyqmkdnsc13lx0yn3bfa2q2-python3.13-django-lasuite-0.0.29-dist \
  /nix/store/3v3qjmr4wk0an03595qsv2h7a7734cp0-python3.13-nameko-2.14.1 \
  /nix/store/cng1x19api3h21i75al1ms1a33a9d82g-paperless-ngx-3.3.2 \
  /nix/store/yb0779nxnphns19xhjzdrmy595r01w39-python3.13-django-lasuite-0.0.29 \
  /nix/store/jwr4mnyj5cnns66iviq0cd10vjmw1qrl-lasuite-docs-5.7.0 \
  /nix/store/y0fmxnzhfkpiivry4l4wz46mgplniylv-python3.14-azure-servicebus-7.15.0 \
  /nix/store/7sv3b87bj5yi2sqmvar9ni3apf22llpw-python3.13-celery-singleton-0.3.1 \
  /nix/store/y2by3w54xqj68ssh1rxqz5d9mzx09fz0-python3.14-kombu-5.6.2-dist \
  /nix/store/75amhaq1pwdix4igrslvkyjx1z3bbalp-python3.13-djmail-2.0.0 \
  /nix/store/v38b97223ll8x8pzl7p6q71ba1q9gv9h-python3.13-pytest-celery-1.3.0 \
  /nix/store/gadh7myg3xdr31mnzh5g3z6s13p54y0a-python3.13-tenant-schemas-celery-5.0.0-dist \
  /nix/store/8nw1kb8kjsjxcnl1q5vy1jmvbby8lz2g-python3.14-azure-servicebus-7.15.0-dist \
  /nix/store/dcbyf1ifjm8aqgj9dlhp88x7fvpa3kyf-python3.14-django-google-analytics-app-6.0.0 \
  /nix/store/58f8nkjc2p3hk4chw5iza68l1gd0yih9-python3.14-django-lasuite-0.0.29 \
  /nix/store/axzdkqhkslg8vzbkmdmnq9nsxyrivpml-python3.14-djmail-2.0.0-dist \
  /nix/store/5lcr20xklnjsb0ag20khbpg7y570ygpc-weblate-2026.9.1-static \
  /nix/store/1bf0cnpli2vcyil2shbisrg607v4bvs1-python3.13-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/7m2yphs1r8qj9iidc9a0cc5kixps870i-python3.14-dvc-task-0.40.2 \
  /nix/store/pzs3n665b9w6nxgppfsnjl43lq3j95y0-python3.14-tenant-schemas-celery-5.0.0 \
  /nix/store/xvj75rimz95pnnqq4pk2cmhwnfbcdjqh-python3.13-django-celery-email-3.0.0-dist \
  /nix/store/3fmbbcq5a9g8i9468avrz0441nnmkr60-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/k2fw4qdilq6ry4b5hlllg3j3lnphs67y-python3.14-djmail-2.0.0 \
  /nix/store/x40k3ifxhy8476pi8ajpzkxrysrwslpr-python3.14-celery-redbeat-2.4.2 \
  /nix/store/1n56r4anh4vp6qa87cnm8969mzgyl96j-lasuite-docs-5.7.0-dist \
  /nix/store/80akkc53gjv7qjly42xxjrwdza91ydc4-python3.13-django-celery-email-3.0.0 \
  /nix/store/sxm5qll0wspb7xg5478c5wb8cmggcxzv-python3.13-django-celery-beat-2.9.0-dist \
  /nix/store/4xv0rs40zwlccbf3r1c9z13ggx0csv33-lasuite-drive-0.19.0 \
  /nix/store/fimh886p5iahb5cbf32w87a6ywfsa51y-python3.13-djmail-2.0.0-dist \
  /nix/store/n61zsck2lsigw1ssgczj45j8y8hp7ixc-python3.13-django-structlog-10.1.0-dist \
  /nix/store/ynp9xd8552z42fa5xv0zccr5hxy8imva-pretalx-2026.2.1-static \
  /nix/store/mcsyv28fg314fh1kcgckfqvzghdvaqk6-python3.13-dvc-task-0.40.2-dist \
  /nix/store/1wdbgz1lh9mdwjyykz8b0jlf35029zkw-lasuite-drive-0.19.0-dist \
  /nix/store/wfgdk44ysaf74k6j889lcl8nxb01xyxx-python3.14-nameko-2.14.1-dist \
  /nix/store/pdifq8zl9xbzdcck4lrchjvh8n7an1l1-python3.13-celery-redbeat-2.4.2-dist \
  /nix/store/fr509q4p43p847272n8lb0r5iv549lfc-python3.14-opentelemetry-instrumentation-celery-0.64b0 \
  /nix/store/qqf7rrb8p3bf846hq28bxz95z4m6xl0h-python3.13-celery-singleton-0.3.1-dist \
  /nix/store/34vs6x224y59aprym3m58k8r30hg2qy9-python3.14-pytest-celery-1.3.0 \
  /nix/store/psrwvdf6axyxxf9yy9pwclw3xrblfwa5-python3.14-pytest-celery-1.3.0-dist \
  /nix/store/imr9viq0vlicdaq9ac95sgha4agyqhca-python3.14-django-celery-beat-2.9.0 \
  /nix/store/17iplm0w62cgvx6l3b900ksjqa4y39ld-inventree-1.5.6 \
  /nix/store/ng5x0ndxw9kjj5vk4g4x6889bj0mfdsw-inventree-1.5.6-dist \
  /nix/store/7252dzc3lvy3m92cwfv2bqzvbdhwxx6n-python3.13-flower-2.2.0-dist \
  /nix/store/j0vx5vgdhx364k9hz2sbls4zj3q57i0p-python3.13-azure-servicebus-7.15.0-dist \
  /nix/store/ad266yd2h3jbzhmg15gvi796j1djzlrn-pretix-2026.8.0-dist \
  /nix/store/p4y3clpnglzwqx4586zd415dvr25rizk-python3.14-celery-5.6.3-dist \
  /nix/store/wjxyhh8yzrzhnkjjzf3kxlsp8bh0552j-python3.14-celery-batches-0.11 \
  /nix/store/hd3sg51s3njqxnsfbhsmnw8shdzngig6-python3.13-celery-5.6.3 \
  /nix/store/qkc87kwbbc8v19g6vf8anp73dqw1z3xg-lasuite-meet-1.35.0 \
  /nix/store/fpxahvyy6pi9qkal4znlv47rgzpm6gzy-python3.14-flower-2.2.0 \
  /nix/store/ygzwfhwcq840856i51akdny2bwb450i3-python3.14-django-structlog-10.1.0-dist \
  /nix/store/ipc52syn9yaypfi1p0h23fi42cfqlvdr-python3.14-django-structlog-10.1.0 \
  /nix/store/g5ci06i0p2pm6nvsrmpx66ps3j7f6k3g-python3.13-celery-batches-0.11 \
  /nix/store/mr3kvwpc614612fdzlh4bwahh4s5hnh9-python3.13-kombu-5.6.2 \
  /nix/store/62s4bzbkgfdsnay0fs2xf8xgqjcwzj0w-python3.14-django-celery-beat-2.9.0-dist \
  /nix/store/9klxfkpwxf5wr9swrx8d8wjy8g7sg2l5-pretix-2026.8.0 \
  /nix/store/gcf7lyplgwy09g5y97wvhhx8dhd4qkci-python3.14-kombu-5.6.2 \
  /nix/store/ib0hi3p9gj8in8dymv6ggdmfdvg4g52c-python3.14-opentelemetry-instrumentation-celery-0.64b0-dist \
  /nix/store/8ljpf6ljl39pr4zc0fgvif76prki9cnz-python3.14-celery-5.6.3 \
  /nix/store/618s6igjkgxna99w58jrjzczyfgrdf1h-mediagoblin-0.15.0-dist \
  /nix/store/pqgh5wy6qkr5mlim2ijgmbyhibmip124-python3.13-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/0666p3gziki0hf1bmrz8f28anjij8nh4-pretalx-2026.2.1-dist \
  /nix/store/xsgp17qlzj3zzhd2g2sbwj8y2h5nywz3-python3.13-swh-scheduler-3.3.2 \
  /nix/store/7wj1cmmbylj76k9jmn7hjvjkdwq9xnb7-python3.14-swh-scheduler-3.3.2 \
  /nix/store/ah9r5877yqaw7xadq9s4wqqlrc3wphqc-python3.14-dvc-task-0.40.2-dist \
  /nix/store/rbg8v5v48n9vqxzwsmwcwllcz9z0fkbr-python3.13-opentelemetry-instrumentation-celery-0.64b0 \
  /nix/store/9759r8wxm7y8zanvspsqbvp6h1krrb8h-python3.14-celery-redbeat-2.4.2-dist \
  /nix/store/yxww0w73k65dc9dqggimcb775gv5f656-python3.14-django-celery-email-3.0.0 \
  /nix/store/rdyrgxbncgkg4acgvgkn5szgfdrmqw3i-python3.14-celery-singleton-0.3.1-dist \
  /nix/store/g7j0zkbq1ibpg2sp97vfq4qh1j7kvx9z-paperless-ngx-3.3.2-dist \
  /nix/store/4a6jlkrfcp6nqsq2v1kz4xcsqa01wcg0-python3.14-django-celery-results-2.6.0 \
  /nix/store/81h37hmd2nk5m9bi2d3qd616ncxm7jz3-python3.13-django-structlog-10.1.0 \
  /nix/store/5x8g7ha0nqz4zcq59grpia18kc2f79y5-lasuite-meet-1.35.0-dist \
  /nix/store/yhahl0lw7qx2lx64685smyn626lbb7l4-pretalx-2026.2.1 \
  /nix/store/f6vi2140xc9lrkq2cy1pz41bvn80wd3i-python3.13-kombu-5.6.2-dist \
  /nix/store/wa8sflz5x77ibavkc1hl2wwnhai4di7q-python3.14-django-lasuite-0.0.29-dist \
  /nix/store/9g2pm1jdn7laa7vz3z70mxwq9vi4gzrd-python3.13-celery-5.6.3-dist \
  /nix/store/rkqhba2agjjn77z7q9xg3l8cf16m1n0z-python3.14-django-celery-email-3.0.0-dist \
  /nix/store/aqg77l2bijq0bdnjll1a7g4mm7dwsaly-python3.14-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/rg6j170lalkqq99njpnprwdmlxx7pnbq-python3.14-django-celery-results-2.6.0-dist \
  /nix/store/7wbzk5q8a9bhg6v8b4aq6rjyj8dkx2ww-python3.13-flower-2.2.0 \
  /nix/store/hfmxkz0azgyc66fzzbnqkynk518h99vk-weblate-2026.9.1 \
  /nix/store/rsvnnzps2ix0wpqz1n2lw4ay13kkar51-python3.13-django-google-analytics-app-6.0.0 \
  /nix/store/068f0x1phic23xfax4pxbsrygyfwk0fd-python3.13-django-celery-results-2.6.0 \
  /nix/store/zk02qcbmw8a0wbmwfaafjpdqrvpqynpd-python3.13-pytest-celery-1.3.0-dist \
  /nix/store/41hmcpysg3ijf6n1i4nbpkx8hg7rlqpk-python3.14-tenant-schemas-celery-5.0.0-dist \
  /nix/store/r2mz0zg9y71sb1vyqhaw23r0pynv737b-python3.14-django-google-analytics-app-6.0.0-dist \
  /nix/store/82jgcas2jddxci2ka3fm30qf9cs8ys48-python3.14-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/pks9n6z9zhzr80397dwbssn2qmlilgvg-python3.13-celery-batches-0.11-dist \
  /nix/store/xjx1sm5z3ghvbnb4gsy1wbyh4d6p4hc8-python3.13-dvc-task-0.40.2 \
  /nix/store/sdi6g23nr2pi67fh3vpja91lm86x5j1v-python3.13-tenant-schemas-celery-5.0.0 \
  /nix/store/zprhsqh4n8f53q6wds02ijljfsyr1gb4-python3.13-celery-redbeat-2.4.2 \
  /nix/store/fpi1v54gg3srzvq0446fx6n8gcp0ja3f-python3.14-flower-2.2.0-dist \
  /nix/store/jgcrmwvjnh6vcyyyzfd1d89gg9x3jqf0-python3.13-django-celery-beat-2.9.0 \
  /nix/store/69kinq0rwsswl6wmf95jr1pnxv0x08xw-python3.13-azure-servicebus-7.15.0 \
  /nix/store/pxgd6jayjavsvz4726z5gfja7v4lrs8w-weblate-2026.9.1-dist \
  /nix/store/ynkw5x8n176il67w3hjydlqvrryl7v5r-python3.14-nameko-2.14.1 \
  /nix/store/3rghf856l9rd4yil1x0ndq73a94mhh88-python3.13-nameko-2.14.1-dist \
  /nix/store/n42dkbja59bxrdp7hwg93an4khgk5d4y-python3.14-celery-singleton-0.3.1 \
  /nix/store/2jb6v41cvc6gyhx06xlsb6kml7vr2wdd-python3.13-django-celery-results-2.6.0-dist \
  /nix/store/mkbb6n0x5mjqch20s8gjid60afspiqva-mediagoblin-0.15.0 \
  /nix/store/bwx3qmxc27nff49jmjnpd369z276pscs-python3.13-opentelemetry-instrumentation-celery-0.64b0-dist \
  /nix/store/21g4ng5hjla4d53hdva75j8d24zvgh8s-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/f52380c88sv21z2gk3lxvlvgqm45cm72-python3.13-django-google-analytics-app-6.0.0-dist \
  /nix/store/i8r57wil37a5mz5xdv875bk0876s1l2c-python3.14-celery-batches-0.11-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bmz0f97j3l0435yl61avy27qz0v5zk28-python3.13-opentelemetry-instrumentation-celery-0.64b0-dist \
  /nix/store/pzgzr9vv8yw3ak8gydxh10vpjkrxyk0n-python3.14-django-structlog-10.1.0-dist \
  /nix/store/33hvkwc4cygdfbwsl7bxbzb61ixbzgvm-python3.13-celery-singleton-0.3.1-dist \
  /nix/store/ccxd8x4qqhsqnrrdp9rvhmr274kwzimz-python3.14-tenant-schemas-celery-5.0.0-dist \
  /nix/store/r8zs8l35kyzl4w7crb3nsbqf6wd15zi0-python3.13-pytest-celery-1.3.0 \
  /nix/store/l0i6rzgk3v6g35b6h849jjl3lhra1fdq-python3.14-dvc-task-0.40.2 \
  /nix/store/g3nkv5sacb4d3wgj2mdxf3bw8h27zwcn-python3.14-pytest-celery-1.3.0 \
  /nix/store/phyf6lxmi5wvm4c4lbh3lnki7nkk88x3-python3.14-kombu-5.6.2 \
  /nix/store/fiqvwrnm9hbjcdy6qvk879fmxsirbqj3-paperless-ngx-3.3.2 \
  /nix/store/1g5i1ziwh2ky4lh8ajpil5s68xlj767c-python3.14-django-celery-results-2.6.0-dist \
  /nix/store/r3g27n6jfvai66x1ik4q28mwqn1zfx00-python3.13-kombu-5.6.2-dist \
  /nix/store/11jirxh0r6rghwn2xlfm6frvyd36k3qs-python3.14-celery-batches-0.11-dist \
  /nix/store/376ip5whl370mwjhswv8fhkxcsxi8qbr-python3.13-celery-singleton-0.3.1 \
  /nix/store/0xyamjf3bxzw7q8fm4w2h19ak8scbsj1-python3.13-opentelemetry-instrumentation-celery-0.64b0 \
  /nix/store/47a8bfs7784dwcbab736vb0g53x50y1w-python3.14-azure-servicebus-7.15.0 \
  /nix/store/v52w834hiiwxjcsd6y50ai21lksb4qzf-python3.13-celery-5.6.3-dist \
  /nix/store/35vih2yxqglcs4ijr9wy4kki05drs73p-python3.13-tenant-schemas-celery-5.0.0 \
  /nix/store/0q493ymqf5b70f2rvmgji7ninw6l8fgc-python3.13-django-celery-email-3.0.0 \
  /nix/store/563x9f04cp4mbqqgyw6k1sjfxyb6cdh7-python3.13-django-structlog-10.1.0 \
  /nix/store/hwinpf7jg3jmx0i6vqxc0y7whnjm6d86-python3.14-django-google-analytics-app-6.0.0 \
  /nix/store/97ds4n83nfn2kgaymvnffv7965lsfzbd-python3.13-celery-redbeat-2.4.2 \
  /nix/store/ly68s95zc9f6b13dijkc927xphpdzn2a-python3.13-django-structlog-10.1.0-dist \
  /nix/store/g9asvidplv1af11lchl6avnnm6h18y8w-python3.14-celery-singleton-0.3.1-dist \
  /nix/store/sflz4dpdjn61449gvg6wrq0gdmy5ydp7-python3.14-django-celery-beat-2.9.0 \
  /nix/store/v03p5ibnwii3lmj27pdk33izn4jh39dn-python3.13-pytest-celery-1.3.0-dist \
  /nix/store/jv6f3lxbd7bxg7vv8q6yszmcd2gkr4bj-python3.14-celery-5.6.3-dist \
  /nix/store/1kfq1c85wy2znk0asb9p39i3bf4jclr9-python3.13-celery-redbeat-2.4.2-dist \
  /nix/store/xj0jrqsbaddj2x35hjs4x848vnq6rb89-python3.13-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/9p0fx92pkz0k6mxgqrbwsx1slmd5z71q-python3.13-swh-scheduler-3.3.2 \
  /nix/store/vzkhgnfllywr9gyp891pyyhf1p3q8j6s-python3.14-celery-redbeat-2.4.2 \
  /nix/store/3s029b6kjay8m06ph25gf637fsrzhfam-python3.13-django-google-analytics-app-6.0.0 \
  /nix/store/d6hl79r1syfcdnlcwzh14pf7kir1w1jc-python3.14-swh-scheduler-3.3.2 \
  /nix/store/bdia3cmg2y0yrc947z7jpqg8r9pd34gw-python3.14-flower-2.2.0 \
  /nix/store/n222ap1wx8mr3sbpb60ljxi0946h4mlp-python3.14-nameko-2.14.1 \
  /nix/store/w8djfl61i67x86w711p6ibk03gfmxv1n-python3.14-pytest-celery-1.3.0-dist \
  /nix/store/jmp7cm0md1czm8p9lhf2hbck03k6vpcm-python3.13-django-celery-beat-2.9.0 \
  /nix/store/aadd7rc7l5l7v8ds68nwljdf6wypd4vn-python3.14-opentelemetry-instrumentation-celery-0.64b0-dist \
  /nix/store/yna8pmwkdvcx9gwdp0qbm0w084i3hj96-python3.14-django-structlog-10.1.0 \
  /nix/store/5ivm0v53qkyvjxqgfh8nyr7j04z1zla1-python3.14-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/rpyvfphz2kqqrz35hj6g3i6jk2fzvh7p-python3.13-azure-servicebus-7.15.0 \
  /nix/store/6kzydv1f0r6pmrfx42rvdbw0zg07qdns-python3.14-django-google-analytics-app-6.0.0-dist \
  /nix/store/65616l4jfdhlrdz1fq621575qfxxdvsz-python3.13-flower-2.2.0 \
  /nix/store/jf9sbw28631cw3kfhbqvz246jj4fa5dn-python3.13-nameko-2.14.1 \
  /nix/store/bq1mc3lnlzvx552g7rbnyd7f2hzvzlhn-python3.14-tenant-schemas-celery-5.0.0 \
  /nix/store/nisc70hk66b9vq1vv77wk8fb8mg42hz5-python3.14-celery-singleton-0.3.1 \
  /nix/store/mshkv7bdaag7lbnim8a2ixkksvniyf56-python3.14-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/996hy7hig0svv2754blzsli3a1hxi9kr-python3.13-azure-servicebus-7.15.0-dist \
  /nix/store/fvaq4asdcd94c7b8pvq4918qznmv0ky8-python3.13-celery-batches-0.11-dist \
  /nix/store/wyd3gd8815iaq8m5ig66jfs67b0rzgvn-python3.14-celery-batches-0.11 \
  /nix/store/v2vgsf5f0h7jq8afknplf8030mnb1z9c-python3.14-dvc-task-0.40.2-dist \
  /nix/store/6w1lh0s7l5bkp34w5n7g4plj64k8np9j-python3.14-kombu-5.6.2-dist \
  /nix/store/m3pwz3c9lv9dqncjc3jm7ryswb16zpd5-python3.13-dvc-task-0.40.2-dist \
  /nix/store/9k4c0m2jpd1vnr5m10z158yaslcp98c0-python3.13-celery-batches-0.11 \
  /nix/store/368cqy4p8pgncqi787ayzr6ca36744gc-python3.14-django-celery-email-3.0.0 \
  /nix/store/djnpql3vi5l8kk8dp1wm3scfd9qps4s1-python3.13-kombu-5.6.2 \
  /nix/store/y8qqw9vxr0k9ai0rmxff623iyvnlr8v2-python3.14-celery-5.6.3 \
  /nix/store/pcyap9xc3qyxvbxl26dkrnl2pw3rp8pd-python3.13-django-celery-results-2.6.0 \
  /nix/store/izjzvfnqqq51v24f3nxmjlchyjnxx2mn-python3.14-django-celery-beat-2.9.0-dist \
  /nix/store/0fkvhlwyh792z35l3ldhx4zbv7lb9z3v-paperless-ngx-3.3.2-dist \
  /nix/store/hqqslhycfc95s7habln8x02a2yizpk19-python3.13-dvc-task-0.40.2 \
  /nix/store/077h96iqsw23kg72gs6n9raqyw43vq77-python3.14-opentelemetry-instrumentation-celery-0.64b0 \
  /nix/store/8j6bczrilfvfna8pvny2xmjxpvby6ldj-python3.13-flower-2.2.0-dist \
  /nix/store/g73b7ksfncnwrniav69ni5lkah8zkvcc-python3.13-nameko-2.14.1-dist \
  /nix/store/ph7iwlk8mf1yl9dq6l5zshss0vzsaahn-python3.13-django-celery-email-3.0.0-dist \
  /nix/store/vybs4rsxfbmjwrylkg9r8ha94kkdmx52-python3.13-djmail-2.0.0-dist \
  /nix/store/9gclkqs8hhmbh0f286klj93plb6zshsh-python3.13-celery-5.6.3 \
  /nix/store/m3vlqwh0ckd0vf0mcl74x7yqp0lp999g-python3.14-djmail-2.0.0-dist \
  /nix/store/cim5wjxbqgny7ldzpq0638n2h80cxx8a-python3.14-azure-servicebus-7.15.0-dist \
  /nix/store/kr4hfxbcmcrr1z9s7rg5cd08hna715zr-python3.14-django-celery-email-3.0.0-dist \
  /nix/store/bbxckb718kjgz27475zz4mji2jikhncf-python3.14-nameko-2.14.1-dist \
  /nix/store/8bcn1gxr7hr8a1963n1n8hjj64pz8nsc-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/kw2cs6klzx1l6k0vpr2n85sky0591bzs-python3.14-flower-2.2.0-dist \
  /nix/store/bshclx8maxzglr7xg2w3dspv31m6lpaq-python3.13-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/skdbcvqzpj72gjqg2jxhlfqz5qpbg8wr-python3.14-django-celery-results-2.6.0 \
  /nix/store/bjin974r8d6dhb791dh00nmr6ps5gr5n-python3.14-djmail-2.0.0 \
  /nix/store/j4lj5nj3cklkp16nvk6h2b68l1a3n41m-python3.13-django-google-analytics-app-6.0.0-dist \
  /nix/store/2k1kd0k1q59y2yv22dsnqx94rklzgl3f-python3.14-celery-redbeat-2.4.2-dist \
  /nix/store/v254r6dkir8zrsbqzk0kzdd0dlz9d082-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/np81d5jyh8xnnjw3ndr7jxhkpswbzpy9-python3.13-django-celery-beat-2.9.0-dist \
  /nix/store/fd8riwv25481fcq1jhgzafyyx2l3z55x-python3.13-django-celery-results-2.6.0-dist \
  /nix/store/qgn4m4xzg54dppwvpaj7429chah3bwk7-python3.13-tenant-schemas-celery-5.0.0-dist \
  /nix/store/sb08j8gz7g0d3i7lfgy00a66232v3dj6-python3.13-djmail-2.0.0
```
---
### `x86_64-linux`

  :x: 17 packages failed to build:

- dvc
- froide
- dvc-with-remotes
- froide-govplan
- python313Packages.django-raster
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python313Packages.mmengine
- python313Packages.mmcv
- python314Packages.django-raster
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.mmengine
- python314Packages.mmcv
- swh

  :white_check_mark: 51 packages built:

- inventree
- lasuite-meet
- lasuite-drive
- lasuite-docs
- mediagoblin
- pretalx
- pretix
- python313Packages.azure-servicebus
- python313Packages.celery
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.celery-batches
- python313Packages.django-celery-results
- python313Packages.django-google-analytics-app
- python313Packages.django-lasuite
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.django-filingcabinet
- python313Packages.dvc-task
- python313Packages.flower
- python313Packages.kombu
- paperless-ngx
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- python314Packages.azure-servicebus
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python313Packages.opentelemetry-instrumentation-celery
- python314Packages.django-celery-email
- python314Packages.django-celery-beat
- python314Packages.django-celery-results
- python314Packages.django-google-analytics-app
- python314Packages.django-filingcabinet
- python314Packages.django-lasuite
- python314Packages.djmail
- python314Packages.django-structlog
- python314Packages.dvc-task
- python314Packages.flower
- python314Packages.kombu
- python313Packages.nameko
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- weblate

---
### `aarch64-linux`

  :x: 17 packages failed to build:

- dvc
- dvc-with-remotes
- froide-govplan
- froide
- python313Packages.django-raster
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python313Packages.mmengine
- python313Packages.mmcv
- python314Packages.django-raster
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.mmengine
- python314Packages.mmcv
- swh

  :white_check_mark: 51 packages built:

- inventree
- lasuite-meet
- lasuite-drive
- lasuite-docs
- mediagoblin
- pretalx
- pretix
- python313Packages.azure-servicebus
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-singleton
- python313Packages.celery-redbeat
- python313Packages.django-celery-beat
- python313Packages.django-celery-results
- python313Packages.django-celery-email
- python313Packages.django-google-analytics-app
- python313Packages.django-lasuite
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.django-filingcabinet
- python313Packages.dvc-task
- python313Packages.flower
- python313Packages.kombu
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- python314Packages.azure-servicebus
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-lasuite
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc-task
- python314Packages.flower
- python314Packages.kombu
- python314Packages.django-google-analytics-app
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.nameko
- python314Packages.tenant-schemas-celery
- python314Packages.swh-scheduler
- paperless-ngx
- weblate

---
### `aarch64-darwin` (sandbox = true)

  :x: 17 packages failed to build:

- dvc
- dvc-with-remotes
- froide-govplan
- mediagoblin
- python313Packages.django-raster
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.django-raster
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.mmcv
- python314Packages.mmengine
- swh

  :white_check_mark: 41 packages built:

- paperless-ngx
- python313Packages.azure-servicebus
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-filingcabinet
- python313Packages.django-google-analytics-app
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dvc-task
- python313Packages.flower
- python313Packages.kombu
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- python314Packages.azure-servicebus
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc-task
- python314Packages.flower
- python314Packages.kombu
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
