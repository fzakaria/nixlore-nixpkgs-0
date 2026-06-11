From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-deprecated: 1.3.1.20251101 -> 1.3.1.20260520
Date: Thu, 11 Jun 2026 05:19:05 +0000
Message-ID: <530505.c4677423437@nixpkgs.nixlore.dev>
In-Reply-To: <530505@nixpkgs.nixlore.dev>
References: <530505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530505#issuecomment-4677423437
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 530505`
Commit: [`e0c2076f7791a85d908a022918eb98f00056a3eb`](https://github.com/NixOS/nixpkgs/commit/e0c2076f7791a85d908a022918eb98f00056a3eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0c2076f7791a85d908a022918eb98f00056a3eb..pull/530505/head))
Merge: [`80fc52eae90d06a56be3126fa30d80f843dc2f82`](https://github.com/NixOS/nixpkgs/commit/80fc52eae90d06a56be3126fa30d80f843dc2f82)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27324052465/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1dd2q6wd5wjvl0di7ps8m804c68xf2fd-python3.14-swh-web-client-0.9.2 \
  /nix/store/d9j3nq0v2krsp7m57wx41nqlq3jzxnfy-python3.14-flask-limiter-4.1.1 \
  /nix/store/7pk5cswhrhjgikiyh5fjibja3gkz0ss0-python3.14-types-deprecated-1.3.1.20260520 \
  /nix/store/d7nn7kmjg4rws5rqcb4kaf3dg4278kc9-dnsrecon-1.6.0 \
  /nix/store/spdm34pz6za4xkz5cn90caxkycq15xg5-python3.13-swh-journal-2.0.0 \
  /nix/store/h7z9r1l8sj5skh0l1b8nz5bpvxi8kfg4-python3.14-flask-limiter-4.1.1-dist \
  /nix/store/ilcp1kwhp1jxsxkzcqjckcq011dp8cm7-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/rvlw7ssz950bmxxldv62x4837k2f9bc8-python3.13-OctoPrint-1.11.7-dist \
  /nix/store/zrv424w4g5srf3fd68riyngzabiyg0r6-python3.13-swh-journal-2.0.0-dist \
  /nix/store/6icxkljzqi7jz5933akmxxbkaq170hr9-python3.13-slowapi-0.1.9 \
  /nix/store/a2qcms3zs9i2nl36sw7kz9x7zkyn413s-python3.13-flask-limiter-4.1.1 \
  /nix/store/z6284l16prcyz45wanxcblzgpvjhbcg4-python3.13-swh-export-1.11.7 \
  /nix/store/n0dhgjwiw0kr9chvhn9057nhq2ila921-python3.14-limits-5.8.0-dist \
  /nix/store/yl2pawfmhx8b1ds5vfv5sp64gl77hxrg-theharvester-4.11.1 \
  /nix/store/7dzj1lqginq661jwh6b7k0s00ylqj1p4-python3.14-argilla-2.8.0-dist \
  /nix/store/lvapka245j0wwk1ff81qjcqa2fhzbgnz-python3.14-standardwebhooks-1.0.1 \
  /nix/store/s7lwi6lindppm90hrqr92kgkvc0y9jr5-python3.14-limits-5.8.0 \
  /nix/store/6g81xxmx6wywwryc77ll8qa6q81s5626-weblate-5.17-dist \
  /nix/store/sv11m9wc13lsnk5g28k7r83gq1zd3fzc-python3.13-swh-export-1.11.7-dist \
  /nix/store/bj316kdd7v0xs28r7cs7j5cva61hklhw-python3.14-swh-storage-4.2.0-dist \
  /nix/store/4q4vdg2c4a12d05q46vp02x73n6vkxa4-python3.14-swh-journal-2.0.0 \
  /nix/store/7gcvaydqyf52p4jqd04zfqpmf5mkwyvx-python3.13-swh-auth-0.10.0 \
  /nix/store/3bgldgpf5csbzlqwrfjvs54q8fapp77z-python3.13-swh-web-client-0.9.2-dist \
  /nix/store/7xswa1ihb69wy536xs6vmhg8d3gzj0nd-python3.14-swh-core-4.6.2 \
  /nix/store/16x241lngw22gdqjgnwwk6jph0d1lcjg-python3.13-swh-scheduler-3.3.2 \
  /nix/store/1pi0vbmihy6sw42daq73rzryrgxhh0gw-python3.14-swh-model-8.4.1-dist \
  /nix/store/yn67x8dc6fhzsyrg4kcn2yhbzbv64snl-python3.14-gitingest-0.3.1-dist \
  /nix/store/hkclgb8bzwwwcarf133g5vwq4qwvqisa-python3.13-flask-limiter-4.1.1-dist \
  /nix/store/m6nx5dmb6nhlhiw4f2yw52dr1kw76qwg-python3.14-coredis-5.6.0-dist \
  /nix/store/jb24s9ghngf36z40r9nr284f9fy81if9-swh \
  /nix/store/w38b46ahx0qc5xi7yfliai8pcm9bk4mk-python3.14-swh-journal-2.0.0-dist \
  /nix/store/ij28x069s4lmnxblvz5dy7904nd6dm2j-frigate-0.17.1 \
  /nix/store/3i8awhh07blvfdd0413nbpx5yd8dykmg-python3.14-swh-core-4.6.2-dist \
  /nix/store/x6v465w791zgq7lki80c8f3x3r6fgk3b-python3.13-coredis-5.6.0-dist \
  /nix/store/dygfg6pr2g1zx3y6vc0vrw7mxww66sm3-python3.13-standardwebhooks-1.0.1 \
  /nix/store/i1gv28l48y51fjlwkwc1s4906scv7cqk-theharvester-4.11.1-dist \
  /nix/store/4ar25v4z5rgpkkvn869l9m23fsvscaz0-python3.13-swh-storage-4.2.0 \
  /nix/store/dx2casg968p9y3i5pq77r59xpmdycc96-python3.13-coredis-5.6.0 \
  /nix/store/3m9ldz45fab9xqxay58csqywy7579bgx-python3.13-OctoPrint-1.11.7 \
  /nix/store/wcxajfk2z5w9wgds62as521qh3i7acqf-python3.13-swh-model-8.4.1-dist \
  /nix/store/0vwrq1l5lvh17lcq92rgla0zvabsqnd5-python3.13-gitingest-0.3.1-dist \
  /nix/store/0q6ca2vkhymgmh32fngjhxyzqpjahkl6-python3.13-swh-model-8.4.1 \
  /nix/store/kn22v4vwkmfnv8kf1hfhb14lsk5rwk60-python3.13-irrd-4.5.2-dist \
  /nix/store/41xd98wgzd0qkzcd5rdi04s9jci6v9x4-python3.14-swh-scanner-0.8.3 \
  /nix/store/5rbz73zdcz9g493r69z5fiyrxai2wcb0-python3.14-argilla-2.8.0 \
  /nix/store/xzf7v03vp0fdg4fvcr91hkzak9j6srxm-python3.14-swh-objstorage-5.1.0-dist \
  /nix/store/8r6kg3rmc2v3v7bm0pb73l6bsz2snr6v-python3.13-slowapi-0.1.9-dist \
  /nix/store/f1mc9w15p1wdbw43yq972lm1bim350yq-python3.14-coredis-5.6.0 \
  /nix/store/p7cdcjz7y6k924ayr2f88dfc470mahxn-python3.14-swh-auth-0.10.0 \
  /nix/store/cabhvp48k359jbqa2qsn8aiydmf8ard5-python3.13-swh-scanner-0.8.3 \
  /nix/store/cxm9673rfh0mr9yh20i6lynlxrip1md0-python3.13-types-deprecated-1.3.1.20260520 \
  /nix/store/hixs5iz2032ni1sv4lhfzs136lmdv30v-python3.13-swh-web-client-0.9.2 \
  /nix/store/dg039bkanhrh9m41pl5ic83wzr7cjc01-python3.13-standardwebhooks-1.0.1-dist \
  /nix/store/ia2s7lrsx3p0n4iqbzqm9b7qj5ylmg85-python3.14-standardwebhooks-1.0.1-dist \
  /nix/store/8caqrs1p4ijsmzj0rjrvkcpjal667ci2-python3.14-swh-scanner-0.8.3-dist \
  /nix/store/9kyrv3adinfiiwlq2ghx7vidnwglqwpc-python3.13-types-deprecated-1.3.1.20260520-dist \
  /nix/store/phdnjhc307m6cmp2q4p4sk2qchqq3jsh-python3.13-irrd-4.5.2 \
  /nix/store/ag0n7x4655z6p05yfd3p4jxfla19lb5z-python3.14-slowapi-0.1.9 \
  /nix/store/1vdwhar14r7x28bnlk3ibn7j8fxpzj6a-python3.13-limits-5.8.0 \
  /nix/store/caqsj8a49myz77dxbdxkphg89rkzsf82-python3.13-argilla-2.8.0 \
  /nix/store/mwy7bhgywhqs5nfyvmwyfacvdnd9dpr3-python3.14-swh-web-client-0.9.2-dist \
  /nix/store/f7cazr49pckmdvglx8iiw05m0ayvq9zj-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/8c9v7mvxvg13jfwdzv6lmag5x5m34ywl-python3.14-swh-scheduler-3.3.2 \
  /nix/store/gkq44r455lihii0nqcz61b24lknkv95c-python3.13-gitingest-0.3.1 \
  /nix/store/h7qy5skh7v7ar5mal2kyigr9r1q3mi3d-python3.13-libretranslate-1.9.6 \
  /nix/store/03g1rh0bhwsd43vhlib8vkmh0g4z6531-python3.14-types-deprecated-1.3.1.20260520-dist \
  /nix/store/3qqx9d32h6rkb4vs9rdvsy5ml9nnk6f5-weblate-5.17-static \
  /nix/store/8b939l0ndq5h7300ai38mrz9dnvh9v7w-python3.14-swh-auth-0.10.0-dist \
  /nix/store/fx1plx0zkdrdkhpgjlw7kf7m92iqhcza-python3.13-swh-auth-0.10.0-dist \
  /nix/store/x75b2fjmkjlh8miasmr7wj7420c60g44-calibre-web-0.6.26-unstable-2026-03-01 \
  /nix/store/x3k53ymd3ks0bnryncfagmzcplr7vjm6-python3.13-libretranslate-1.9.6-dist \
  /nix/store/9kc2q888xvgi1ixygxs91pbmb0ippr6n-python3.13-argilla-2.8.0-dist \
  /nix/store/dikjby7kl6d3msb8ilzpjwxhhvi5r38b-python3.13-swh-objstorage-5.1.0-dist \
  /nix/store/l8b5ps8iwpyzkqr6l8mglkkp2vbij6x6-python3.13-swh-objstorage-5.1.0 \
  /nix/store/7fkyy0xb749pjzgxkfd3i2z7x7zv2gsj-python3.14-swh-objstorage-5.1.0 \
  /nix/store/y4had2ddjv0hckns599940bswbp345rb-qbit-manage-4.8.0 \
  /nix/store/pd34dpshrasy2msmrkwsivd6xwjmld08-python3.14-slowapi-0.1.9-dist \
  /nix/store/46qd5i5ld48s600k0acqp4klf7ri7rpq-calibre-web-0.6.26-unstable-2026-03-01-dist \
  /nix/store/2g3m3c9fr9w2cvxjx6vyp7rix2aj1cn2-python3.13-swh-scanner-0.8.3-dist \
  /nix/store/rlvj6zlggwib2gd04bbj897j38g8cn3n-python3.14-swh-storage-4.2.0 \
  /nix/store/75x686kswg2qkn0swp0nw7lx1ri9fkwy-python3.14-swh-model-8.4.1 \
  /nix/store/8ma9nybcwm87ln48si244f8lgss80jqv-weblate-5.17 \
  /nix/store/n1rhz37jsmsjcshksswcvrgln4k268rx-dnsrecon-1.6.0-dist \
  /nix/store/f6yxpwg7aqbmcfwjrqzzncc3i24r536c-qbit-manage-4.8.0-dist \
  /nix/store/78lvbn39817i2xgkxfik9jrziymbc8rf-python3.13-limits-5.8.0-dist \
  /nix/store/8wp99p34crjrwz21gyd8islls5p3jm81-python3.13-swh-core-4.6.2 \
  /nix/store/6ikvj9qxqhjzjbnnhl3q2g37v0kd6z9h-python3.13-swh-storage-4.2.0-dist \
  /nix/store/jrj16zs9afm2s6w88jm985wakx0ad5rf-python3.13-swh-core-4.6.2-dist \
  /nix/store/avf8a2yjr0qqwb37vi0mrkmc0y56piz2-python3.14-gitingest-0.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0fx8154mv7zjrc2lm46bqlp81a2sdp9c-calibre-web-0.6.26-unstable-2026-03-01 \
  /nix/store/5gcn1p9ps42zp3y3fncgjw33nj6wr49j-python3.14-swh-web-client-0.9.2-dist \
  /nix/store/kwyfqn10fpigsaw9wl51pzxhc1gr17ci-python3.13-libretranslate-1.9.6 \
  /nix/store/p8qj6k6kngdj35hixzfzynvvr451wbxg-python3.13-gitingest-0.3.1-dist \
  /nix/store/svbqg9x68nlynxhwh4ligr4pklgh0qic-python3.13-coredis-5.6.0 \
  /nix/store/myvv6s1dimgxlv2z6lvmbykdnhb03rg7-python3.13-swh-journal-2.0.0 \
  /nix/store/x03cnz1vry3p0fh1r11k4dnibg33ixbb-python3.14-swh-auth-0.10.0-dist \
  /nix/store/xg732naq3db6m4q1hpjpcwzvqzx1vqai-python3.13-swh-journal-2.0.0-dist \
  /nix/store/bp4wfm3sy2704alx6f6n1jx1f5gmd33n-python3.14-gitingest-0.3.1 \
  /nix/store/djpgsws5rmd57fk4g4g3pb707nw97axv-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/24z3601qczpknqndk7s39pyw9x9dg3b9-calibre-web-0.6.26-unstable-2026-03-01-dist \
  /nix/store/zf7jh1hvnlkvwv2xk7cxmh1lljq4fy98-python3.14-argilla-2.8.0-dist \
  /nix/store/w02in58n971b9xn30nwg9l8z5a7zq1m3-python3.14-swh-scheduler-3.3.2 \
  /nix/store/fcp2qmnsksvnaignkq8jyljk76lxhacq-python3.13-flask-limiter-4.1.1-dist \
  /nix/store/bc6xiq57gyv977ii645rjqsy446pvdfb-python3.14-swh-scanner-0.8.3 \
  /nix/store/g6ipgzrd68gmskfy8achgb5k462b6d1b-python3.13-limits-5.8.0 \
  /nix/store/ldhgi74w751cngxzskzpa5g8sxm8q742-python3.14-swh-scanner-0.8.3-dist \
  /nix/store/9izyxqdjvd2v0dgi9karjm4qgvy3pfpw-python3.13-swh-auth-0.10.0 \
  /nix/store/nn79n8hhswzxpa7si07v9fk4bcqln6ca-python3.13-slowapi-0.1.9 \
  /nix/store/c65b6sw8fsx33n072splcfj4ca70l3k9-python3.14-coredis-5.6.0 \
  /nix/store/l4c3d5c33qk3g4zj55p7gyini5h0ficp-python3.14-gitingest-0.3.1-dist \
  /nix/store/4sm2gib3z8w4qsi67y4hlrdqblz9zinf-python3.14-standardwebhooks-1.0.1 \
  /nix/store/q9y83n68fs1arky14iiga4w2a46j76xd-theharvester-4.11.1-dist \
  /nix/store/zab40f4ylnszi8z0rr0pm17i1l44h6ir-python3.13-limits-5.8.0-dist \
  /nix/store/ja0dliz288i89f2l5ncfinjm93wyb0g0-swh \
  /nix/store/w0ldjxgcx0j2n5skbhl7j8fni76sxf38-python3.13-coredis-5.6.0-dist \
  /nix/store/chpkska0923xmkys61znwjqalklz7qg9-frigate-0.17.1 \
  /nix/store/kd0jbhxiqiv7rfmsrm6yf08s28aakkyq-python3.13-swh-web-client-0.9.2-dist \
  /nix/store/f4m9f9zjxx52ri4jgvahn4vqhmz031nh-python3.14-argilla-2.8.0 \
  /nix/store/smd0n01a7rmcini3zby0dxxarkk97kdx-python3.14-coredis-5.6.0-dist \
  /nix/store/dgqrx1awshkgmpdax9dyj965cx6a1z19-python3.13-swh-model-8.4.1 \
  /nix/store/wwxwqcs7k17z0q91xk6y3as1561r51cx-python3.13-types-deprecated-1.3.1.20260520 \
  /nix/store/gj30li5prry40vq3l4i1y592s1drr0f0-python3.13-swh-storage-4.2.0 \
  /nix/store/0d74shva9k4l5467xk6svgxs44fs09h8-python3.13-swh-storage-4.2.0-dist \
  /nix/store/h50y2vwi7mpkmclsmcwaaqjz6sq9bhm5-python3.14-swh-storage-4.2.0-dist \
  /nix/store/bvp7cwdmwbrk58ijpvjqgyj2yjclcyfj-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/9gvcyhivy37yi40imz1khnzbpm3jrx7m-python3.14-types-deprecated-1.3.1.20260520-dist \
  /nix/store/hd95b40s318fl8cq2ndvq94z0lgzgavl-theharvester-4.11.1 \
  /nix/store/30dxcjilqbpikpiplfcvlm9j647zm376-python3.13-flask-limiter-4.1.1 \
  /nix/store/7qdn3p68jrwcbx2hr13b5p8hjlsjbx92-python3.13-libretranslate-1.9.6-dist \
  /nix/store/n9fj3vpfnsdirhal3905p92xgp4sdgxc-python3.14-limits-5.8.0 \
  /nix/store/lpik747vn7bcv882niga6rdk4935asw2-python3.13-swh-scanner-0.8.3-dist \
  /nix/store/42kclhj6jkww954vl5f0c7iyqpkgmh8n-python3.14-flask-limiter-4.1.1-dist \
  /nix/store/dk573yb0ls7d9idc1p888c8f8hrir04g-python3.13-OctoPrint-1.11.7-dist \
  /nix/store/5gxqbps3ldjgx12329aiqz4rk07531ya-python3.13-swh-auth-0.10.0-dist \
  /nix/store/8w1qdqwm6zh596maplb31d2njggwznz9-dnsrecon-1.6.0 \
  /nix/store/60b0zz2x4yq7srs0v23fjqihcp2j0xp2-python3.14-swh-core-4.6.2 \
  /nix/store/y21qlp1z3zn88vd782qcv1d22g66y9pb-python3.14-swh-journal-2.0.0 \
  /nix/store/an6kw5l7nisacg7hygbdzgfnf56aic4h-python3.14-swh-model-8.4.1 \
  /nix/store/fk6k6g812wjvvkv4gdjb73fdca24i98m-python3.14-swh-auth-0.10.0 \
  /nix/store/s1hipmd8chzah2jsw0wr1gj29ilm50wq-python3.13-swh-model-8.4.1-dist \
  /nix/store/a98fdii6bhv0ac9y67pxl91x980ydhh9-python3.13-slowapi-0.1.9-dist \
  /nix/store/v6rdjkjzi9xshiwxp0c61n99hw8pqzkn-python3.13-irrd-4.5.2 \
  /nix/store/hiq6v6klh0prrv83wv4vkziv5k4vvfai-python3.13-standardwebhooks-1.0.1 \
  /nix/store/hfln13w8l8xi6680w9d5ln10xrpbdbfi-qbit-manage-4.8.0-dist \
  /nix/store/3y520z96qpya53bvzlpyv1n8xjbpz9m5-python3.14-slowapi-0.1.9 \
  /nix/store/g30hf4bwjzcd96fnd8q8c4ydimprwhjd-qbit-manage-4.8.0 \
  /nix/store/f0r90lwy33i8zfxkwsrysmlf2w8q2a18-python3.13-swh-core-4.6.2 \
  /nix/store/ydksv9gjfn44ssx82k47rfkfwpczdmaa-python3.13-swh-export-1.11.7 \
  /nix/store/mlglb5s0h993ky86l0jii6dmm7hz4k98-python3.13-swh-web-client-0.9.2 \
  /nix/store/6vjf7sadxqrslspk7105w1z6il5jb5r0-python3.14-types-deprecated-1.3.1.20260520 \
  /nix/store/5rvr6ymxw78pm1cjz008d1dy0216548b-python3.13-argilla-2.8.0 \
  /nix/store/47pj41iq1glx662ydj9s7ka20wxb3bac-python3.14-limits-5.8.0-dist \
  /nix/store/b5b1iibsys3l40ps2gmwmi4xdk64lg4l-python3.13-swh-export-1.11.7-dist \
  /nix/store/baa73ckbr0dv5xjj27d5km1zxwqadjib-python3.14-swh-journal-2.0.0-dist \
  /nix/store/izxravzfisn0nzzir185z6r0ivvvhfrq-python3.13-swh-objstorage-5.1.0 \
  /nix/store/d177bhj48hr2ls9j86mp000ancgv6gvh-python3.14-swh-model-8.4.1-dist \
  /nix/store/q5ljcga9gsadxm8dz84662gh20zx4mkh-python3.14-swh-objstorage-5.1.0-dist \
  /nix/store/j4b6pcnb6xsif5ilf4b0zc1f0by10dkq-python3.14-flask-limiter-4.1.1 \
  /nix/store/5m3kq6hyxwxjbj2a8ba9c4gjrj21wnsl-python3.14-swh-web-client-0.9.2 \
  /nix/store/i9bwp176jgf6a7chg5d0lrbvp8bvvi1w-python3.13-swh-scheduler-3.3.2 \
  /nix/store/lrc2pcg15274lqhfxxw9b6456dah0s44-python3.14-standardwebhooks-1.0.1-dist \
  /nix/store/2rc24jvwx0w7klmgybyml4wx8v07rnkq-python3.13-gitingest-0.3.1 \
  /nix/store/mm7d846j668mb5gs5xpaclv1s8z79rr9-python3.13-standardwebhooks-1.0.1-dist \
  /nix/store/w2falq59fc7bx2fdxfk5xqarq1iz47yj-python3.13-swh-objstorage-5.1.0-dist \
  /nix/store/gr82v0l86ynx6f6qlv8xf31n0gk59gdj-python3.13-irrd-4.5.2-dist \
  /nix/store/s4kr4cdqan6kmy4gms9vxmkb2yqgbnvc-python3.13-types-deprecated-1.3.1.20260520-dist \
  /nix/store/0y5svp0rnd7r96jgshrg7gpbw32pwq6b-weblate-5.17-dist \
  /nix/store/6j4ns97k6r4cyj85vadcxi5g0znf8sjn-python3.14-swh-objstorage-5.1.0 \
  /nix/store/fwld9v6nw95vsvp3nvyc1bpjcpv97cc7-python3.13-argilla-2.8.0-dist \
  /nix/store/xr1zy99z8hdhbgvvxfg39kddypwspj6y-python3.13-swh-core-4.6.2-dist \
  /nix/store/nkzvg961i26j9c9q4jjw9xgw7gxhsjcz-dnsrecon-1.6.0-dist \
  /nix/store/a1knfwjyb6d0hkk3mhrixqcra5gdwz97-python3.14-slowapi-0.1.9-dist \
  /nix/store/8bn6xfcp3bpwp8va4rapx9kb9sp4l4km-python3.14-swh-core-4.6.2-dist \
  /nix/store/bwkl0p0r7mylpkb7acb3r5dmfvy4kvs3-weblate-5.17 \
  /nix/store/5c9x4qvia6ngcy0s0amhh1s17xr09qnj-python3.13-OctoPrint-1.11.7 \
  /nix/store/8frx2hmv21b7pc59r9ikcg9wccz5cfmn-python3.14-swh-storage-4.2.0 \
  /nix/store/w5a1m2z38f39r251nbqqc88ss40ga9lq-weblate-5.17-static \
  /nix/store/bfcx07xrf7kgx888fg054gi03hrbi668-python3.13-swh-scanner-0.8.3
```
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
  /nix/store/imxj1cqvxggp4jgxr5xf2pc6xvz1c6k5-python3.13-swh-scanner-0.8.3 \
  /nix/store/73cm3za3whypkpcbn8r28hvf9k2fdkkq-python3.14-coredis-5.6.0 \
  /nix/store/pc853b21s3ywzwx73gdh142f3s4kbpp5-python3.13-swh-journal-2.0.0 \
  /nix/store/4wc17c0b3khsn3hxzb482349dqdfh3a6-python3.14-types-deprecated-1.3.1.20260520 \
  /nix/store/xc60p9pz77qa1qsisn48f7n6v4ddg9kz-python3.13-swh-model-8.4.1-dist \
  /nix/store/4q8dkkdmpzbdrpq6nn08mnahszw1n87x-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/z4jwc1ipi10vrxb4pccj6bb7y9rrajpw-python3.14-coredis-5.6.0-dist \
  /nix/store/j2yz5g8jxwa1y9ffizglh5xbr858ip4b-python3.14-swh-model-8.4.1-dist \
  /nix/store/5pf61zdiwn3g29d5wwxpqwj1y2vrbfky-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/j3dq11p2pap08mrb3yn7bqj0nd5lj7r4-python3.13-coredis-5.6.0-dist \
  /nix/store/i52ipaqsdpg5w5k444n70m4b7nd2b9jh-python3.14-swh-scanner-0.8.3-dist \
  /nix/store/p4i4siqvjf14ccavs1lp3js1a7kqfmyr-python3.14-swh-storage-4.2.0-dist \
  /nix/store/bvjkr54v5c7h6ws8x7p2j6216zibm9yf-python3.13-swh-journal-2.0.0-dist \
  /nix/store/n91ksab152i0fgsqk5cngvjva6y4cskh-python3.13-types-deprecated-1.3.1.20260520-dist \
  /nix/store/168w6l2jp1dww3j6amx004m3wfv8v24c-python3.13-swh-model-8.4.1 \
  /nix/store/i5mv25gr0jh59gav2mf5ky4ling11ikh-python3.14-swh-storage-4.2.0 \
  /nix/store/l7crrrsp6sx1z05x4kbqf71jp32rp9f0-python3.13-swh-scheduler-3.3.2 \
  /nix/store/mi2zh55ixyib91b9dg686h0safvhxq8m-python3.14-standardwebhooks-1.0.1-dist \
  /nix/store/58jph0j3y4c5b859wlwppm9yb85gvfq1-python3.14-swh-web-client-0.9.2-dist \
  /nix/store/yvlfjsr3lba6q5md4mxhp9kjfk17yg74-python3.13-swh-scanner-0.8.3-dist \
  /nix/store/ksgawmwz4rwaxxnarxgldhn9448ibcs0-python3.13-swh-storage-4.2.0-dist \
  /nix/store/12r4lzzzxa0brd69d22h3lsqv8dg2izb-python3.14-swh-journal-2.0.0-dist \
  /nix/store/pcqz53jyv07m38ijc7x3j33fivvlnh7f-python3.14-types-deprecated-1.3.1.20260520-dist \
  /nix/store/3jqdzk2da0z9gal8ja16b3vlh81jgyz2-python3.14-swh-journal-2.0.0 \
  /nix/store/zqzz3mh0ahlric85v440vdgy27n218vd-python3.14-swh-scanner-0.8.3 \
  /nix/store/96id9il0mr421d5z3qk6fbg5gsqgyp8r-python3.13-swh-web-client-0.9.2-dist \
  /nix/store/gjqvny5nyb6pxrc7fj8mfh2ainjvlfc5-python3.13-standardwebhooks-1.0.1-dist \
  /nix/store/ly54jr51b5adr509pgc3yc537gcpswnd-python3.14-swh-scheduler-3.3.2 \
  /nix/store/dbrzmivwqz1swp1fzrl5h2hc6xy2aacl-python3.14-standardwebhooks-1.0.1 \
  /nix/store/idfqvv5jwz2k3r8cm9v69x3y1cmxg4yy-python3.14-swh-objstorage-5.1.0-dist \
  /nix/store/xm6ip882zyqpr4x7km1f5gks6snr3jyp-python3.13-swh-web-client-0.9.2 \
  /nix/store/1lzfn97lb8jxnx86arfsfwdig98m908y-python3.14-swh-web-client-0.9.2 \
  /nix/store/d41c2bi7sf3p81y7qzwbxk8rsipmkx2c-python3.13-swh-storage-4.2.0 \
  /nix/store/n3nq5yvphsl9113h97hm22v42g6sqy1r-python3.13-types-deprecated-1.3.1.20260520 \
  /nix/store/8fqj63izx3b57bzkmzn0aqipqzlbv0xn-python3.14-swh-model-8.4.1 \
  /nix/store/zvkr624rh3jhndk5ljwi52y6k8z9bnp0-python3.13-swh-objstorage-5.1.0-dist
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
  /nix/store/p3ryjf296yc0a0gcvi7kj2hbgw0lfrj9-python3.13-swh-scanner-0.8.3 \
  /nix/store/jd8ll7sr38xk3srnkmfkgkag0nqzsryx-python3.13-swh-storage-4.2.0 \
  /nix/store/442ydw589y60fr2dzn45cq9h2z0c1d9g-python3.13-standardwebhooks-1.0.1 \
  /nix/store/ybczqn4r4rbz5jjgd9h2d74qr57kb31y-python3.13-argilla-2.8.0-dist \
  /nix/store/cmf4lzjpwb132skbaasp5p0m3xr9f224-python3.13-swh-storage-4.2.0-dist \
  /nix/store/cwwppjphl76fv64xsxdphxq1crcb7zqk-python3.14-types-deprecated-1.3.1.20260520 \
  /nix/store/zhm7x606ih7pmbndvb3j6kdlqvb0aapk-python3.14-standardwebhooks-1.0.1 \
  /nix/store/dyp3n6zbbj0kyg2xdz66cakbm5xmix9n-python3.13-swh-scheduler-3.3.2 \
  /nix/store/s4hqajmbaqfb983z8yadgiqr5spyx72f-python3.14-swh-scheduler-3.3.2 \
  /nix/store/j96l8kmd1sg79sqjzfk6w5z8ypyxyccn-python3.13-coredis-5.6.0-dist \
  /nix/store/8rrj4n51r0d9qchffchhrh9ahk4ddpaj-python3.13-types-deprecated-1.3.1.20260520 \
  /nix/store/pzprdqz192lw61fsl45jn59hdvjd1z5q-python3.14-swh-storage-4.2.0 \
  /nix/store/jih96pdzil5k39v01ym96c0sh6mbcr2m-python3.14-swh-objstorage-5.1.0-dist \
  /nix/store/qfdrnqfyr5zm63sf4yy31967c989vvnk-python3.14-swh-storage-4.2.0-dist \
  /nix/store/j7wv6a4h6d7f32bz082bzxh3v5zwg7yq-python3.14-swh-scanner-0.8.3 \
  /nix/store/51n202z4sx9qxsb2735f9xm7m5gf32d1-python3.14-coredis-5.6.0 \
  /nix/store/h905mj6bdm5iykmkanhf0g1f09a0g3rb-python3.13-swh-journal-2.0.0-dist \
  /nix/store/p765rhxapw8zpgdz8f2dz2l413gdjw1i-python3.13-swh-scanner-0.8.3-dist \
  /nix/store/ci7fy25qgddc23z6zxc9pd7sqxaqxw0h-python3.14-swh-web-client-0.9.2 \
  /nix/store/is6wmm04gmwvgy6hxwg1v30bdij1jgv9-python3.14-swh-model-8.4.1 \
  /nix/store/9qk6590wywyhpway815a3j8n6w4lj509-python3.14-argilla-2.8.0 \
  /nix/store/j3rbsvw67m2igab1jmi30gxlbzikda4h-python3.13-swh-journal-2.0.0 \
  /nix/store/3lyj3f88hyifa9p1v3kqaw49ckwnjhjz-python3.13-swh-web-client-0.9.2 \
  /nix/store/78k5sf46yznl66xgnzd480znv5psr5xi-python3.14-swh-model-8.4.1-dist \
  /nix/store/rhvhkx6d5774rd24nf5sg40r9pzfm815-python3.13-swh-web-client-0.9.2-dist \
  /nix/store/lf7qlhqaijk3xkn5chnlgk6zmvb4g3my-python3.14-coredis-5.6.0-dist \
  /nix/store/cpaj8g8lrfkri6g7mjvs1r7lh3qqnzfh-python3.14-types-deprecated-1.3.1.20260520-dist \
  /nix/store/qfw06a9rlj8s8iva20djrdgy11mqphwp-python3.14-standardwebhooks-1.0.1-dist \
  /nix/store/hmxrzssvfzdc6shaqm6sfzjdvx9nl9jx-python3.13-swh-model-8.4.1-dist \
  /nix/store/8qi1412frf6g6m62vwg8nzvya62zv25q-python3.13-swh-objstorage-5.1.0-dist \
  /nix/store/1mdcg3whbh7vc0mqz9sx95dlxl6syvl5-python3.13-coredis-5.6.0 \
  /nix/store/6yga4g71s7v21rjpd6lwal6xv2ab930i-python3.13-argilla-2.8.0 \
  /nix/store/xd81frgvkjl7q899zj11dbkjk291l2al-python3.14-swh-objstorage-5.1.0 \
  /nix/store/x6kfcg1r98lh2kfjmk18kmaa2scq2nki-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/biv3p8pkm348sxdkh30qf7spjk1g9s84-python3.14-swh-journal-2.0.0-dist \
  /nix/store/znf03iw9cb7xwk0fwn4f1wmyf6m5cawg-python3.14-swh-scanner-0.8.3-dist \
  /nix/store/q58ln2bk0jz398qnbbw6abjn86s8r5as-python3.13-swh-objstorage-5.1.0 \
  /nix/store/38n4cv8mqiq02pqdqdl0hkk5dv3lhqs6-python3.14-argilla-2.8.0-dist \
  /nix/store/p9xc5fx6dyfp26ljr8f9mncpwimy0hc8-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/jppxf69fbvqk6zb0xba2bcq61fhzm5cc-python3.13-types-deprecated-1.3.1.20260520-dist \
  /nix/store/jf182q0xnz9alxzzw039swjj7xgrbs33-python3.13-standardwebhooks-1.0.1-dist \
  /nix/store/zmqm1872vsriyk498jakxqyc4wspb2vf-python3.14-swh-journal-2.0.0 \
  /nix/store/4n7rcp01r1nnkxclpfqfcl9xg0102ak9-python3.13-swh-model-8.4.1
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- fittrackee
- python314Packages.swh-export

  :white_check_mark: 45 packages built:

- calibre-web
- dnsrecon
- frigate
- gitingest (python313Packages.gitingest)
- irrd
- libretranslate (python313Packages.libretranslate)
- octoprint
- python313Packages.argilla
- python313Packages.coredis
- python313Packages.flask-limiter
- python313Packages.limits
- python313Packages.slowapi
- python313Packages.standardwebhooks
- python313Packages.swh-auth
- python313Packages.swh-core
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
- python314Packages.swh-auth
- python314Packages.swh-core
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
- weblate

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- fittrackee
- python314Packages.swh-export

  :white_check_mark: 45 packages built:

- calibre-web
- dnsrecon
- frigate
- gitingest (python313Packages.gitingest)
- irrd
- libretranslate (python313Packages.libretranslate)
- octoprint
- python313Packages.argilla
- python313Packages.coredis
- python313Packages.flask-limiter
- python313Packages.limits
- python313Packages.slowapi
- python313Packages.standardwebhooks
- python313Packages.swh-auth
- python313Packages.swh-core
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
- python314Packages.swh-auth
- python314Packages.swh-core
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
- weblate

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 15 packages failed to build:

- calibre-web
- dnsrecon
- gitingest (python313Packages.gitingest)
- octoprint
- python313Packages.flask-limiter
- python313Packages.limits
- python313Packages.slowapi
- python313Packages.swh-export
- python314Packages.flask-limiter
- python314Packages.gitingest
- python314Packages.limits
- python314Packages.slowapi
- python314Packages.swh-export
- qbit-manage
- swh

  :white_check_mark: 20 packages built:

- python313Packages.coredis
- python313Packages.standardwebhooks
- python313Packages.swh-journal
- python313Packages.swh-model
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python313Packages.types-deprecated
- python314Packages.coredis
- python314Packages.standardwebhooks
- python314Packages.swh-journal
- python314Packages.swh-model
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.types-deprecated

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 17 packages failed to build:

- calibre-web
- dnsrecon
- gitingest (python313Packages.gitingest)
- libretranslate (python313Packages.libretranslate)
- octoprint
- python313Packages.flask-limiter
- python313Packages.limits
- python313Packages.slowapi
- python313Packages.swh-export
- python314Packages.flask-limiter
- python314Packages.gitingest
- python314Packages.limits
- python314Packages.slowapi
- python314Packages.swh-export
- qbit-manage
- swh
- theharvester

  :white_check_mark: 22 packages built:

- python313Packages.argilla
- python313Packages.coredis
- python313Packages.standardwebhooks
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
- python314Packages.standardwebhooks
- python314Packages.swh-journal
- python314Packages.swh-model
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.types-deprecated
