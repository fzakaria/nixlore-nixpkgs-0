From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-servicebus: 7.14.3 -> 7.15.0
Date: Wed, 11 Nov 2026 12:12:08 +0000
Message-ID: <586301.c6795463050@nixpkgs.nixlore.dev>
In-Reply-To: <586301@nixpkgs.nixlore.dev>
References: <586301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586301#issuecomment-6795463050
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586301`
Commit: [`ea6a06af4e6ab91062b431a5534c285ed02a3f92`](https://github.com/NixOS/nixpkgs/commit/ea6a06af4e6ab91062b431a5534c285ed02a3f92) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea6a06af4e6ab91062b431a5534c285ed02a3f92..pull/586301/head))
Merge: [`7fca3003b5e4c61feb5bd9efb31ce028b00f0773`](https://github.com/NixOS/nixpkgs/commit/7fca3003b5e4c61feb5bd9efb31ce028b00f0773)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43009342763/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xrylplpkg9k84zzpmqfdpffikplfsj8d-paperless-ngx-3.4.2-dist \
  /nix/store/sz4pafb7ynlxyig23k8cgg4vj74i3ysi-python3.13-celery-singleton-0.3.1 \
  /nix/store/l38p78sbi4xlnha5rkawi1m5bb11iqbb-python3.14-dvc-task-0.40.2 \
  /nix/store/bb9vxdkc5vqs3ig0adyl8i94w7hvw0k6-python3.14-mmengine-0.10.7-dist \
  /nix/store/paphvrm9c5y2885szhwqll18bccnc075-python3.13-django-lasuite-0.0.29-dist \
  /nix/store/1q08r4q876zgk3qq058a3b4ny7k2ccg1-python3.13-azure-servicebus-7.15.0-dist \
  /nix/store/mhmzj5wfld41siswrfsvqdab5sbnw8nv-python3.14-django-celery-results-2.6.0 \
  /nix/store/sqrdv8d2s6ykllj7yki44dlifpcsf6zb-python3.13-tenant-schemas-celery-5.0.0-dist \
  /nix/store/2p5zrznszcqk0fgfm0vm14fpg3f8d75s-python3.14-djmail-2.0.0-dist \
  /nix/store/z4ra6817i4njbsa803za64gdl5sd2jqw-python3.14-pytest-celery-1.3.0-dist \
  /nix/store/zwz97mh4m7nwjjmaidy0i4j2rx475bk4-python3.13-pytest-celery-1.3.0-dist \
  /nix/store/vnxijqjm9h0lw109zy40lmsl4fpr0pam-python3.14-celery-singleton-0.3.1-dist \
  /nix/store/iy2d3wsdyqcbgz0z86i58r378fwa6n1z-python3.14-tenant-schemas-celery-5.0.0-dist \
  /nix/store/3szc27yj3c6m2nbs9hmk7rv9l01vak3s-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/k04d2bh8acd1yrv9vljs7r46jpb18w4w-python3.13-kombu-5.6.2-dist \
  /nix/store/049p9irvzy455xraprhps3igm50dpifk-python3.14-celery-5.6.3 \
  /nix/store/wx4l49s57v6x7bfnclqvgvhdfix0l064-python3.13-django-lasuite-0.0.29 \
  /nix/store/j3nlaal2yq5xk4354wr6fy7m1y5fasb0-python3.14-django-google-analytics-app-6.0.0 \
  /nix/store/ik5ankw4qscic7v0apz47i47m78akvc9-python3.14-celery-batches-0.11 \
  /nix/store/y9v5nfb4j1yv8vghcrlf83rmsrxaxyb3-lasuite-meet-1.36.3-dist \
  /nix/store/r7cfc734r13wfzj2criqlqzax4dvz81j-python3.13-dvclive-3.49.0 \
  /nix/store/5h8bn607135y51wcs40nyjn0bszmgl78-python3.13-dvc-3.67.1-dist \
  /nix/store/9b3iifqx96cf7bdixmdykyfj1sjc6b1y-python3.13-django-google-analytics-app-6.0.0-dist \
  /nix/store/8iy6v8d0pgg46961xibp2dvi3grg3mzz-python3.14-django-celery-email-3.0.0-dist \
  /nix/store/13kxcqyvz8f7j7pk92dp9z2mg0mql41w-python3.13-django-celery-results-2.6.0 \
  /nix/store/w1sa4k54pfp6bhs6i612gvqd2lkhz0sm-python3.14-dvc-3.67.1 \
  /nix/store/jc45hixa6aabg8l66b11vihajkdbgknd-python3.14-kombu-5.6.2-dist \
  /nix/store/pm4ani0xvfs894fzc0pqff9dzrw275pg-python3.14-django-celery-email-3.0.0 \
  /nix/store/y2cc058ya7zl1b6dx7sxfx7zbbaxwy5i-python3.13-dvc-task-0.40.2 \
  /nix/store/x7zd25gw627lc1kj3qbw7dpg2s8p528c-python3.14-dvc-task-0.40.2-dist \
  /nix/store/7c35s94yakr0lkmfijmkbgfjb8l334cd-lasuite-drive-0.19.0 \
  /nix/store/34x9zz5yz92sgv2jyzjjr70yyah1px8f-python3.14-tenant-schemas-celery-5.0.0 \
  /nix/store/jkpljnx949szlic9jz1nbkzvgl19bww8-pretalx-2026.2.1-dist \
  /nix/store/29aw24bdv3gydmnc8iypqm2yaygpjyws-python3.14-celery-batches-0.11-dist \
  /nix/store/008n7a697k6286ly0kf351xk6hqmiy7z-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/p61lv8h068n16yny0g71lybkjxrk2hrq-python3.13-django-celery-email-3.0.0-dist \
  /nix/store/ffnzym34vwn0ljr49609lfbrv6d6zcvq-python3.14-django-structlog-10.1.0-dist \
  /nix/store/dl3x7pg10s99gyn06vwx3xfx1yv59q0m-python3.13-flower-2.2.0 \
  /nix/store/gafs9a03jxg6b4l95ybmhzvi6flqi33v-python3.13-djmail-2.0.0-dist \
  /nix/store/ik1alfrii5h1fs2wc11f5j2ng9kb1v8a-pretalx-2026.2.1 \
  /nix/store/qk1mchj0qq54jd4wms7j77n30g2jlkf0-python3.14-nameko-2.14.1-dist \
  /nix/store/xh315g76hg2czag9kvffsms4rz1p38gc-python3.13-kombu-5.6.2 \
  /nix/store/j9dc3yr4yfbiqqmgavxwzk570hnpc00z-python3.13-swh-scheduler-3.3.2 \
  /nix/store/ca1kl3b49hwwaxxv8lximf7m5nyvz5fp-python3.14-dvc-3.67.1 \
  /nix/store/lb5wjf28xmjnr4kv4vmx7y9ci4fxd9ff-python3.14-django-raster-0.8.1-dist \
  /nix/store/h399a4vjrdjdybnn211pcdcf9jnk3l76-python3.14-nameko-2.14.1 \
  /nix/store/vh37yqjcw6gv2hi2n9imxiswz0jqspj1-python3.14-django-lasuite-0.0.29-dist \
  /nix/store/vr98d7dx46mhf00nv5y2wsxjn8j11vk3-python3.13-pytest-celery-1.3.0 \
  /nix/store/h488r5xschnx39gz5yd2lv32d4al2i70-lasuite-docs-6.0.4-dist \
  /nix/store/in3k6b0j43r990prlskiqpj79bsb6n59-python3.14-flower-2.2.0-dist \
  /nix/store/mp8521xdmjqsagvhidql3p4jp1hcmazb-python3.14-djmail-2.0.0 \
  /nix/store/h2z752h8lykph3fymylk3p4778bj8d4j-python3.13-opentelemetry-instrumentation-celery-0.64b0 \
  /nix/store/f8pnlrryzd4yfbvczsw3i6svxzl74186-python3.14-flower-2.2.0 \
  /nix/store/8jx35samcwg6piwv08rrc5k3mp3zws9w-mediagoblin-0.15.0 \
  /nix/store/7vamdd4cqlbxqkb3fjvrrcj8dkppi8gg-python3.13-celery-5.6.3-dist \
  /nix/store/nibg224cmhrr8ghyvzb6xi1agczxz14j-python3.13-django-celery-beat-2.9.0 \
  /nix/store/dfvi79a4mj6w5hlhs1v4602rym7kgx0j-python3.14-django-celery-beat-2.9.0-dist \
  /nix/store/sqhkhggvjal3h3mg16b6y965k5wd20dd-python3.13-nameko-2.14.1 \
  /nix/store/6gby455nbwavwkfz2kssdqvf18nay040-python3.14-pytest-celery-1.3.0 \
  /nix/store/qfs6949qiw2yfr16ladjaiklhhmm6imn-python3.13-azure-servicebus-7.15.0 \
  /nix/store/fq3a6p1qlzh96f8rrxzp6slby190pnnh-python3.14-django-lasuite-0.0.29 \
  /nix/store/jgk5ny6davfxxjpj4jbdhm8qgkhyavl9-python3.13-opentelemetry-instrumentation-celery-0.64b0-dist \
  /nix/store/s0llqjmwi24sjgaxaraimqb3rsgzzcdp-python3.13-django-celery-results-2.6.0-dist \
  /nix/store/6zmzrjb3z0mq7s4zk5yaldvx6nlvrvfs-python3.14-azure-servicebus-7.15.0-dist \
  /nix/store/0p2a8gi69g9kflwjki2kgks6ixdp20s1-python3.13-dvclive-3.49.0-dist \
  /nix/store/h9a85r4a3gyijv6n0sipnmmk641al4dj-python3.13-nameko-2.14.1-dist \
  /nix/store/x042a6cffjb58sdy68swnx7y0yrfjnp0-python3.13-tenant-schemas-celery-5.0.0 \
  /nix/store/a33km2y72ikk2ycpgyh5k6w1da3kgd25-python3.13-mmengine-0.10.7-dist \
  /nix/store/w53yq0gzbnr0gfqswcvv98jwd5rnjsxi-pretalx-2026.2.1-static \
  /nix/store/k47gniy1hjlif5x0pxgb2z9a5n8xbf6a-python3.13-celery-redbeat-2.4.2-dist \
  /nix/store/jd1ly828qbrsp624d3525220n5hijx60-mediagoblin-0.15.0-dist \
  /nix/store/x44131smqwq04wis00rz4izkxphyqgp6-python3.14-dvc-3.67.1-dist \
  /nix/store/670dfpmcdczhgdjrgibgz7mwld4rp92s-python3.14-django-structlog-10.1.0 \
  /nix/store/9f6rhks2n206pim6vjrr7zlf676f84ii-python3.14-kombu-5.6.2 \
  /nix/store/c6kjadka7jl6qk5dxpswzcyfp0cgszwv-python3.13-djmail-2.0.0 \
  /nix/store/qr49gf0qwpj4f3jbcj462fx3lrjpf6k8-python3.13-celery-batches-0.11 \
  /nix/store/zr9g09mkix1hbbiq1jl6gkj7lw9sbjql-python3.13-django-structlog-10.1.0 \
  /nix/store/l0vqcsbs0c8x7i0ym9lpx0rbd2rwg7gx-python3.14-django-celery-results-2.6.0-dist \
  /nix/store/d0rqnh3ndalgkb25yccmmqv9lqddd9q9-python3.13-django-celery-email-3.0.0 \
  /nix/store/wrbgrkbw63rrpvlbvg4sccal325radb4-pretix-2026.9.1 \
  /nix/store/7i1yb8m7fcacavw80bd270kypimizn8j-python3.14-opentelemetry-instrumentation-celery-0.64b0 \
  /nix/store/7qdw2zw2d25lrm41m9qp9am5wslk7f85-python3.14-django-raster-0.8.1 \
  /nix/store/8rqql8xvkd61vvwx3r2m79vxpdszyfks-python3.14-celery-5.6.3-dist \
  /nix/store/1li26as9d81614aqnyfckw0w3lwfldsh-python3.13-mmengine-0.10.7 \
  /nix/store/fvq5n2nik24bvznc0ydid9bf59x49kr3-python3.14-django-celery-beat-2.9.0 \
  /nix/store/6pymgb3gcb1wrfjd6gmy66bpar0z3nan-python3.14-azure-servicebus-7.15.0 \
  /nix/store/45vnbs7f0x273jgwwyifg2qh9l6w49fv-python3.13-django-celery-beat-2.9.0-dist \
  /nix/store/bw76407hyg1abhcbw2g6cy52v6dwg9cb-pretix-2026.9.1-dist \
  /nix/store/97iwvbd3yfbnhv125nfvvq3sv0giv81p-python3.13-celery-5.6.3 \
  /nix/store/yj9mddl1s842hn8qh25zgma4jpjapisw-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/876gcfvsxn2hbqh16szf3yl8mgvv8d5p-python3.13-dvc-3.67.1 \
  /nix/store/fxb65zj076as9b0kwwvhrfr5g12h4njk-python3.14-dvc-3.67.1-dist \
  /nix/store/g745mx557z0a5lvwa9441h9qvdrpfxbl-paperless-ngx-3.4.2 \
  /nix/store/56pn1y9n7qci3cpgdh20r3k826z64bl2-lasuite-drive-0.19.0-dist \
  /nix/store/sfnw9akp9ml7bvig0cmj369hh4n9ql7f-python3.14-opentelemetry-instrumentation-celery-0.64b0-dist \
  /nix/store/6nhjc8yjrk3fmv4vka4xrkv9hszzp0hi-python3.14-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/31zaj1pyzm7zb8ih7n5nzghf49599pql-python3.13-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/3xsk0shl82hl0ldb1x7xq0k5zdvc9csn-python3.13-flower-2.2.0-dist \
  /nix/store/x0dfsk1hq8r2pkxysaqxskci77cd5mmp-python3.14-celery-redbeat-2.4.2-dist \
  /nix/store/m56c5xpqzgzmc2lxajspmrzf3vyg91ls-lasuite-docs-6.0.4 \
  /nix/store/di24c7qwrzk1x09mdr3pz4w47d7r90kk-python3.14-django-google-analytics-app-6.0.0-dist \
  /nix/store/k9mmb59dcfh5vzq4aa44cn345355gi66-python3.14-dvc-3.67.1-dist \
  /nix/store/dshh7xj3qj12h5ybih6di22hg5wfm7cb-python3.14-dvc-3.67.1 \
  /nix/store/hkmvp70xjkm5339dh7qig5ikganjkskx-python3.13-django-structlog-10.1.0-dist \
  /nix/store/zk8ijl1lhyhbpbs5z7nlzd76ixwd9a8g-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/sggnvqkd4y6y79qisprwxb73pczgvd32-python3.13-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/8apg1bky9pk19a7mm7fv9ybx6lj42q1v-python3.13-celery-redbeat-2.4.2 \
  /nix/store/ygmqam207d1bcqyl0j3jkp4hjylz9kwv-python3.13-django-raster-0.8.1 \
  /nix/store/ypvq0275vpj7gxhfwpx0cxqvxgv9gyxn-python3.13-celery-batches-0.11-dist \
  /nix/store/vkknwy1av5pmxhlrxq2kzikwc1xfxy3q-python3.13-dvc-task-0.40.2-dist \
  /nix/store/2jhffhih376wn7lgvdn8lq8vcpqa9alx-python3.14-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/k0wf450a47cwh1az28ayssj4yvf5ny7v-python3.14-dvclive-3.49.0-dist \
  /nix/store/ghip2vjs6yhmflrrajwlw7irh3r6ycm3-lasuite-meet-1.36.3 \
  /nix/store/fr3a1szp82qifaxsb0s6n15rcxdcmm80-python3.13-django-google-analytics-app-6.0.0 \
  /nix/store/9gpsyjnfm8f2l6f8d6wpsnacw3vfbkb9-python3.14-celery-singleton-0.3.1 \
  /nix/store/1v03vvp940x0r86hs6pf42n5xjziqkaz-python3.14-mmengine-0.10.7 \
  /nix/store/6zlmh3cc683vi5f7zjl3gisjf5r0972k-python3.13-django-raster-0.8.1-dist \
  /nix/store/56k95k1p05mz9fjv6zxlc0j5j8i031m4-python3.14-celery-redbeat-2.4.2 \
  /nix/store/7n2iy2mv8jfy0g7blvk4xg54hnlzb4s8-python3.13-celery-singleton-0.3.1-dist \
  /nix/store/4rmqwqyladzplnllycmcy6r823xp3kq5-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/00gwipp4ghd0f5v5w1vq019g8nb5kn3w-python3.14-dvclive-3.49.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/679f1i3rrrd6mz9rxy5f8cdjg54v15rn-python3.14-azure-servicebus-7.15.0 \
  /nix/store/84r03cqj6fpacic2sn9ffz0vprls03jp-python3.13-django-celery-results-2.6.0 \
  /nix/store/64rh6gplskj8d4vn5y7ciyj7xylxxbbz-lasuite-meet-1.36.3-dist \
  /nix/store/ngfmjmjwcklh2a1319py71r5l29a1gz3-python3.14-dvc-3.67.1 \
  /nix/store/gabjfbsrjhw0ddiszgqx190315hq9w8b-python3.14-django-celery-beat-2.9.0 \
  /nix/store/mpfj9pf3vyb52m47q4ak35lp43x4a4dx-python3.14-django-raster-0.8.1-dist \
  /nix/store/2n5jhyrnhmmajybrbqhcj25ks5hqfn2a-mediagoblin-0.15.0-dist \
  /nix/store/99calm2yh5r0wbsabpq8w5gkw8abrpxd-python3.13-django-celery-email-3.0.0-dist \
  /nix/store/jqp7z8nmz0xaqg8r1iy47nqgyhzbaj1x-lasuite-docs-6.0.4 \
  /nix/store/jwq9w0aaqzyjjhd511smkdgp55j2yih8-python3.14-dvc-task-0.40.2 \
  /nix/store/53vwrv9pq4sjfhqf01rhdk0b7dvpyvnz-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/aq9jlnvx1wr358954sra9h663mnlbgyf-python3.14-celery-redbeat-2.4.2 \
  /nix/store/mikbyrrirxaw63zm6c5l20wgb02ibng6-python3.13-dvc-3.67.1-dist \
  /nix/store/65hyiajd7bi2ccrvxc8zavswjmlck396-pretalx-2026.2.1-dist \
  /nix/store/j6f2ir6fldf8hz13d3d62ka0j0hmd2mm-python3.14-nameko-2.14.1-dist \
  /nix/store/g2gcnqp7fg019jbmcnj7w5dhyx00vdj7-python3.13-django-google-analytics-app-6.0.0-dist \
  /nix/store/pni50alcwq2ip537w4dm3r26klfdyrqj-python3.13-opentelemetry-instrumentation-celery-0.64b0-dist \
  /nix/store/5kgkaaaxcrp6rh309v4psmdnmbjm7j53-python3.13-celery-5.6.3-dist \
  /nix/store/87dqzzk7r2f75vjz18a0jgf1w1zj2rkv-python3.14-dvc-3.67.1 \
  /nix/store/sq9zglpcci8za67hb00p0irkplbbxrmh-python3.13-flower-2.2.0 \
  /nix/store/nmcsxvrw8yqsjawkaag0xvc16jczf99m-python3.14-django-lasuite-0.0.29-dist \
  /nix/store/1gh4alwlncl036iyhqysqbnykdpnjini-python3.14-tenant-schemas-celery-5.0.0 \
  /nix/store/f60kpvzzydrkgxm1bdalbc0nnjj9dlmm-paperless-ngx-3.4.2-dist \
  /nix/store/70rxcfapxshd58qvr1jlqd968qlm3r0l-python3.14-django-structlog-10.1.0 \
  /nix/store/x4s2x10xls85d0ba9219mc52bmpmykr7-python3.14-djmail-2.0.0 \
  /nix/store/kcl5j7wr6zli6kp7iv4p2qzzvsd5ki83-python3.14-django-google-analytics-app-6.0.0 \
  /nix/store/hrb8dhrnnyzqkmab12l4g4lfmvljskaq-python3.13-mmengine-0.10.7 \
  /nix/store/7mnzxkfyd6nnlhndfwkq2pslh86l4yzb-python3.13-celery-redbeat-2.4.2 \
  /nix/store/j6vab3hv2l32l59agyzd1p0sr9wc6zh8-python3.13-opentelemetry-instrumentation-celery-0.64b0 \
  /nix/store/2ykagfq2y311vrpap1w0syhsgwx6mjp5-python3.13-swh-scheduler-3.3.2 \
  /nix/store/1jm2bkcaiv7vlq7smkm28x4ijchg1l15-pretix-2026.9.1-dist \
  /nix/store/nhqq8s25daxvg6lcw30ybwhn2675s3vr-python3.14-django-raster-0.8.1 \
  /nix/store/b4ja5jnkpb7bsinwjizbn7cjgcx657pk-python3.13-tenant-schemas-celery-5.0.0-dist \
  /nix/store/g60mkcnw4gc9z44i38qbdl9r1sdr57kw-python3.13-django-celery-results-2.6.0-dist \
  /nix/store/g8vkg65zkq8pxvhx8b3kf7xy32r7ibv7-python3.14-mmengine-0.10.7-dist \
  /nix/store/q1xb0kaqxy6lawfj1x87w9ybhh33zgcw-lasuite-docs-6.0.4-dist \
  /nix/store/liz7jgipa4y0vjwpkdh2y2xj00xhqdsj-python3.13-tenant-schemas-celery-5.0.0 \
  /nix/store/69lg0dlr3jrr9jqyh5s5kqmjspckfqiy-python3.13-dvc-task-0.40.2-dist \
  /nix/store/lpcpvg9j5jx57n5rl22zh9ax86wh6ia3-python3.13-flower-2.2.0-dist \
  /nix/store/gn0pl557mbp5nb562m8k2znrkay5npnl-python3.14-django-celery-results-2.6.0-dist \
  /nix/store/s325qz5nl8x5z2y5yrpsxlcl6wskh79w-pretalx-2026.2.1-static \
  /nix/store/3qpzi4dmnlb6myz78qv1mcwlj2xqwp09-python3.14-django-structlog-10.1.0-dist \
  /nix/store/qwgi9lbqn0g2swnrhfmavvw03ldymx01-python3.14-dvclive-3.49.0 \
  /nix/store/17kyyn52vpwvazwqiyn5avc17328714y-swh \
  /nix/store/d529dp2cprxcxkdzgkjk944h291ap882-pretalx-2026.2.1 \
  /nix/store/129wmcpr66r1hlalirkqsnbhf83ryyyd-python3.13-mmengine-0.10.7-dist \
  /nix/store/9d0bj8b6sgn15cmcnf4v8r0m5qv50a7y-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/7c8s134m4h7nylxmc8a3jamxyz7lzhl8-python3.13-django-celery-beat-2.9.0 \
  /nix/store/yifb363jnwp7sfcz4kl4vlwwxp2g1crz-python3.13-django-raster-0.8.1-dist \
  /nix/store/b6wxrrandsyinh0vxi6bwm5yhm05qflg-python3.13-celery-5.6.3 \
  /nix/store/4bwbldn1nndz85ck0s4l8rij3v80ii9f-python3.14-celery-redbeat-2.4.2-dist \
  /nix/store/3xbc9cjh7mq9rgkzci6vsdjc6sr2shyc-python3.13-dvclive-3.49.0-dist \
  /nix/store/n28liby1x6jdv8nfzdi9053gvgz2rysl-python3.13-nameko-2.14.1-dist \
  /nix/store/zhpbl2fs096jsjglbwx6jdq2sgdjnskq-python3.13-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/zhmj9i0sg5cb85cn83j3vl55p147v4d6-python3.14-dvc-3.67.1-dist \
  /nix/store/sa31cfc0ra3mpb5rg5q9vhxa3r06zar4-python3.14-celery-batches-0.11 \
  /nix/store/mazlwp5xnqz49xkm6xzrgrnf94bwmgci-paperless-ngx-3.4.2 \
  /nix/store/18b38a4dn66dhkxl9gbdgdpwvgy0d5h5-python3.14-djmail-2.0.0-dist \
  /nix/store/5l7aqn5ia2s8aisz6ndx9rpash6f5cj3-python3.14-pytest-celery-1.3.0-dist \
  /nix/store/r609gic1k9ml2a5wi73xj2ahyh1f6rq4-python3.14-mmengine-0.10.7 \
  /nix/store/fppyx4xrqv6p8c9zmimpgq792brz866w-python3.13-nameko-2.14.1 \
  /nix/store/p8nb7nzyrz1qym3wfygkm7gzwszx51s7-python3.14-flower-2.2.0 \
  /nix/store/sivsi43g9ckyhrgs45sspbqn77vk2rnz-python3.13-django-lasuite-0.0.29 \
  /nix/store/hpmg5l6gp1dfa7ng8cgkqdbwliajabdj-python3.14-django-google-analytics-app-6.0.0-dist \
  /nix/store/cyd9x6gsz4s6rwyz173qn86pgm977mnp-python3.13-celery-batches-0.11-dist \
  /nix/store/id3hbzlcw11g707zjxzziizplp2nfn4f-python3.14-django-celery-beat-2.9.0-dist \
  /nix/store/jzaj1kr2v3svgdx226fhdacgc0wf5zgl-python3.13-dvc-task-0.40.2 \
  /nix/store/pnp39bpr5gayl5kh6zf8zsymgg40s3mb-python3.14-kombu-5.6.2-dist \
  /nix/store/rnfrq41cvdgra2c60gfbxn6w54dzwfp2-python3.14-dvc-3.67.1-dist \
  /nix/store/1nhq0zdcic4wffbff3ab1id0rmil1dvj-python3.13-kombu-5.6.2-dist \
  /nix/store/aahr6pkqg26arlfcz2vz8wn298410hw6-python3.14-opentelemetry-instrumentation-celery-0.64b0-dist \
  /nix/store/whaxlgccmb0np8n361xbsq12wrggp79p-python3.14-pytest-celery-1.3.0 \
  /nix/store/3zl4yg6pqisfswf677yzf1ihwahc28nn-python3.13-kombu-5.6.2 \
  /nix/store/xybizcpiai6ba1r73csswjvg0d0bs624-python3.13-django-google-analytics-app-6.0.0 \
  /nix/store/ws2qg2jcvniwmkv2s6xlpnas02cglghb-lasuite-meet-1.36.3 \
  /nix/store/mypb0xhyc4mhnxd0rgbhpgzhgjlm8fcw-python3.13-celery-singleton-0.3.1 \
  /nix/store/jfa1n3iw89f3zm001f9ff379iakkv6q9-python3.14-django-lasuite-0.0.29 \
  /nix/store/i6yczpvdq03k1jvvqwq039dkjp5anzbn-python3.13-djmail-2.0.0-dist \
  /nix/store/24sw1jcvklw9j2yk2ypddnndziblnfv8-python3.14-celery-singleton-0.3.1 \
  /nix/store/cnggxm3sf48gk6diadybqwkmpas6lz8c-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/kw94ap8h39lkqkyqfdv1c97vy93mj697-python3.13-django-lasuite-0.0.29-dist \
  /nix/store/1ylaglf68lfkkrqb54cwwagfzikav5ii-python3.14-dvc-task-0.40.2-dist \
  /nix/store/5mczs3rs143h3s2vdq7c9klrhbgmrgpj-python3.13-django-structlog-10.1.0 \
  /nix/store/knq07i6bp1fcfa2panpg7paqb1gbdxh4-python3.14-opentelemetry-instrumentation-celery-0.64b0 \
  /nix/store/hpfn9xj1wswx5w1gsqmclagl35nd08sh-python3.14-flower-2.2.0-dist \
  /nix/store/8drjbgqsfg1znk8vgb01ciarzyf1pnw6-python3.13-django-raster-0.8.1 \
  /nix/store/609fzpr3w1qqypm4q8swzi06y3jf21k9-python3.14-dvc-3.67.1-dist \
  /nix/store/4r6b58qwckr0x9psl1493iqjcw345vca-python3.13-django-celery-beat-2.9.0-dist \
  /nix/store/ay614wixz6k66zr1vnvs3yf3fjhrvvn1-mediagoblin-0.15.0 \
  /nix/store/w1vsm8r01xkcx3k3fjw48nz9qpwhy84m-python3.14-django-celery-results-2.6.0 \
  /nix/store/vh5mmfg0043j44ir84vafwfia72nlm0f-python3.13-dvclive-3.49.0 \
  /nix/store/01xr0msr7x4alhpv139y1wikdm2ps3p0-python3.14-swh-scheduler-3.3.2 \
  /nix/store/4f2y9l91ar1kbw6avq2a1kk67b05sdqw-python3.14-kombu-5.6.2 \
  /nix/store/qyvpmnhzl2icgnzf8b1khbmq11lmyi21-lasuite-drive-0.19.0-dist \
  /nix/store/cny0x7birvqnq9aa76i6jsacpxg5zs72-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/g7kzcsh283fly8crynnjnkly95y72ca3-python3.14-dvclive-3.49.0-dist \
  /nix/store/hbf36hrm0pfbh1ph295s6wrmbx90fa0i-python3.14-celery-batches-0.11-dist \
  /nix/store/q193bx24bxqicdqv3iih6kl1cbhnfcc5-python3.14-celery-5.6.3 \
  /nix/store/pbq9crg8p9rcvnyayqwn5bfryz2n4wjc-python3.14-celery-5.6.3-dist \
  /nix/store/d4zm56islcvn063p7gqc6j6vsss4ys5z-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/fv0j9y092pv8zcafsjv918df6sd3ddnv-python3.14-tenant-schemas-celery-5.0.0-dist \
  /nix/store/nc3rpawm7bdmfy8f085x65vycbhhi762-python3.14-django-celery-email-3.0.0-dist \
  /nix/store/hwc5q2c1csli42jm1llhs2jrpbclg9jh-python3.13-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/das6679dvy0al1xkhlb8rhvbv2s3x661-python3.14-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/yd8yqrmhrvxbhg9ik7k7w0ixznb39dx0-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/w8xqdk9k5jn0nhyrijzynqgg2nayhm36-python3.13-pytest-celery-1.3.0-dist \
  /nix/store/yq9jwz0laf9yvixgxvw39q44icv2kzb0-python3.14-django-celery-email-3.0.0 \
  /nix/store/fnsc282ghfxrcrln89af0p43d42g2awk-python3.13-celery-redbeat-2.4.2-dist \
  /nix/store/d4xk85q02rhb15yvrw4qwq5z9qcjg2b2-python3.13-celery-singleton-0.3.1-dist \
  /nix/store/n19gyh4npmy8cm2ir1iamdl35pkjdbg5-python3.13-pytest-celery-1.3.0 \
  /nix/store/f0l2p43bgyr6sgnwzyf4qxlq8hhj80ai-python3.13-dvc-3.67.1 \
  /nix/store/4hi1cdassjbh7p2dr93hzqvlmis4qgfk-pretix-2026.9.1 \
  /nix/store/0c9cs7y6i77v0rplgi9nm4n39rmndja5-python3.14-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/dip2k8vrjbid8hchixippaa7mw4867ms-lasuite-drive-0.19.0 \
  /nix/store/k0zv17i992ka6glqz2xb8vhvxzr19sxa-python3.13-celery-batches-0.11 \
  /nix/store/yar5pwcs5srzi4mgkcaqmmriy1mbapxd-python3.14-dvc-3.67.1 \
  /nix/store/a5z8z59bmpl03n54j8vlj2rksrc0ml6r-python3.13-djmail-2.0.0 \
  /nix/store/731k6nyjy9mi7xrakr199c298nq04i7r-python3.14-azure-servicebus-7.15.0-dist \
  /nix/store/kamyg5hz226b7jx7k1yp26ldh1gvlnhm-python3.13-django-celery-email-3.0.0 \
  /nix/store/xbzz5wa3v9v12ff7kbgi1x14radihqbg-python3.13-azure-servicebus-7.15.0-dist \
  /nix/store/gzdw3gxnxvr6c7fqwxz0vzg1g9h96ldv-python3.13-django-structlog-10.1.0-dist \
  /nix/store/zzl906xw262xargphpm01qz44jjnsvih-python3.13-azure-servicebus-7.15.0 \
  /nix/store/wfzd1p1nwpzhxiii3b3p8yjm9rw39jxh-python3.14-nameko-2.14.1 \
  /nix/store/lr9j6b1qfmrf4wllx18d3c48c1aa1rg7-python3.14-celery-singleton-0.3.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q10jy2vzkwv823g3w8d9ykg7h9k90b97-python3.13-opentelemetry-instrumentation-celery-0.64b0-dist \
  /nix/store/j89x26pkq3nacnxcq35advbq982rgcav-python3.14-django-structlog-10.1.0-dist \
  /nix/store/d96ck25y3vmdw36midmi22q8g82mn31h-mediagoblin-0.15.0 \
  /nix/store/2jzvymximr4j7174jg7vhlxcjic1a4vs-python3.13-celery-singleton-0.3.1-dist \
  /nix/store/9myncs6z14qban6b1vdhci41ljk9picb-python3.14-tenant-schemas-celery-5.0.0-dist \
  /nix/store/giswl0aschyl2aqnc73cb6ajyi1580cp-python3.13-pytest-celery-1.3.0 \
  /nix/store/5qs1w38s4amnrxmlnsqjfk8zgh7gp16s-python3.14-dvc-task-0.40.2 \
  /nix/store/s8lpwsbr49v55s2j17g93hnm8chxx1y5-python3.14-pytest-celery-1.3.0 \
  /nix/store/pbvyag56lm13abl9jqzqxjn1ls84jjcg-python3.14-mmengine-0.10.7-dist \
  /nix/store/5jd8jibq383kljnibh5r1by2yibppl3v-python3.13-mmengine-0.10.7-dist \
  /nix/store/8mxl2bycqwl5q9b4ij35rasd2k6hqq96-python3.14-kombu-5.6.2 \
  /nix/store/l9wbbmgqvq3a48cq1hl47h630jlrjbyk-python3.13-mmengine-0.10.7 \
  /nix/store/8mal8av1jlgrq841yh543zs8lb856wis-paperless-ngx-3.4.2 \
  /nix/store/4fx3bmyzr62m3f6xdfywr9iw888cfa64-python3.14-django-celery-results-2.6.0-dist \
  /nix/store/gd20m39bd6az1n8j0r4zy1y1nmxmn76s-python3.14-dvclive-3.49.0 \
  /nix/store/xpfamyv7jlialks9qxf975xsnwlcvb4s-python3.13-kombu-5.6.2-dist \
  /nix/store/n8swgk29i83zja0pwmkiqharhnhjg2jv-python3.14-celery-batches-0.11-dist \
  /nix/store/xvsqv8w13ndcwykyygnhwwz580ngmpb0-python3.13-celery-singleton-0.3.1 \
  /nix/store/8i6m2k1m5rql275h0hfp8sndsjdr7bdd-python3.13-opentelemetry-instrumentation-celery-0.64b0 \
  /nix/store/z8s0d5y3ysr1p5lvziw5smhpf598bwxd-python3.14-azure-servicebus-7.15.0 \
  /nix/store/k7497pxd0s9cxdq7r66li227im4blwrj-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/nl2280fjva015g81gv7gsivzylazwbvh-python3.13-celery-5.6.3-dist \
  /nix/store/6a5313mgvsfjw48gmhcqrjkph89m3rnk-swh \
  /nix/store/q9wv35l16cx33fyrjzdf9f3z41fnz6vl-python3.14-dvc-3.67.1-dist \
  /nix/store/9h3cmnhx0ayird6sbrk3fdxrkl6z66fb-python3.14-django-raster-0.8.1 \
  /nix/store/y21vp6yaja2dbidsxfk5rrvc5j2rm5zj-python3.13-tenant-schemas-celery-5.0.0 \
  /nix/store/db1kbx8qgvq6whqhw6y0bc87w8x6i6mz-python3.13-django-celery-email-3.0.0 \
  /nix/store/91gvb1a8rlj11mpdc28nsqcmfka7k4h2-python3.13-django-structlog-10.1.0 \
  /nix/store/n7jx5ydfjyccjwn5vaqkrpzx1jfix3as-python3.13-django-raster-0.8.1 \
  /nix/store/vnmy5mpd8ss7saj1982nvmyz2qbpsc7g-python3.14-django-google-analytics-app-6.0.0 \
  /nix/store/a5fz9w1g53jvhg776z6vz5qrnpmks5bb-python3.13-celery-redbeat-2.4.2 \
  /nix/store/qd176h4clharyfriph153ln87hczcmz7-python3.13-dvc-3.67.1-dist \
  /nix/store/kr3cq9f52044q4pwk9day9x4xh1vjpm5-python3.13-django-structlog-10.1.0-dist \
  /nix/store/0d1w8vl3691l0i5y8xhgg97ir4xm1cm0-python3.14-celery-singleton-0.3.1-dist \
  /nix/store/530qinl2225q8vdf5b0nbklpshda35pb-python3.14-django-celery-beat-2.9.0 \
  /nix/store/2h6523l2az0hlsxlafmxafbsdx4988wy-python3.13-pytest-celery-1.3.0-dist \
  /nix/store/200yrf8zi5namgbhg0h1p8ps2lhh5mrk-python3.14-celery-5.6.3-dist \
  /nix/store/00bc7dzldzwishz8ciky8rabp2pm1zkn-python3.13-celery-redbeat-2.4.2-dist \
  /nix/store/zxv2f6r18j551qnfa3r3h8xcf4j9cwvg-python3.13-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/sbias2dxfbsjipb05dbbsk1yvv7s6d42-python3.13-swh-scheduler-3.3.2 \
  /nix/store/3dcc41di4g0j7yqkr4yxxapd5a3dbwfh-python3.14-celery-redbeat-2.4.2 \
  /nix/store/8h89spd26y36z71apafx8vm0l573ih3c-python3.13-django-google-analytics-app-6.0.0 \
  /nix/store/70nj3z8l0gd2ybnlvzzrm2lw7qlvi1r2-python3.14-swh-scheduler-3.3.2 \
  /nix/store/60na88p28j6waqfjqyg09q3cjsdpjkdx-python3.14-flower-2.2.0 \
  /nix/store/vys3l6xzrpkwrn044027zvqbxdw7iir4-python3.14-nameko-2.14.1 \
  /nix/store/6sw4gvpmx83r54802kl3x2qblnhi8s59-python3.13-dvclive-3.49.0 \
  /nix/store/k9br22laaa7kpp4i60pzly35g7zj348v-python3.14-pytest-celery-1.3.0-dist \
  /nix/store/w6dk6v4ryvfw4r6l6r4d9p8ih5hjcqbm-python3.13-django-celery-beat-2.9.0 \
  /nix/store/f926mnimy3x7qb1nln4vdjq2chfz5jxs-python3.14-opentelemetry-instrumentation-celery-0.64b0-dist \
  /nix/store/73zwi0vsngl4vf0yrq65j6lq5vl4s9cq-python3.14-django-structlog-10.1.0 \
  /nix/store/khick3c18337q5q65yvjw2zkaxn0i0j3-python3.14-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/xkznbx5z7b031i15qxnja4bw4v4a0kcq-python3.13-azure-servicebus-7.15.0 \
  /nix/store/7qxpiciffbiqdb0wipqs007mjhhf23wp-python3.14-django-google-analytics-app-6.0.0-dist \
  /nix/store/r5zlxii1cifcgkjv23y6jmr87lkxixhi-python3.14-dvclive-3.49.0-dist \
  /nix/store/sk5x8kqnjrw6gd9mhq8wh61g8i9ky2pd-python3.14-dvc-3.67.1-dist \
  /nix/store/320fky9a82vzgilfy9k6p34lxpx5ka4d-python3.13-flower-2.2.0 \
  /nix/store/h5bkhy9cq85lhsmb0x6rybyjl61yk4dl-python3.13-nameko-2.14.1 \
  /nix/store/gm7130yazz7jprhlidccir1vfkvd7j4f-python3.14-tenant-schemas-celery-5.0.0 \
  /nix/store/yf9d0dmp7wiby8hf3rww0d6mdzkvmvqq-python3.14-celery-singleton-0.3.1 \
  /nix/store/n64kz1ad2lhm3pg267n21lawp78xf7nr-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/5pwin3w3blym9ihi4185j7bnjlnk93g4-python3.14-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/66k4akbvzq6pi88q6fad4vla2niavn8v-mediagoblin-0.15.0-dist \
  /nix/store/gkxh273rq6n8pb7326c6fpalfbzi84w9-python3.13-azure-servicebus-7.15.0-dist \
  /nix/store/gkzn4mllc3kmrp8n655r41vsx2jbc01v-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/6fkbd8drzxhm3kdzpigikd0as32yy1my-python3.13-celery-batches-0.11-dist \
  /nix/store/ylr79bc54ckv88s6cjarvhfvrndwxlhd-python3.14-celery-batches-0.11 \
  /nix/store/w7vrvlr86sgxf3qqad74jpbd1gb1ib7v-python3.14-dvc-task-0.40.2-dist \
  /nix/store/sbf0iy39cjqwpwx1sir1bwfsy5zw9lcp-python3.14-kombu-5.6.2-dist \
  /nix/store/zz9bxhj6kr904xkc4finx3kcaz6rvwv8-python3.13-dvc-task-0.40.2-dist \
  /nix/store/yzzkgqshj9i2ha70pfzxqjrbjw7kahik-python3.13-celery-batches-0.11 \
  /nix/store/402cnwck3n1jw7g7pp982n1zni4flbmh-python3.14-django-celery-email-3.0.0 \
  /nix/store/kppx66ga1vj05cc7g55xyb1c1sqj2ahk-python3.13-dvc-3.67.1 \
  /nix/store/wm33zjv0dq8s98n6wy2w58jckr8zcg44-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/aq6jnqba8klaxl7w3cvkjfh4ww1cjdss-python3.13-kombu-5.6.2 \
  /nix/store/x0vzsjywc6r53fskys0a485c3m6nx7ff-python3.14-celery-5.6.3 \
  /nix/store/dwyl5gcajmfw9lz406hlm9s035bnad2n-python3.13-django-celery-results-2.6.0 \
  /nix/store/k18m8wx1ijwljg1sx73465fgzw9wqr0x-python3.14-django-celery-beat-2.9.0-dist \
  /nix/store/2nnhh35rfk5hll46nhw0s76v5i93hq91-python3.13-dvclive-3.49.0-dist \
  /nix/store/pd6821ilhc9vad2m1bji2yqy5fz172fl-paperless-ngx-3.4.2-dist \
  /nix/store/0klkbn01kd2qjg0dycnpzrfnsidqr0ny-python3.13-dvc-task-0.40.2 \
  /nix/store/a2f9gjkk65diwkjqdwfc29b794bvfma1-python3.14-opentelemetry-instrumentation-celery-0.64b0 \
  /nix/store/b7kamygn0jkx5qyy1mc0ppc1gmijy0sb-python3.14-dvc-3.67.1 \
  /nix/store/fw202zqj8pcxiv6bqj6rpd1f4c16qm48-python3.13-flower-2.2.0-dist \
  /nix/store/qmhrjnz0b763ybcbr9gj3d1xdcxhykbp-python3.13-nameko-2.14.1-dist \
  /nix/store/3vzyyrswdwdr1k2p9fgsnrwp32if1bn1-python3.14-mmengine-0.10.7 \
  /nix/store/440wz51yam7lbq1xkpavfk67hmcskjyh-python3.13-django-celery-email-3.0.0-dist \
  /nix/store/pjnyabrvshijabdk1123d913b8g4hn5y-python3.13-djmail-2.0.0-dist \
  /nix/store/3546y9ilcwp0m6pn0am6z2h82z364zic-python3.13-celery-5.6.3 \
  /nix/store/q8k05jm6fi1h9vwqvip70ydvn1gbrm5d-python3.14-djmail-2.0.0-dist \
  /nix/store/6d6c7xv12q7ng24lgb1r1y6ii9srrawl-python3.14-dvc-3.67.1 \
  /nix/store/zc4p89vmm540ymrg7izdky5p1mv4ayw2-python3.14-azure-servicebus-7.15.0-dist \
  /nix/store/9c87x98ciwpnkj1g54sp8705ij35vxiw-python3.14-django-celery-email-3.0.0-dist \
  /nix/store/x7x0b5yvqm601q4qmvwxizghbivlvz5s-python3.14-nameko-2.14.1-dist \
  /nix/store/q8qvkiwcyafz3r1jsdab955fx3r6vkq9-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/4cd5956465jklhdmg5s4vbrmcmby5rp6-python3.14-flower-2.2.0-dist \
  /nix/store/h1xpiah3y8jh298j2yv9ss3al1wb3rk3-python3.13-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/bv7j02mbd73mh47ag93cfsq1mnaibb48-python3.13-django-raster-0.8.1-dist \
  /nix/store/rbnw8x6xbg32hlhkm8z3h9n2glk6l4dh-python3.14-django-celery-results-2.6.0 \
  /nix/store/0g9hz99f4y8gzf61ad4rqfwb6jpd2knf-python3.14-djmail-2.0.0 \
  /nix/store/lgkql6g2wvxka28s6snwzfl1kpylh043-python3.14-dvc-3.67.1 \
  /nix/store/98a2r2rhdd5sq3b02mlbssppgbgv2mlx-python3.13-django-google-analytics-app-6.0.0-dist \
  /nix/store/z2vwnrby3r3zr6xgsly2lj5b7wf7z5yx-python3.14-celery-redbeat-2.4.2-dist \
  /nix/store/fqxq624kzb9dr5j6ykfa42k16sw0bbcb-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/wrx7rhlihdn7bhaw85vyximg7287pc0b-python3.13-django-celery-beat-2.9.0-dist \
  /nix/store/mvvkni5cz230m9hmz1b6s4r13svx187m-python3.13-django-celery-results-2.6.0-dist \
  /nix/store/5g3k8fk2jm9jdjjkkd5p3i1hjdli1ysp-python3.14-dvc-3.67.1-dist \
  /nix/store/fkg8qnrpcibxl0izkm49b6jwhi7w578b-python3.13-tenant-schemas-celery-5.0.0-dist \
  /nix/store/08gm0k784bp5dbvkrjrxyj757f8a94cr-python3.14-django-raster-0.8.1-dist \
  /nix/store/1vag7sj6w0714l94wshb3zbfl04gyslc-python3.13-djmail-2.0.0
```
---
### `x86_64-linux`

  :x: 8 packages failed to build:

- inventree
- froide-govplan
- froide
- python313Packages.mmcv
- python314Packages.swh-scheduler
- swh
- python314Packages.mmcv
- weblate

  :white_check_mark: 60 packages built:

- dvc
- dvc-with-remotes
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
- python313Packages.django-celery-email
- python313Packages.django-celery-beat
- python313Packages.django-celery-results
- python313Packages.django-google-analytics-app
- python313Packages.django-lasuite
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.django-filingcabinet
- python313Packages.dvc
- python313Packages.dvc-task
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python313Packages.kombu
- python313Packages.flower
- paperless-ngx
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.mmengine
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
- python314Packages.django-lasuite
- python314Packages.django-raster
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.flower
- python314Packages.kombu
- python313Packages.nameko
- python313Packages.swh-scheduler
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.tenant-schemas-celery
- python314Packages.mmengine

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- froide-govplan
- froide
- inventree
- python313Packages.mmcv
- python314Packages.mmcv
- weblate

  :white_check_mark: 62 packages built:

- dvc
- dvc-with-remotes
- lasuite-drive
- lasuite-docs
- lasuite-meet
- mediagoblin
- pretalx
- pretix
- python313Packages.azure-servicebus
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.celery-redbeat
- python313Packages.django-celery-results
- python313Packages.django-google-analytics-app
- python313Packages.django-lasuite
- python313Packages.django-raster
- python313Packages.django-filingcabinet
- python313Packages.djmail
- python313Packages.django-structlog
- python313Packages.dvc
- python313Packages.dvc-task
- python313Packages.dvc-hdfs
- python313Packages.flower
- python313Packages.kombu
- python313Packages.dvclive
- python313Packages.mmengine
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.nameko
- python313Packages.tenant-schemas-celery
- python314Packages.azure-servicebus
- python313Packages.swh-scheduler
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-lasuite
- python314Packages.celery
- python314Packages.django-raster
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.flower
- python314Packages.kombu
- python314Packages.django-structlog
- paperless-ngx
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- python314Packages.mmengine
- swh

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- froide-govplan
- python313Packages.mmcv
- python314Packages.mmcv

  :white_check_mark: 55 packages built:

- dvc
- dvc-with-remotes
- mediagoblin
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
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.flower
- python313Packages.kombu
- python313Packages.mmengine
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
- python314Packages.django-raster
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.flower
- python314Packages.kombu
- python314Packages.mmengine
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- swh
