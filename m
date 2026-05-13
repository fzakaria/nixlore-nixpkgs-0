From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaziPlugins.updater: leverage nixpkgs-plugin-update
Date: Wed, 13 May 2026 16:02:05 +0000
Message-ID: <519819.c4442899496@nixpkgs.nixlore.dev>
In-Reply-To: <519819@nixpkgs.nixlore.dev>
References: <519819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519819#issuecomment-4442899496
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519819`
Commit: [`dc18288e1a9a830963b372fdca1a876b3d22d5b8`](https://github.com/NixOS/nixpkgs/commit/dc18288e1a9a830963b372fdca1a876b3d22d5b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc18288e1a9a830963b372fdca1a876b3d22d5b8..pull/519819/head))
Merge: [`8ba5e646da95b874f6cbd11817f0c9ce6cc28ced`](https://github.com/NixOS/nixpkgs/commit/8ba5e646da95b874f6cbd11817f0c9ce6cc28ced)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/25810522548

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519819-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/n13vrwnwzx8c4kipdgqz0n1si5pi01pp-bypass.yazi-0-unstable-2025-06-01 \
  /nix/store/7f8w4zc4pl7kzi81zg2gg1cs3h04ksp8-chmod.yazi-0-unstable-2026-02-27 \
  /nix/store/k6q83qynzs23f5w57yp64pjj1rf8d237-clipboard.yazi-0-unstable-2026-05-10 \
  /nix/store/gbm8pwbg87x0q3960n40s0dvnw7mc657-close-and-restore-tab.yazi-0-unstable-2025-05-29 \
  /nix/store/0d46x6z1ji5zl1zkawf91k30rvmck2h8-compress.yazi-0.6 \
  /nix/store/w80wmnnzz6q2hwh3i6dnx0ifilxrplgd-convert.yazi-0-unstable-2025-06-28 \
  /nix/store/wxb5s2bphrjxnpmypd29n0y6ris8jajg-diff.yazi-0-unstable-2026-01-24 \
  /nix/store/v40w5fla0z5php6z58jpzsqrxrmq5dc0-full-border.yazi-0-unstable-2026-04-22 \
  /nix/store/dvnz2nqs8b6mm8jsl8cw8lcn1cisy8wd-git.yazi-0-unstable-2026-02-27 \
  /nix/store/v45bfbg9yh7493gl9vgsa1j92k7i32sc-gvfs.yazi-0-unstable-2026-03-29 \
  /nix/store/snaq9crs3m87vva9kc7x5gcxnvcaz53m-jump-to-char.yazi-0-unstable-2025-06-18 \
  /nix/store/860k52c4rkvxw59v112y618c3qawhwmc-lazygit.yazi-0-unstable-2026-05-02 \
  /nix/store/yl2lx379929fwlid6d04fagcgxrmvj6i-lsar.yazi-0-unstable-2026-01-24 \
  /nix/store/5ss5hs09lr1bam1v1bj9czapi9zgagfv-mediainfo.yazi-0-unstable-2026-04-10 \
  /nix/store/8f6qvmplk915rhpxf7cgk4p5mr5d6iqa-mount.yazi-0-unstable-2026-04-09 \
  /nix/store/zfmk4rg8z66fh344gs2n657ahardka3v-office.yazi-0-unstable-2025-09-20 \
  /nix/store/396dhds5hsymcllwpy593569s1z9vqqx-piper.yazi-0-unstable-2026-01-24 \
  /nix/store/v8d16n7vr7dvwmm5k14wfvcsdib62vm0-relative-motions.yazi-0-unstable-2025-07-09 \
  /nix/store/cbzcfclpwdxddchm0z7m4dadw1dxabvp-restore.yazi-0-unstable-2026-04-04 \
  /nix/store/fzi51xjlp5iz1s3krcq49q3c196czwzh-smart-enter.yazi-0-unstable-2025-06-18 \
  /nix/store/pp40icl043p9qq3qrqd6357v1yq0g8cr-smart-filter.yazi-0-unstable-2025-12-29 \
  /nix/store/gf3gf3bzbsycz9svj6076y06gql6dr9m-smart-paste.yazi-0-unstable-2025-06-18 \
  /nix/store/kjn1idq5qb3hpdaqyr55hgqmf5yswcym-split-tabs.yazi-0-unstable-2026-05-13 \
  /nix/store/hn9x00vswmdb6n4kdvssw65sdcyxflnd-sshfs.yazi-2.1.0 \
  /nix/store/yc2l75viqg6pnqwww3qrbiwjiayacyh7-starship.yazi-0-unstable-2026-03-22 \
  /nix/store/jzfbfkpdq738gfk67x654j2l43jja0nh-sudo.yazi-0-unstable-2026-05-07 \
  /nix/store/15hqcimcnkrnbbqwgzcvd2rfwv6bf8qi-toggle-pane.yazi-0-unstable-2026-05-07 \
  /nix/store/5ddnd8321pm3ydfskc7z4857g5za1vqx-vcs-files.yazi-0-unstable-2026-04-10 \
  /nix/store/zzmyd9fh1sb5sd4026k3j6gvydl5zbcd-yafg.yazi-0-unstable-2026-05-06 \
  /nix/store/wi06g5480dmjicizldk8clcvgjl00yp5-yatline.yazi-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519819-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/m0kx0iq495lwadmv540jx61qdhalr85z-bypass.yazi-0-unstable-2025-06-01 \
  /nix/store/q336qa3lyv0h8kz7j3bxpwjs4nqax4nr-chmod.yazi-0-unstable-2026-02-27 \
  /nix/store/01lnbf7zrbmbpgzg0wqvx4znzf72lgpk-clipboard.yazi-0-unstable-2026-05-10 \
  /nix/store/w2k9in4kfr2vf6yjc07v6xk2rlawaxvr-close-and-restore-tab.yazi-0-unstable-2025-05-29 \
  /nix/store/dsfdnvip2cgjnyvyqgp144vvsc1bm1d3-compress.yazi-0.6 \
  /nix/store/v8zlq3mx4q1zhriq7h7fd4sbdhiar7mi-convert.yazi-0-unstable-2025-06-28 \
  /nix/store/7ca3p6fsx30bz69r6l6c23b5xs9faljx-diff.yazi-0-unstable-2026-01-24 \
  /nix/store/r9zas5x0jg8fbhijicx8l9dfv8vq8i0y-full-border.yazi-0-unstable-2026-04-22 \
  /nix/store/f3sy9chz1zhy35zw8l0nba7pq8skwl68-git.yazi-0-unstable-2026-02-27 \
  /nix/store/pz22p8zym06aciy9hsa97v2z6wdf0lrk-gvfs.yazi-0-unstable-2026-03-29 \
  /nix/store/r9j5jvkimy9q6vvgnag54xdck1sn0n9f-jump-to-char.yazi-0-unstable-2025-06-18 \
  /nix/store/fygqyllp0fbx12z56nlzk8lx7crzk4sw-lazygit.yazi-0-unstable-2026-05-02 \
  /nix/store/k44v7as4s131mmalqn70saq7xq74470k-lsar.yazi-0-unstable-2026-01-24 \
  /nix/store/7la8w7818qw67a6hsa2wj34jm6d6wv8d-mediainfo.yazi-0-unstable-2026-04-10 \
  /nix/store/isizj6101pq5srqz7hxy348ci9f494va-mount.yazi-0-unstable-2026-04-09 \
  /nix/store/rbjkfl1mp3ph740yk61qagxw6g0xf4s8-office.yazi-0-unstable-2025-09-20 \
  /nix/store/2h6mcnhzdnv9rlbs1rwi8ymlf9bjvg70-piper.yazi-0-unstable-2026-01-24 \
  /nix/store/4s30d3ygvfn7v09sz0ib22hmailfx5c6-relative-motions.yazi-0-unstable-2025-07-09 \
  /nix/store/mfrzks18n7pwqr5i4bg63m8i53sz2n1j-restore.yazi-0-unstable-2026-04-04 \
  /nix/store/vg7jdhrbgdrpmlgi1pmyf7lg4bx86ky2-smart-enter.yazi-0-unstable-2025-06-18 \
  /nix/store/bs91lmwdd682jc710j8djmkckdxmf3d8-smart-filter.yazi-0-unstable-2025-12-29 \
  /nix/store/ddy3hxjdcx88qfkkn1l4n1m72jbcpkk5-smart-paste.yazi-0-unstable-2025-06-18 \
  /nix/store/xskwfy8gw3gbj21rf4msl0i2755wxa22-split-tabs.yazi-0-unstable-2026-05-13 \
  /nix/store/s82cq4cj4qwplblms72i7ig7l3qm05xj-sshfs.yazi-2.1.0 \
  /nix/store/1a7w6xwvy1z36ld7dmf4wkmqkp5mdljd-starship.yazi-0-unstable-2026-03-22 \
  /nix/store/63adccamnnlkyviq2biwbzd18ipcqxi6-sudo.yazi-0-unstable-2026-05-07 \
  /nix/store/bp83f8s3sh7d6wm00z82wyd328nvwqpr-toggle-pane.yazi-0-unstable-2026-05-07 \
  /nix/store/vrrwwzk2bs1rmm9yr41wdfkz23ksi1g0-vcs-files.yazi-0-unstable-2026-04-10 \
  /nix/store/rmxvwa8fwxzxqb04a860sxmwjyvylwn7-yafg.yazi-0-unstable-2026-05-06 \
  /nix/store/y316crybz3rsswy04306sgqn24jj5fys-yatline.yazi-0.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519819-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/ipdhjyj9czyqc8ci9cx3sxxcm9a0pg5z-bypass.yazi-0-unstable-2025-06-01 \
  /nix/store/zdmgff4r21c4s02a8ql3w7ngcn666jfb-chmod.yazi-0-unstable-2026-02-27 \
  /nix/store/qwa4wb7pcmsvfyiy653n1jhksv94qfzv-clipboard.yazi-0-unstable-2026-05-10 \
  /nix/store/kspla47h44hv3z299gh53nbphkjrcjcr-close-and-restore-tab.yazi-0-unstable-2025-05-29 \
  /nix/store/15sabgq92qjz10f6n2vs88822ysjy5s3-compress.yazi-0.6 \
  /nix/store/wh51xk7xiaa7wcxmhmzmkiqbq8y599pi-convert.yazi-0-unstable-2025-06-28 \
  /nix/store/c3m87v894a88mswrvrhf7nwd2bxqsiv6-diff.yazi-0-unstable-2026-01-24 \
  /nix/store/wvhf37krydi0clr2g7yzws1pli296r7c-full-border.yazi-0-unstable-2026-04-22 \
  /nix/store/7k5l7b8m8x6glahj1hh7s20w064hhnfx-git.yazi-0-unstable-2026-02-27 \
  /nix/store/f9shq1qyids0sr4cnp7gc0w9my2mffda-jump-to-char.yazi-0-unstable-2025-06-18 \
  /nix/store/95caiipwqm72mrdmm9lnzh0cdas7b8v0-lazygit.yazi-0-unstable-2026-05-02 \
  /nix/store/20hglzlvl36bq97j911c5gxg6cy0b3zc-lsar.yazi-0-unstable-2026-01-24 \
  /nix/store/z6i2hp295g56h3r2bq0b8rvgp9cna879-mactag.yazi-0-unstable-2026-04-10 \
  /nix/store/a36hrb9nsisv1xj2h1c5mxs0aij45y6l-mediainfo.yazi-0-unstable-2026-04-10 \
  /nix/store/x5hqxl125vkc7j5j857zxgssfqgmvbb7-mount.yazi-0-unstable-2026-04-09 \
  /nix/store/2k2zki3a1giywr7ac56g6777a0cbq83y-office.yazi-0-unstable-2025-09-20 \
  /nix/store/dy8b85c4y8fi0b80wminavg3l7ldlgdq-piper.yazi-0-unstable-2026-01-24 \
  /nix/store/50wvl2lcmhx48a08dzia73k9mcz3llfk-relative-motions.yazi-0-unstable-2025-07-09 \
  /nix/store/ngymkj84hfwpspxcngrxgizlb0bvmw49-restore.yazi-0-unstable-2026-04-04 \
  /nix/store/s2mqjxkfs2xx82yv5japijs0z81rq1lm-smart-enter.yazi-0-unstable-2025-06-18 \
  /nix/store/jk8bj0ynz5a1462z98a1hbd5w7cklw48-smart-filter.yazi-0-unstable-2025-12-29 \
  /nix/store/65dmhif0d510himmafply7bi3s11ibfc-smart-paste.yazi-0-unstable-2025-06-18 \
  /nix/store/9yf16h0kz02pzai0246dm4mas2cd2bnf-split-tabs.yazi-0-unstable-2026-05-13 \
  /nix/store/yn7f6mjmg9hb1b0dmm19z0yzxwl6ihc6-sshfs.yazi-2.1.0 \
  /nix/store/1f3w56n2p79y3rw0l0y4fxgcqm87q52w-starship.yazi-0-unstable-2026-03-22 \
  /nix/store/92v857iyyd54ckmdji277mvn5hl458wm-sudo.yazi-0-unstable-2026-05-07 \
  /nix/store/309hqx0xhdxy4858rq5jl2bn973j7mgg-toggle-pane.yazi-0-unstable-2026-05-07 \
  /nix/store/arlyh3v7yj8pxljlz0iyc57a2f72skqa-vcs-files.yazi-0-unstable-2026-04-10 \
  /nix/store/xvcxdq63yrr61vikql7fdcxrh8v3cgsq-yafg.yazi-0-unstable-2026-05-06 \
  /nix/store/wh488i97j76d1m9iijshaghzlksf8cm4-yatline.yazi-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519819-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/c25cqsg0nlx62lpzvkh5s3vs2lbrrask-bypass.yazi-0-unstable-2025-06-01 \
  /nix/store/yvhnvlgvbr8hvg351kabhrj6li9rcdzv-chmod.yazi-0-unstable-2026-02-27 \
  /nix/store/ba7dp7v6zz91v803q6zzcmp82cqmg1gb-clipboard.yazi-0-unstable-2026-05-10 \
  /nix/store/37yrky46vskbyyw01f9vhqcwvg3paa4d-close-and-restore-tab.yazi-0-unstable-2025-05-29 \
  /nix/store/dvidck17m17yghyv58sgcp2m1irg7xsy-compress.yazi-0.6 \
  /nix/store/aqd4y420jn2s0ma0f0kblhrbi6pdq4wm-convert.yazi-0-unstable-2025-06-28 \
  /nix/store/2wx381jcm3nvpmfrb7kq7nvrkycrciag-diff.yazi-0-unstable-2026-01-24 \
  /nix/store/0nzxqicn0mn29nfp211dn1ash3786jib-full-border.yazi-0-unstable-2026-04-22 \
  /nix/store/s89i1g08s14jjvp016y2hb0zkd7qf2hf-git.yazi-0-unstable-2026-02-27 \
  /nix/store/i9js46j17nn5dr28l3qai2n5s813p61c-jump-to-char.yazi-0-unstable-2025-06-18 \
  /nix/store/7ngi5ggs64y3xcd32mdd3hbypgdby7c3-lazygit.yazi-0-unstable-2026-05-02 \
  /nix/store/dkwyxc9vhbac4yxcxnnj1nfxq6zz2rhf-lsar.yazi-0-unstable-2026-01-24 \
  /nix/store/341ral6hy7wwvcmypyj4mp1kgbwisbc5-mactag.yazi-0-unstable-2026-04-10 \
  /nix/store/4rxmjimwj317794kag6lirja9pqr10n3-mediainfo.yazi-0-unstable-2026-04-10 \
  /nix/store/syrfvv0cnja1mmc70pjwkm69qi7860gf-mount.yazi-0-unstable-2026-04-09 \
  /nix/store/70wrsy7g9dn5wgq6jz9bd0g867kkb0kr-office.yazi-0-unstable-2025-09-20 \
  /nix/store/mkysrhhm2py2jrqlvah5z94s1vgw5kl9-piper.yazi-0-unstable-2026-01-24 \
  /nix/store/py4b1pj7c4li85375dnapbz41kx35lsb-relative-motions.yazi-0-unstable-2025-07-09 \
  /nix/store/ikgjxi93dg2qrdax6rz1sm5clp39js93-restore.yazi-0-unstable-2026-04-04 \
  /nix/store/98l1iiqyvjlxx3bhyf2bn9mnhszk7a0l-smart-enter.yazi-0-unstable-2025-06-18 \
  /nix/store/kyzqmn1qp81n3s2kj5clxhmsrwqhnq9q-smart-filter.yazi-0-unstable-2025-12-29 \
  /nix/store/95cd1xk5s34af45gzmx30a30hn5jll6x-smart-paste.yazi-0-unstable-2025-06-18 \
  /nix/store/bl0krsbs3nmm7i6p5a876mlrpi64f8qm-split-tabs.yazi-0-unstable-2026-05-13 \
  /nix/store/490ml8s1q98kkwp07pxwgv1k8x8213f8-sshfs.yazi-2.1.0 \
  /nix/store/fspw29zl2mn3sr5iy16v1khkv2hs0r1r-starship.yazi-0-unstable-2026-03-22 \
  /nix/store/21j6590s5lykjdk1in37s2pzp0injs3n-sudo.yazi-0-unstable-2026-05-07 \
  /nix/store/y5vcnxhrniadkk65s042pfi1cy775pqg-toggle-pane.yazi-0-unstable-2026-05-07 \
  /nix/store/fw8pahdb8f7z26n8k3y1w1jgpm84fwww-vcs-files.yazi-0-unstable-2026-04-10 \
  /nix/store/i8n3fag45cfjf9wxdrzfnid0r18wjy0w-yafg.yazi-0-unstable-2026-05-06 \
  /nix/store/ys6gsrnk1iikb7rjpzv4lhvqp960dyy0-yatline.yazi-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 30 packages built:

- yaziPlugins.bypass
- yaziPlugins.chmod
- yaziPlugins.clipboard
- yaziPlugins.close-and-restore-tab
- yaziPlugins.compress
- yaziPlugins.convert
- yaziPlugins.diff
- yaziPlugins.full-border
- yaziPlugins.git
- yaziPlugins.gvfs
- yaziPlugins.jump-to-char
- yaziPlugins.lazygit
- yaziPlugins.lsar
- yaziPlugins.mediainfo
- yaziPlugins.mount
- yaziPlugins.office
- yaziPlugins.piper
- yaziPlugins.relative-motions
- yaziPlugins.restore
- yaziPlugins.smart-enter
- yaziPlugins.smart-filter
- yaziPlugins.smart-paste
- yaziPlugins.split-tabs
- yaziPlugins.sshfs
- yaziPlugins.starship
- yaziPlugins.sudo
- yaziPlugins.toggle-pane
- yaziPlugins.vcs-files
- yaziPlugins.yafg
- yaziPlugins.yatline

---
### `aarch64-linux`

  :white_check_mark: 30 packages built:

- yaziPlugins.bypass
- yaziPlugins.chmod
- yaziPlugins.clipboard
- yaziPlugins.close-and-restore-tab
- yaziPlugins.compress
- yaziPlugins.convert
- yaziPlugins.diff
- yaziPlugins.full-border
- yaziPlugins.git
- yaziPlugins.gvfs
- yaziPlugins.jump-to-char
- yaziPlugins.lazygit
- yaziPlugins.lsar
- yaziPlugins.mediainfo
- yaziPlugins.mount
- yaziPlugins.office
- yaziPlugins.piper
- yaziPlugins.relative-motions
- yaziPlugins.restore
- yaziPlugins.smart-enter
- yaziPlugins.smart-filter
- yaziPlugins.smart-paste
- yaziPlugins.split-tabs
- yaziPlugins.sshfs
- yaziPlugins.starship
- yaziPlugins.sudo
- yaziPlugins.toggle-pane
- yaziPlugins.vcs-files
- yaziPlugins.yafg
- yaziPlugins.yatline

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 30 packages built:

- yaziPlugins.bypass
- yaziPlugins.chmod
- yaziPlugins.clipboard
- yaziPlugins.close-and-restore-tab
- yaziPlugins.compress
- yaziPlugins.convert
- yaziPlugins.diff
- yaziPlugins.full-border
- yaziPlugins.git
- yaziPlugins.jump-to-char
- yaziPlugins.lazygit
- yaziPlugins.lsar
- yaziPlugins.mactag
- yaziPlugins.mediainfo
- yaziPlugins.mount
- yaziPlugins.office
- yaziPlugins.piper
- yaziPlugins.relative-motions
- yaziPlugins.restore
- yaziPlugins.smart-enter
- yaziPlugins.smart-filter
- yaziPlugins.smart-paste
- yaziPlugins.split-tabs
- yaziPlugins.sshfs
- yaziPlugins.starship
- yaziPlugins.sudo
- yaziPlugins.toggle-pane
- yaziPlugins.vcs-files
- yaziPlugins.yafg
- yaziPlugins.yatline

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 30 packages built:

- yaziPlugins.bypass
- yaziPlugins.chmod
- yaziPlugins.clipboard
- yaziPlugins.close-and-restore-tab
- yaziPlugins.compress
- yaziPlugins.convert
- yaziPlugins.diff
- yaziPlugins.full-border
- yaziPlugins.git
- yaziPlugins.jump-to-char
- yaziPlugins.lazygit
- yaziPlugins.lsar
- yaziPlugins.mactag
- yaziPlugins.mediainfo
- yaziPlugins.mount
- yaziPlugins.office
- yaziPlugins.piper
- yaziPlugins.relative-motions
- yaziPlugins.restore
- yaziPlugins.smart-enter
- yaziPlugins.smart-filter
- yaziPlugins.smart-paste
- yaziPlugins.split-tabs
- yaziPlugins.sshfs
- yaziPlugins.starship
- yaziPlugins.sudo
- yaziPlugins.toggle-pane
- yaziPlugins.vcs-files
- yaziPlugins.yafg
- yaziPlugins.yatline
