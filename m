From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flatten-dict: 0.5.0 -> 0.6.0
Date: Mon, 16 Nov 2026 22:00:27 +0000
Message-ID: <589162.c6930671606@nixpkgs.nixlore.dev>
In-Reply-To: <589162@nixpkgs.nixlore.dev>
References: <589162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589162#issuecomment-6930671606
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589162`
Commit: [`badc97bc1e48293ab65adfab818e001e988942bb`](https://github.com/NixOS/nixpkgs/commit/badc97bc1e48293ab65adfab818e001e988942bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/badc97bc1e48293ab65adfab818e001e988942bb..pull/589162/head))
Merge: [`80f7b18b2fd441471856ab4bf90a96483f8414fd`](https://github.com/NixOS/nixpkgs/commit/80f7b18b2fd441471856ab4bf90a96483f8414fd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43954578583/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dj7vg0pcr8w65k2izzkpkdyys9vqxx9l-python3.14-dvc-s3-3.3.0-dist \
  /nix/store/rc0i82dia6i5q1b6vbijwgyg938bpr21-python3.14-mmengine-0.10.7-dist \
  /nix/store/4hbz68zw8m54jkxsg3ccg3hvnak9dajj-python3.14-dvc-render-1.0.2-dist \
  /nix/store/5h69956n354yfdy81ljl9llzl755vk16-python3.13-dvc-render-1.0.2 \
  /nix/store/vwqsh0k9z641vahjc1c3y6nsvpphkgg0-python3.13-mmcv-2.2.0-dist \
  /nix/store/sm4adzppm0mhpxdsag3kdabac0gzdz5h-python3.13-dvclive-3.49.0 \
  /nix/store/14j4xwhlskdl6197m124jivax19jwm9v-python3.13-dvc-3.67.1-dist \
  /nix/store/scqlwwz7lx51nlwpqq9r2vygsf3iw8mi-python3.14-dvc-3.67.1 \
  /nix/store/800i7zi7gvqbqvm28frkhzkmnvy8ibfg-python3.14-dvc-render-1.0.2 \
  /nix/store/vblv75a6n7km46nh14ah1a3wimfy7gin-python3.13-mmcv-2.2.0 \
  /nix/store/jg1s3d6kp5vs4hd224jpk0vs523hibg1-python3.14-flatten-dict-0.6.0-dist \
  /nix/store/gbv2dp2n7626y3w8zfslp5aw752h19wz-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/gq4avrvd7jxf9akfannsqhxcw34p698l-python3.14-dvc-3.67.1 \
  /nix/store/l94f3h5iiwbh01y6hgyk6vwd611qp45a-python3.14-mmcv-2.2.0-dist \
  /nix/store/dirkb455w5jww8aar15gmr4f00ryx9hz-python3.13-dvc-render-1.0.2-dist \
  /nix/store/ir866wljn83wjihcak9siijq3k65afq9-python3.13-dvclive-3.49.0-dist \
  /nix/store/c202wzp5vjryvr782zfrklj26mjnipyl-python3.13-flatten-dict-0.6.0 \
  /nix/store/83pjmjvm7x2jdn8nsvqdlm033qmjdp6m-python3.13-mmengine-0.10.7-dist \
  /nix/store/d8ss26ypfw7s0vswm6rp1cx51nwhh1m9-python3.14-dvc-3.67.1-dist \
  /nix/store/dmlijnljninf7fs45ll07cf784mg9125-python3.13-dvc-s3-3.3.0-dist \
  /nix/store/g5f6slbqpsrzzx0ls7lxpqwyrjyhjy1d-python3.13-mmengine-0.10.7 \
  /nix/store/kdvy5wn038kjx8631kas88rz5ys8qqna-python3.14-flatten-dict-0.6.0 \
  /nix/store/cny2b5cxkz2nc6q2iw8vpsrzwb492hbn-python3.14-dvc-s3-3.3.0 \
  /nix/store/ypq6sjby2939vmghd9h835vkispsm21y-python3.14-mmcv-2.2.0 \
  /nix/store/c187rvky7nf5q28kgc1ihf5simakfgl9-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/27xd7mv4zkbi6khvd7y1in76dknqml6k-python3.13-dvc-3.67.1 \
  /nix/store/8pwn9j2739abc7y53zp8gms6m3rpzwa4-python3.14-dvc-3.67.1-dist \
  /nix/store/gjr6jw6fyyq0qsjmhncy8lzqqmy939ma-python3.13-flatten-dict-0.6.0-dist \
  /nix/store/clm2h063h8d6mb2a1k43gl4ddah7b3hs-python3.14-dvc-3.67.1-dist \
  /nix/store/8ydrc9vaa363k2hjhb7ybz4g4h2mf6vq-python3.14-dvc-3.67.1 \
  /nix/store/nx18fzpxnfdxxaa0mcbzdmxgvxjp0r9r-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/4zlm1ahvlq1fws6m6l7xfx3svsj38j9z-python3.13-dvc-s3-3.3.0 \
  /nix/store/3a9fk5kpkw1qw7bvfh39wa2w1psa9yjh-python3.14-dvclive-3.49.0-dist \
  /nix/store/pvb79qm2f8jjx4mn1bkvrw3y1622a903-python3.14-mmengine-0.10.7 \
  /nix/store/w2mbl1k0hfm3nhqhnr1gz93jvs90ryva-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/zs5rpr36c8662z7ap7r9i2a8c9v9b08p-python3.14-dvclive-3.49.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4lav661vand010gwclab5m2sy27zmcy4-python3.14-dvc-render-1.0.2 \
  /nix/store/bbc77mxcdmcv8mk2wj9visr5dfg508ia-python3.13-dvc-3.67.1-dist \
  /nix/store/703kb8p9mrsn7py906ddjpy49sab7f2f-python3.14-dvclive-3.49.0 \
  /nix/store/9wawz5v6yll9031pv793j5rhhs0pk5nh-python3.13-dvc-s3-3.3.0-dist \
  /nix/store/6y5yys1pnir7lyzyg75sz27n67rvrc7w-python3.14-dvc-3.67.1 \
  /nix/store/65d1vplb7y0sf59cvypl2zqdxf3mgvyy-python3.14-mmengine-0.10.7-dist \
  /nix/store/z5qp2jw812cz7bb9z2nk9lycsynz3lbv-python3.13-dvclive-3.49.0-dist \
  /nix/store/8dbwbih9a3km9fq26ff92sgpls49naf2-python3.13-dvclive-3.49.0 \
  /nix/store/xdnb0jym6g6w82d0351d7yl1wrfi386w-python3.13-dvc-s3-3.3.0 \
  /nix/store/mwh08g5jragjvbq6zlggxyfmhk9g9gc6-python3.13-mmcv-2.2.0 \
  /nix/store/j2kf4ksl8gg90i742pbf3isk5fvdkjwb-python3.13-mmcv-2.2.0-dist \
  /nix/store/z1q69rh52n5kk3i84lsq3kg4p6kc28mq-python3.13-flatten-dict-0.6.0-dist \
  /nix/store/285i16icfi4wrv6fvm8h19xnwnysnmza-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/ajddqfh0bjbf28igwjd4bjcbl6bmzdp2-python3.13-mmengine-0.10.7 \
  /nix/store/sysxsml4g6c6zkvbr58ssx5kvv53x4hn-python3.14-mmcv-2.2.0-dist \
  /nix/store/d539a9h4yb2h7hksnxrpny0xw23f1267-python3.14-dvc-3.67.1-dist \
  /nix/store/lfg5lkygnz2b51gpljilzp688lijpyrw-python3.14-flatten-dict-0.6.0-dist \
  /nix/store/1smdkrjmwd9y5jhj18f7phrpvwglkag7-python3.13-mmengine-0.10.7-dist \
  /nix/store/myqi9pha47r62rdrgdffg2dxmc0fs24s-python3.14-mmengine-0.10.7 \
  /nix/store/11l7k1pmpiz5vv05izs5kvk5278flf1a-python3.14-dvc-render-1.0.2-dist \
  /nix/store/r69b265wvchp25gpr2aqs4aj675vpmcd-python3.14-dvc-s3-3.3.0-dist \
  /nix/store/xlxrbflrxdz6jxjam5i112gw99mqfbsq-python3.14-flatten-dict-0.6.0 \
  /nix/store/pb49nf6nkpszqimf5jc4nksqjnwqrg5g-python3.14-dvc-3.67.1 \
  /nix/store/7k837jcg5fal9vzw4yrsxsvsdbgcv5qb-python3.14-dvc-3.67.1-dist \
  /nix/store/a13ymm4zj23bx1bwv7m11dwg2cpzziwk-python3.13-dvc-3.67.1 \
  /nix/store/83s1mx8r0f0lv844vr6mc3k0c0q630m3-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/j70sb74dx17m6vz0wrc9bkzd8fsxqspz-python3.14-dvclive-3.49.0-dist \
  /nix/store/xap9gkdpylfg1yrv25crg05bb79qr989-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/hlg0c7h6vf8x25drbx67am1rgri47n26-python3.14-dvc-s3-3.3.0 \
  /nix/store/zjs58hanxxlhmzlyia8zn9ikh9pzf669-python3.13-flatten-dict-0.6.0 \
  /nix/store/8wkakbxfnx2jbr30xagp16f52qjwgysr-python3.13-dvc-render-1.0.2 \
  /nix/store/jhhabvih6lhngyrjfvnb73vh7r2qr060-python3.14-dvc-3.67.1-dist \
  /nix/store/ckh35fqawymz19270509qbwa8cvky90n-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/fxfzqvi88fcaqdz2hc9ljva7s00hfjlx-python3.13-dvc-render-1.0.2-dist \
  /nix/store/3kmmd3rf1yh637c1sjd9dxicb5z5dynf-python3.14-dvc-3.67.1 \
  /nix/store/x9cv3r8vk5p098nmlp6v9mv5b5vms51h-python3.14-mmcv-2.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0fjf76w6mzmpqih8aigfk5anf5afz2bp-python3.14-mmengine-0.10.7-dist \
  /nix/store/w09z4r4da2m56zvpdpwg0n1sns3pa69x-python3.13-dvc-render-1.0.2-dist \
  /nix/store/srq1gsz18m5bzkjgk5s6qhm21xc02nbp-python3.13-mmcv-2.2.0-dist \
  /nix/store/5cdjfg4kk1yzacn1f56p6grnbm65i5cp-python3.13-mmengine-0.10.7-dist \
  /nix/store/wgdg4b5m63i7aj0zv1vk93mdhnvahcdx-python3.13-mmengine-0.10.7 \
  /nix/store/qlx19yfsn0fjmq0lf7c4q177cr85l5gx-python3.13-flatten-dict-0.6.0-dist \
  /nix/store/ww901n4acps0pa7jls36lbnsc7blqn8j-python3.14-dvclive-3.49.0 \
  /nix/store/i90qmgrw55nrr424rknvsjdxrfbrhwj1-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/4bqlfx90frmdwzi6ybddk4fa93fnn0n2-python3.14-dvc-3.67.1-dist \
  /nix/store/nvnxv1akjlqrz8zar5h00qy07ws2yam1-python3.13-dvc-3.67.1-dist \
  /nix/store/57bxpmjr907fp2ndin7vpi036yh6swaw-python3.13-flatten-dict-0.6.0 \
  /nix/store/ph1nyrhq17gpvxdc489wdfyb3affzg6j-python3.14-flatten-dict-0.6.0-dist \
  /nix/store/4lh8c3n9igwfwfqikwvwlwhzlq4jw2p4-python3.13-mmcv-2.2.0 \
  /nix/store/pv30skjg6qlsrhqvp0f4x66jynfvkip6-python3.13-dvclive-3.49.0 \
  /nix/store/h2qrf4v0r3jnq74hql6dygl0yfgjf35h-python3.14-mmcv-2.2.0-dist \
  /nix/store/faj7z85mk1jihh2y7xsxl4hpxy8lsav8-python3.14-dvclive-3.49.0-dist \
  /nix/store/zd6lvi6lqk3awh1z5x69n00fcn3xlpjc-python3.13-dvc-render-1.0.2 \
  /nix/store/2llkmjdzkzgav217qvzbd1zhp1r0ifnd-python3.14-dvc-3.67.1-dist \
  /nix/store/xyj039i86xcgxlagkd0lwrshvq1zsi0a-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/f8q6za1gpi756xyvx3v8fjk9zg18ga8h-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/grs7kkza0zidbcc3pxzj78bf9lkc8xbr-python3.13-dvc-3.67.1 \
  /nix/store/5pcijnbphdvnkwrmc0ahb178zcay0bs7-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/zyxbc9k27w004z8frr7sdxxk34ggpnw8-python3.14-flatten-dict-0.6.0 \
  /nix/store/7lg9730qwqjxv4f7rn1fgj3q2cm5wi7d-python3.13-dvclive-3.49.0-dist \
  /nix/store/yi59lgv38y1fk0gpzsj2bi9vrg2z1kcg-python3.14-dvc-3.67.1 \
  /nix/store/2gpz5px9jh27fn9j912s0dffmdr1z6j3-python3.14-mmengine-0.10.7 \
  /nix/store/60770bkba3igpi24vp4byg8yqdr8j1ff-python3.13-dvc-s3-3.3.0-dist \
  /nix/store/g78gfpj8hz7hdzlc2fcx8g78fg361nmz-python3.14-dvc-s3-3.3.0 \
  /nix/store/n8nmp2vmp9qvd7jgzpb9jdi3s5mcr4b4-python3.14-dvc-3.67.1 \
  /nix/store/fark9ik75qyalg1wxvjly5fwy7ifcvzb-python3.14-dvc-s3-3.3.0-dist \
  /nix/store/8v06jbnnlwki1vz4vic189yq05v79j86-python3.14-dvc-render-1.0.2-dist \
  /nix/store/n2a9j2svhnvxnp6wialy9178sdzzaf7v-python3.14-dvc-3.67.1 \
  /nix/store/mzv02dmqizkvysnx6jas3bc6pbhlbyq5-python3.14-dvc-render-1.0.2 \
  /nix/store/fj7bx5lag581wwxqj4m7zhczdzpm9lqb-python3.13-dvc-s3-3.3.0 \
  /nix/store/hxlvl0rm81lm337wfrvp7cvgl9bwy9vb-python3.14-dvc-3.67.1-dist \
  /nix/store/hsvnx59qhbslqxkal72wxg3pavq1lbb4-python3.14-mmcv-2.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- dvc
- python313Packages.dvc
- python313Packages.dvc-render
- python313Packages.dvc-s3
- python313Packages.dvclive
- python313Packages.flatten-dict
- dvc-with-remotes
- python313Packages.dvc-hdfs
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-render
- python314Packages.dvc-s3
- python314Packages.dvclive
- python314Packages.flatten-dict
- python314Packages.mmcv
- python314Packages.mmengine
- python313Packages.mmcv
- python313Packages.mmengine

---
### `aarch64-linux`

  :white_check_mark: 18 packages built:

- dvc
- dvc-with-remotes
- python313Packages.dvc
- python313Packages.dvc-s3
- python313Packages.dvclive
- python313Packages.flatten-dict
- python313Packages.dvc-render
- python313Packages.dvc-hdfs
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-render
- python314Packages.dvc-s3
- python314Packages.dvclive
- python314Packages.flatten-dict
- python314Packages.mmcv
- python314Packages.mmengine
- python313Packages.mmcv
- python313Packages.mmengine

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 18 packages built:

- dvc
- dvc-with-remotes
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvc-render
- python313Packages.dvc-s3
- python313Packages.dvclive
- python313Packages.flatten-dict
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-render
- python314Packages.dvc-s3
- python314Packages.dvclive
- python314Packages.flatten-dict
- python314Packages.mmcv
- python314Packages.mmengine
