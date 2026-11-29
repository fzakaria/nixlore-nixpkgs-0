From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.alibabacloud-gateway-pop: 0.1.6 -> 0.1.7
Date: Sun, 29 Nov 2026 23:54:45 +0000
Message-ID: <595259.c7264820309@nixpkgs.nixlore.dev>
In-Reply-To: <595259@nixpkgs.nixlore.dev>
References: <595259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595259#issuecomment-7264820309
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595259`
Commit: [`4d6c5802e500bc7d2f04c1a489bddaf0790a4f26`](https://github.com/NixOS/nixpkgs/commit/4d6c5802e500bc7d2f04c1a489bddaf0790a4f26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d6c5802e500bc7d2f04c1a489bddaf0790a4f26..pull/595259/head))
Merge: [`5bbe3ef5875aaa143f943087d16471105813ced3`](https://github.com/NixOS/nixpkgs/commit/5bbe3ef5875aaa143f943087d16471105813ced3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46324360646/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qb8kyypapcpnvkflvwzh914bb7qdw382-python3.13-alibabacloud-gateway-pop-0.1.7 \
  /nix/store/liqd33g4fb23w04wrpgszb6zal3a390f-python3.14-alibabacloud-ecs20140526-7.12.0 \
  /nix/store/c75mcqk0p22ziyqwx5gvb2k2qbravzcs-python3.14-alibabacloud-rds20140815-16.2.0 \
  /nix/store/fkhp0zljkwzdv89psjzpmn2k7x5fy6s9-python3.14-alibabacloud-gateway-pop-0.1.7-dist \
  /nix/store/idskhdbrfxmlkkxh2irz1d629ca9hrw6-python3.14-alibabacloud-vpc20160428-7.4.0 \
  /nix/store/j1zzx4pkx6ggkx8pfq2gli9yianh781m-python3.13-alibabacloud-sas20181203-12.0.0-dist \
  /nix/store/zzxmb0a0ck01mrff9p93bjjz7cginybz-python3.13-alibabacloud-gateway-pop-0.1.7-dist \
  /nix/store/f1ifa6w5kkm2b58j5m5z8gc7aqzzji8c-prowler-5.52.0-dist \
  /nix/store/7prmwi0c18bwxdx1jphdd2x032wq9br4-python3.13-alibabacloud-rds20140815-16.2.0 \
  /nix/store/x4n26az7ibxfr9b5h7yb070bkfycrkpr-prowler-5.52.0 \
  /nix/store/814kd8g36sr4x6jg0dg2askqayh0bpw1-python3.13-alibabacloud-cs20151215-7.4.1-dist \
  /nix/store/lywlwiys4hgb3j5zi5b5qjhvacr7h48j-python3.13-alibabacloud-vpc20160428-7.4.0 \
  /nix/store/g107g36s3rnrfgj470x8hkrkhglybzql-python3.14-alibabacloud-cs20151215-7.4.1 \
  /nix/store/a1x3h2bm2aw0kli22a79x63khlg33awi-python3.14-alibabacloud-rds20140815-16.2.0-dist \
  /nix/store/hpyxm3d9bvcn1829bzabcd3ba25kmyxa-python3.14-alibabacloud-vpc20160428-7.4.0-dist \
  /nix/store/s5ddmhdclyh3gi4w705nfmr4dxqlykmz-python3.13-alibabacloud-vpc20160428-7.4.0-dist \
  /nix/store/3dv0is9g5a5zdaq2sb7b1avjgvhvsx2l-python3.13-alibabacloud-ecs20140526-7.12.0 \
  /nix/store/zykh2wq05naz0vhdvnmgfmvllld613ib-python3.13-alibabacloud-cs20151215-7.4.1 \
  /nix/store/n4niinh1h7jw2h47j869l87rrr59i58d-python3.13-alibabacloud-sas20181203-12.0.0 \
  /nix/store/aksnp451rsnlnmwvvpwhx61ngxxk71v8-python3.14-alibabacloud-sas20181203-12.0.0 \
  /nix/store/km8976cjm27820silpxg2qjc1a47ijhw-python3.14-alibabacloud-gateway-pop-0.1.7 \
  /nix/store/pf56cjh2qkq0l14d9n4b32ad5m5lvjz2-python3.14-alibabacloud-sas20181203-12.0.0-dist \
  /nix/store/qycczw57ym48jj6l1s4dzq1js36ikp5a-python3.14-alibabacloud-ecs20140526-7.12.0-dist \
  /nix/store/apbbafw1340yl4wxjvv53qx70sv7pi1q-python3.13-alibabacloud-ecs20140526-7.12.0-dist \
  /nix/store/7n9n8pikccdm4m5bvzak4rhjynaf3kw5-python3.14-alibabacloud-cs20151215-7.4.1-dist \
  /nix/store/a5fbav7n3by0wws8y3wbsg3svzrvwbb3-python3.13-alibabacloud-rds20140815-16.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/05d7lymgkvnkrj2i105gnkvx9qdxci0h-python3.13-alibabacloud-cs20151215-7.4.1-dist \
  /nix/store/rclsm66g5scn78i4wy3dp37bjl86s9nh-python3.13-alibabacloud-gateway-pop-0.1.7-dist \
  /nix/store/mk5vbcxwjlhsj0h0bvbd3gikq81l4fqa-python3.14-alibabacloud-rds20140815-16.2.0-dist \
  /nix/store/lbx9dpnh1532g8yf593836b6vc7bx687-python3.13-alibabacloud-rds20140815-16.2.0 \
  /nix/store/b4rskp2r3yw297lsbmn44c7h2abn11j0-python3.14-alibabacloud-sas20181203-12.0.0-dist \
  /nix/store/n77qgm3g8387hpq6bl4avhcb7x2as2ql-python3.14-alibabacloud-ecs20140526-7.12.0-dist \
  /nix/store/515wp43xih73a6cwxgxm2k9z883p5s5w-python3.14-alibabacloud-sas20181203-12.0.0 \
  /nix/store/9wb3r4kvrib7a7hn7zlqisb8czkagrfz-python3.13-alibabacloud-rds20140815-16.2.0-dist \
  /nix/store/d5f62f2syjlqqrn4wlxd5hrv1zixgjfp-python3.14-alibabacloud-vpc20160428-7.4.0 \
  /nix/store/v4j0g9x7di5dldgrf3msjvk1qncq69vr-python3.13-alibabacloud-cs20151215-7.4.1 \
  /nix/store/hrcz3rzg1wrcj7dd1nxkqllylqsxlc18-python3.13-alibabacloud-ecs20140526-7.12.0-dist \
  /nix/store/bh48xv033v2ab2p03figrlixci89kbsm-python3.13-alibabacloud-sas20181203-12.0.0 \
  /nix/store/ajldg49wmb2hc6wi8mca0n38np29ma7v-prowler-5.52.0 \
  /nix/store/0w9q82cz9v6ychf124jbzf4gdxbg1y4v-python3.14-alibabacloud-gateway-pop-0.1.7-dist \
  /nix/store/l2q517xwcrzblw4qs1cqfk2vmmad0am5-python3.14-alibabacloud-rds20140815-16.2.0 \
  /nix/store/64272ymlcf5nlm5254gy5111zfx2yxlc-python3.14-alibabacloud-vpc20160428-7.4.0-dist \
  /nix/store/6cijghyc4sg3w7rhgmdjkfvnvycjk9vv-python3.14-alibabacloud-cs20151215-7.4.1-dist \
  /nix/store/0w4glsy4bl4xr9c677b6s5rdnfbbnyg0-python3.14-alibabacloud-gateway-pop-0.1.7 \
  /nix/store/yp1zv4sdk1b0yjfyyv0glxg35dngrvf9-python3.14-alibabacloud-cs20151215-7.4.1 \
  /nix/store/y4gp7c40w7shv1xvqpacdciwi07x3b2q-python3.13-alibabacloud-sas20181203-12.0.0-dist \
  /nix/store/dkl9c3mc9kd1xn3jxjr1fnx0svw1c8fa-python3.14-alibabacloud-ecs20140526-7.12.0 \
  /nix/store/kk30mdi7kl48sjmx0lv2nil6xqby3bd0-python3.13-alibabacloud-vpc20160428-7.4.0-dist \
  /nix/store/kr3wpq10r1wnxbs4rsfjp0047yf6arzz-python3.13-alibabacloud-vpc20160428-7.4.0 \
  /nix/store/q1zna8q8dsrlhsdfykc4wyj2pag3r2r8-python3.13-alibabacloud-ecs20140526-7.12.0 \
  /nix/store/gvwf0z5pd455vpnbga74yw153w9chwp5-python3.13-alibabacloud-gateway-pop-0.1.7 \
  /nix/store/1afcj9rmpc0h4b6q6x64nlrn5pvw355z-prowler-5.52.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qngfc1jgjb25adwzdyzjnhmjlscs95cq-python3.14-alibabacloud-rds20140815-16.2.0-dist \
  /nix/store/dl5zsf1li1nw3vfr4vzxp5n39cz4400y-python3.14-alibabacloud-gateway-pop-0.1.7-dist \
  /nix/store/i574grsczyq4c6xbz6miq02vxhx3yj2f-python3.14-alibabacloud-cs20151215-7.4.1-dist \
  /nix/store/n0ggmq5ffaa6wf4swx55b7sqd3qb48n6-python3.14-alibabacloud-vpc20160428-7.4.0-dist \
  /nix/store/64xblgyryya6n213b1cnjkm19mjsmbgj-python3.13-alibabacloud-cs20151215-7.4.1-dist \
  /nix/store/rphzd1dk6b5zyz9nd0grvazkqw3dcbx9-python3.14-alibabacloud-cs20151215-7.4.1 \
  /nix/store/g9yak65yjcgnkkxgbhnn9wkvjmvzqlhw-python3.13-alibabacloud-vpc20160428-7.4.0 \
  /nix/store/wc1y3i6jnnnzmk1sd0vljr2lpgj9d7m9-python3.14-alibabacloud-ecs20140526-7.12.0 \
  /nix/store/7jr1q4ycfbmxq9iwkhgj4jgapn1s3hrx-python3.14-alibabacloud-ecs20140526-7.12.0-dist \
  /nix/store/hfkbfahhigmm4v7x3hh0a1a1pyk1xw52-python3.13-alibabacloud-ecs20140526-7.12.0 \
  /nix/store/mwx8c1l006gvcjcq3fzxy36697zw22q6-prowler-5.52.0-dist \
  /nix/store/wln93b54w06h11a02a9nwr8is0a426mm-python3.14-alibabacloud-vpc20160428-7.4.0 \
  /nix/store/qkm5iqll809425vf3jnwq5dw0hbs8lvg-python3.14-alibabacloud-sas20181203-12.0.0-dist \
  /nix/store/r0yddxqsxq4j0h43whm3fnnnd8xxzl36-prowler-5.52.0 \
  /nix/store/g2dd7x115y6xp2gmzdxhnskqa0mwn8x7-python3.13-alibabacloud-cs20151215-7.4.1 \
  /nix/store/ym6nsv6dz51xr7fd6468k4gcjcmh0l79-python3.14-alibabacloud-sas20181203-12.0.0 \
  /nix/store/kkr2xssm2jh5hqqbx8apjmidvnv4yjii-python3.14-alibabacloud-gateway-pop-0.1.7 \
  /nix/store/43mr3b92q66mji3a8yw7bxssqgnjn4li-python3.14-alibabacloud-rds20140815-16.2.0 \
  /nix/store/4ds70299l7v3r3zylzczcjwwb9rm0gcs-python3.13-alibabacloud-ecs20140526-7.12.0-dist \
  /nix/store/xy41a4fn9dj4sjqf2avg3a9hk7zjj4sp-python3.13-alibabacloud-sas20181203-12.0.0-dist \
  /nix/store/nxljvji7hqrwdp5sclp93h8vbj3vlx61-python3.13-alibabacloud-rds20140815-16.2.0 \
  /nix/store/h9pglbkhwq03w7xndmzq0g8r8rgqam95-python3.13-alibabacloud-vpc20160428-7.4.0-dist \
  /nix/store/j7yx6pcd40s6f4fvrrjyg1j5mddp3d4s-python3.13-alibabacloud-gateway-pop-0.1.7-dist \
  /nix/store/gs5rjnjb1996j4069hr4f4whalz5n894-python3.13-alibabacloud-gateway-pop-0.1.7 \
  /nix/store/l80fjnrlhdl82v7bm7yhlwzcclbhqalm-python3.13-alibabacloud-rds20140815-16.2.0-dist \
  /nix/store/k8qdr9awx15pfjc15q00wsmb52fc1frd-python3.13-alibabacloud-sas20181203-12.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- python313Packages.alibabacloud-ecs20140526
- python313Packages.alibabacloud-gateway-pop
- python313Packages.alibabacloud-rds20140815
- python313Packages.alibabacloud-sas20181203
- python313Packages.alibabacloud-vpc20160428
- python313Packages.alibabacloud-cs20151215
- python314Packages.alibabacloud-cs20151215
- python314Packages.alibabacloud-gateway-pop
- python314Packages.alibabacloud-rds20140815
- python314Packages.alibabacloud-sas20181203
- python314Packages.alibabacloud-vpc20160428
- python314Packages.alibabacloud-ecs20140526
- prowler

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- python313Packages.alibabacloud-cs20151215
- python313Packages.alibabacloud-gateway-pop
- python313Packages.alibabacloud-rds20140815
- python313Packages.alibabacloud-sas20181203
- python313Packages.alibabacloud-vpc20160428
- python313Packages.alibabacloud-ecs20140526
- python314Packages.alibabacloud-ecs20140526
- python314Packages.alibabacloud-gateway-pop
- python314Packages.alibabacloud-rds20140815
- python314Packages.alibabacloud-sas20181203
- python314Packages.alibabacloud-vpc20160428
- python314Packages.alibabacloud-cs20151215
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 13 packages built:

- prowler
- python313Packages.alibabacloud-cs20151215
- python313Packages.alibabacloud-ecs20140526
- python313Packages.alibabacloud-gateway-pop
- python313Packages.alibabacloud-rds20140815
- python313Packages.alibabacloud-sas20181203
- python313Packages.alibabacloud-vpc20160428
- python314Packages.alibabacloud-cs20151215
- python314Packages.alibabacloud-ecs20140526
- python314Packages.alibabacloud-gateway-pop
- python314Packages.alibabacloud-rds20140815
- python314Packages.alibabacloud-sas20181203
- python314Packages.alibabacloud-vpc20160428
