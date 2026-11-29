From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imagecodecs: 2026.10.10 -> 2026.11.11
Date: Sun, 29 Nov 2026 07:11:11 +0000
Message-ID: <594811.c7252315137@nixpkgs.nixlore.dev>
In-Reply-To: <594811@nixpkgs.nixlore.dev>
References: <594811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594811#issuecomment-7252315137
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594811`
Commit: [`9ffd68ccef9460fce6f3ade12e7f1e982055c492`](https://github.com/NixOS/nixpkgs/commit/9ffd68ccef9460fce6f3ade12e7f1e982055c492) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ffd68ccef9460fce6f3ade12e7f1e982055c492..pull/594811/head))
Merge: [`9b255ac2a0ca1e26c0a52eb1437438d10599b31e`](https://github.com/NixOS/nixpkgs/commit/9b255ac2a0ca1e26c0a52eb1437438d10599b31e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46234509597/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z7m190f2wxc6z3arxpgdxgjlrg18mdiv-python3.13-sigima-1.4.1-dist \
  /nix/store/ki90p4rd757ym9bxlbwgk0fgvnpy6djd-python3.14-imagecodecs-2026.11.11 \
  /nix/store/z2ks7m3729r8qbrijrzfs8kbzm6zz9d5-python3.13-odc-stac-0.5.3-dist \
  /nix/store/iv3n8gkr3sz60rjm26qjskr9c9fy49gs-python3.14-sigimax-1.1.1-dist \
  /nix/store/i5qnhbcv41v19hgfhxfvh73wxx9yyr83-python3.14-swcgeom-0.21.6 \
  /nix/store/927hwypxxsgg6mhg7m2vvvvfwk30r0vg-python3.14-datalab-platform-1.4.1-dist \
  /nix/store/8cnh6161khl962l8309q2r0g1dpr6msq-python3.13-odc-stac-0.5.3 \
  /nix/store/i02kn9rv8znay6kcls273ks0vhrsr6pa-python3.14-sigimax-1.1.1 \
  /nix/store/kj0jdzk7mgaqpvfmzhcy3fivqmbc4c9d-python3.14-datalab-platform-1.4.1 \
  /nix/store/1j8l96kwh8lnii9nnzk0fsji78h8myyv-python3.13-swcgeom-0.21.6 \
  /nix/store/2q776y2n8ij4mn42ng7k7ni549hykmwz-python3.13-odc-loader-0.6.5-dist \
  /nix/store/7h58v90r36h8jfssgwl3rakfbsjcsxw5-python3.14-odc-loader-0.6.5-dist \
  /nix/store/490sxpzfm1cgjy5hjb8hwf51k4l1hcwh-python3.13-odc-geo-0.5.3-dist \
  /nix/store/zakf43plxkl829gg4iq944m34x100bb3-python3.13-datalab-platform-1.4.1-dist \
  /nix/store/az2iapadxzdhsplabxkj7z4d92wyk5m9-python3.14-odc-stac-0.5.3-dist \
  /nix/store/dl5qhkb8p6w29aqx99m4mkdjqi3kis8b-python3.13-odc-geo-0.5.3 \
  /nix/store/34s4n93xakdg70yaw1qr3j52rkb0ysdx-python3.14-odc-stac-0.5.3 \
  /nix/store/2wwy2m86skyq0wq576hmc08aazmhxll4-python3.13-sigimax-1.1.1 \
  /nix/store/cv6jnax0w8004x2jnb1npi3w0cingmdj-python3.14-odc-geo-0.5.3-dist \
  /nix/store/3l1by80hya87hrnhf9jw2awks4f9c9v6-python3.13-sigima-1.4.1 \
  /nix/store/yfw6cal14yxva721vv6nhynvbiafmix7-python3.13-datalab-platform-1.4.1 \
  /nix/store/0w44hh9vg9hi4x1rla3x8yvk0ms5nwh4-python3.14-sigima-1.4.1-dist \
  /nix/store/ipr24rw2p4hlzxj9b86j0515h43kiwdf-python3.14-sigima-1.4.1 \
  /nix/store/959jg77k735aa71q3p6dh1ibc9mz6gms-python3.14-odc-geo-0.5.3 \
  /nix/store/rbi7yq1iamyw49s4dlz9zqazlba8c4x3-python3.13-odc-loader-0.6.5 \
  /nix/store/3jggdi7zdj0f07djkym1vzxva0505cxz-python3.13-sigimax-1.1.1-dist \
  /nix/store/5z8a84miiyl78za9fxirfykilgj07n9m-python3.14-imagecodecs-2026.11.11-dist \
  /nix/store/4lsbpsnj5k1xcxwvv01j1xxyfhzdbzrj-python3.14-datalab-platform-1.4.1-dist \
  /nix/store/9ra7rah3ffwcyfql5v50zqh4ngm93kkn-python3.14-swcgeom-0.21.6-dist \
  /nix/store/l4hy1g49fw393qrjir9yfpmghy1d0z0s-python3.14-datalab-platform-1.4.1 \
  /nix/store/jp0fa6x84z4zkn6b7rr4xcyh93xr1gba-python3.13-swcgeom-0.21.6-dist \
  /nix/store/vgc77w5sijcqwczcng3fal9fjhh3dwf4-python3.14-odc-loader-0.6.5 \
  /nix/store/drxcgqk9fi5zwm1vbc7djhinxh69jqz4-python3.13-imagecodecs-2026.11.11-dist \
  /nix/store/sp43pjj8bxa7ck5zc571938wlywldwcg-python3.13-imagecodecs-2026.11.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/10700a4wcb73xjh6y7i6vw8fcl3mmx1v-python3.13-sigimax-1.1.1 \
  /nix/store/ayrdsvi2r91jqq2nahii60vzi4qf70i2-python3.14-odc-stac-0.5.3-dist \
  /nix/store/yn9hnwmvwgl7zirrrx10gw0i81dd5pik-python3.14-datalab-platform-1.4.1 \
  /nix/store/fs6agcinrvqzr8mqc2b2gbvwy5fjla04-python3.13-imagecodecs-2026.11.11 \
  /nix/store/56la73dbkav7z3cax9wgqnpxkq1q1c10-python3.14-odc-loader-0.6.5-dist \
  /nix/store/bayvcv4i362d0dvga8bavc4mb4vsackn-python3.14-imagecodecs-2026.11.11 \
  /nix/store/0ra1xzswfc02js88pg1hqysz1apd2qj3-python3.13-swcgeom-0.21.6-dist \
  /nix/store/9x7cd9ljcrp48l1x3x1s00hcx15lj7x1-python3.14-sigimax-1.1.1 \
  /nix/store/imf5h8f2sqbv3g6gs2mr4g98sphy666n-python3.13-imagecodecs-2026.11.11-dist \
  /nix/store/i4v64xxmj0nqp03a31z4s6cb0a23hk6j-python3.13-sigimax-1.1.1-dist \
  /nix/store/6c4np75ycp76xqzj65rjjmkc2hzz0v2c-python3.14-sigima-1.4.1-dist \
  /nix/store/01yvjf6ip3z99fjqb9f5k1c0x9nih5ly-python3.14-odc-loader-0.6.5 \
  /nix/store/s52hin9j91rsmxarwvfz222hragaizqw-python3.14-datalab-platform-1.4.1-dist \
  /nix/store/wh08ayrqhicdxka56v1a5vbcwqb3ksi0-python3.13-datalab-platform-1.4.1-dist \
  /nix/store/h0fv57bcrb5wvbpka8x8yk1p54232jrq-python3.14-odc-geo-0.5.3 \
  /nix/store/qm5fxxwjg66fls20zcnnk63zhc1y1yc8-python3.14-datalab-platform-1.4.1-dist \
  /nix/store/jja3b7nyyyszwxwi87j05s9wclfh9ba4-python3.13-datalab-platform-1.4.1 \
  /nix/store/g2n67iiid2wwdxqb7hh1qp05ska74zh2-python3.14-imagecodecs-2026.11.11-dist \
  /nix/store/mxraczw23g6s05bbcylc6lr8flbdmqdb-python3.13-odc-loader-0.6.5-dist \
  /nix/store/awln97z8pzr6hs5n1rhwmxhcz99kwl37-python3.14-datalab-platform-1.4.1 \
  /nix/store/mkmrm9ss1ii81psr3hdgl74z1ak23wrq-python3.13-swcgeom-0.21.6 \
  /nix/store/937md8ym333aq5if0rvy5vnbdjwncir1-python3.13-odc-geo-0.5.3-dist \
  /nix/store/gacdn24scfiyf1phm6da9hfs5ki1kyyr-python3.13-odc-geo-0.5.3 \
  /nix/store/z5jg07f10sninms6h0dcgbinwppnk408-python3.13-odc-stac-0.5.3 \
  /nix/store/l4z87hys5mkaqigsff10wwh09nhagx23-python3.13-odc-loader-0.6.5 \
  /nix/store/sq3fz5vdxjcpkfg66nrfla7ifxa80g7c-python3.14-odc-geo-0.5.3-dist \
  /nix/store/0dh4rxk269hcdwhrq2jylmi3m2957247-python3.14-odc-stac-0.5.3 \
  /nix/store/4wz0m26zvngsmfgv1xjwp57mjvrjib64-python3.13-sigima-1.4.1 \
  /nix/store/kswv9g3n33mdx5zk27a4s55c1l8znfwp-python3.13-odc-stac-0.5.3-dist \
  /nix/store/zls54kbrnszc91sr6kjy3rf28kv79yha-python3.13-sigima-1.4.1-dist \
  /nix/store/ymyf1m0qhnn8d4iimdyl8xszqswiz78m-python3.14-swcgeom-0.21.6-dist \
  /nix/store/qbnihq92q8hr51k0rvww2mql0da050wp-python3.14-sigimax-1.1.1-dist \
  /nix/store/j79nap34gk7v4h5ig2v8k8b53ln9vcx1-python3.14-swcgeom-0.21.6 \
  /nix/store/pkfslxilx7a2ba3vwfakz8zyxg3gamif-python3.14-sigima-1.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pkilagmsc6r37ivz5csabqrbd07zw8ws-python3.14-swcgeom-0.21.6 \
  /nix/store/jlszpbc69ngswvc5rnl0n7x15dmx6g86-python3.14-imagecodecs-2026.11.11-dist \
  /nix/store/ryhc40q0r343vdfjms14h35c65shbn22-python3.14-sigima-1.4.1-dist \
  /nix/store/n8ran71jxv6ilxv3pxf3gw26b3vsjdwl-python3.13-odc-geo-0.5.3 \
  /nix/store/k5kxli56s5m49ivx491abh8alr608ll8-python3.14-odc-geo-0.5.3-dist \
  /nix/store/d23njgvr7ng1c83qxliqai2xqf762kzs-python3.13-swcgeom-0.21.6 \
  /nix/store/9bhlnkkw6qhwirnra1m893hcxrk3z73i-python3.13-imagecodecs-2026.11.11-dist \
  /nix/store/sc9rn1djp40bxgld5sn4jwsnzh9abfg3-python3.14-odc-loader-0.6.5 \
  /nix/store/0kikcaahl7fn9kcw9cdrsgdfz2msw545-python3.13-sigima-1.4.1 \
  /nix/store/d4wd5llr5fw9q2jn3dyxpkpmpf06z4kd-python3.14-odc-stac-0.5.3 \
  /nix/store/g41fv9fzc2pq877ha1mxsmqd26kmg5sa-python3.13-odc-loader-0.6.5-dist \
  /nix/store/dlla7bz90h1wvjsgzqx1svfh4ibqi1mn-python3.14-swcgeom-0.21.6-dist \
  /nix/store/gh4ddzd4j5knnbdiabq5cjj7fqyx6fvm-python3.14-odc-geo-0.5.3 \
  /nix/store/mgdwfhd3w54p4270bn71v73dl8263ziz-python3.13-sigima-1.4.1-dist \
  /nix/store/8mq52zzzlgvl4q53zzisivbnzwlphnp5-python3.14-sigima-1.4.1 \
  /nix/store/mlpnr53bix91jyxhyipjs0539rpd35xg-python3.13-odc-stac-0.5.3-dist \
  /nix/store/vlqf8bnygfixk51n0wl24wj6s99627s2-python3.14-imagecodecs-2026.11.11 \
  /nix/store/319kal96n87p0g9zzppx6f879a49mm3w-python3.14-odc-stac-0.5.3-dist \
  /nix/store/icp5cxjr1n4zqwi1k4y7zdl5jc329vs0-python3.14-odc-loader-0.6.5-dist \
  /nix/store/bz0wg7645v4949mpvmai1qjypdx3pv1s-python3.13-swcgeom-0.21.6-dist \
  /nix/store/cwk9shsppkd0ajhfc5g76ix00bnh84wy-python3.13-odc-geo-0.5.3-dist \
  /nix/store/4a9sfq3aj8kk2b47mmmx8zv037y5vni3-python3.13-odc-loader-0.6.5 \
  /nix/store/111s1i88g97xf1wv6dfrwms1rwlbwcch-python3.13-odc-stac-0.5.3 \
  /nix/store/kclwv2z3sx72dkk7qqzivccd7v5b122s-python3.13-imagecodecs-2026.11.11
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.ngff-zarr
- python313Packages.multiscale-spatial-image
- python314Packages.ngff-zarr
- python314Packages.multiscale-spatial-image

  :white_check_mark: 17 packages built:

- python313Packages.imagecodecs
- python313Packages.datalab-platform
- datalab
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.sigimax
- python313Packages.odc-stac
- python313Packages.sigima
- python314Packages.imagecodecs
- python313Packages.swcgeom
- python314Packages.datalab-platform
- python314Packages.odc-geo
- python314Packages.sigima
- python314Packages.sigimax
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.swcgeom

---
### `aarch64-linux`

  :white_check_mark: 17 packages built:

- python313Packages.imagecodecs
- python313Packages.datalab-platform
- datalab
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.sigimax
- python313Packages.swcgeom
- python314Packages.datalab-platform
- python314Packages.imagecodecs
- python313Packages.sigima
- python313Packages.odc-stac
- python314Packages.odc-geo
- python314Packages.sigima
- python314Packages.sigimax
- python314Packages.odc-loader
- python314Packages.swcgeom
- python314Packages.odc-stac

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- datalab
- python313Packages.datalab-platform
- python313Packages.sigimax
- python314Packages.datalab-platform
- python314Packages.sigimax

  :white_check_mark: 12 packages built:

- python313Packages.imagecodecs
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.sigima
- python313Packages.swcgeom
- python314Packages.imagecodecs
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.sigima
- python314Packages.swcgeom
