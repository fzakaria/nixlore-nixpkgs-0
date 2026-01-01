From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dep-scan: 6.0.0b5 -> 6.0.0
Date: Thu, 01 Jan 2026 00:06:53 +0000
Message-ID: <475740.c3703077911@nixpkgs.nixlore.dev>
In-Reply-To: <475740@nixpkgs.nixlore.dev>
References: <475740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475740#issuecomment-3703077911
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475740`
Commit: [`94d3b15a019de4d7ff0cec2406690cbe24822d19`](https://github.com/NixOS/nixpkgs/commit/94d3b15a019de4d7ff0cec2406690cbe24822d19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94d3b15a019de4d7ff0cec2406690cbe24822d19..pull/475740/head))
Merge: [`446c701c03ea2ef6a50016d4a8bac4929a7a60a9`](https://github.com/NixOS/nixpkgs/commit/446c701c03ea2ef6a50016d4a8bac4929a7a60a9)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20629257388

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475740-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wwxkhvhcyc4n7203fdfglsn3x8lm0hxy-dep-scan-6.0.0 \
  /nix/store/x9w5fvli1pzd9y3xk10hcryfr6w92g0w-dep-scan-6.0.0-dist \
  /nix/store/d8zfkcllhqwsxib1c85pzyd2x95vmqpm-python3.13-appthreat-vulnerability-db-6.5.1 \
  /nix/store/hfsgkkyywd2dff4maihgzr8zfbrdzzyb-python3.13-appthreat-vulnerability-db-6.5.1-dist \
  /nix/store/ngycy146jlfc26nmffdanczxshhfkbyh-python3.13-ds-analysis-lib-6.0.0 \
  /nix/store/0xkl3m6c0m7d4kfpkspgjcrnkzs14dx7-python3.13-ds-analysis-lib-6.0.0-dist \
  /nix/store/yr03zhvl4yb4gn3j4n741n65z7xdska6-python3.13-ds-reporting-lib-6.0.0 \
  /nix/store/ha9h7jd34rrhr4zhki4kz27m8fif8ppd-python3.13-ds-reporting-lib-6.0.0-dist \
  /nix/store/dzi4j5d58c8wdrwnnkf75ls2bh3nc195-python3.13-ds-server-lib-6.0.0 \
  /nix/store/3v5hg1zjmdirad0n68pbbmarhnhxava3-python3.13-ds-server-lib-6.0.0-dist \
  /nix/store/1hjpvw5bpiyvbnd4q8dxygfj1idi3xl3-python3.13-ds-xbom-lib-6.0.0 \
  /nix/store/c5ii60rslb8vycyp729agjsqhvk309a9-python3.13-ds-xbom-lib-6.0.0-dist \
  /nix/store/vwsyv47yf0sb94d375h8j3zxdksh7cfi-python3.14-appthreat-vulnerability-db-6.5.1 \
  /nix/store/rmqsaz726d09i0g41jrhpxygkyr0r9ik-python3.14-appthreat-vulnerability-db-6.5.1-dist \
  /nix/store/hafa07b7c6n3b9y6brwlr8mp1km0v41v-python3.14-ds-analysis-lib-6.0.0 \
  /nix/store/7596bsvhm1vv70vfskr31rwk6708gznf-python3.14-ds-analysis-lib-6.0.0-dist \
  /nix/store/1naf917j37yjqk95xsnjp48mazki3dgd-python3.14-ds-reporting-lib-6.0.0 \
  /nix/store/phwcf5v4w3g1ihm77r6xn8lpi0kpfx26-python3.14-ds-reporting-lib-6.0.0-dist \
  /nix/store/r66wgyhccmp03yfa2qqs9svkxg3nrba9-python3.14-ds-server-lib-6.0.0 \
  /nix/store/mi4xws3lszggq3dirpqw6ga7rpafmbds-python3.14-ds-server-lib-6.0.0-dist \
  /nix/store/hcfjh6x7wsp9r6gfs5hgg6y015329233-python3.14-ds-xbom-lib-6.0.0 \
  /nix/store/b8p6glb0010rcq7f6zw8cma7l9qj92zh-python3.14-ds-xbom-lib-6.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475740-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/hyzhzpaa4fj7gd99mrjwbff5avx7m213-dep-scan-6.0.0 \
  /nix/store/hff2cia2wh23avca28p9kxh75h4qrv01-dep-scan-6.0.0-dist \
  /nix/store/c5kbkvpp6jchhmpa9ll1l1qw58cnr22w-python3.13-appthreat-vulnerability-db-6.5.1 \
  /nix/store/64ayn21vk8pjsy4iqz3hf3z27v0qzg56-python3.13-appthreat-vulnerability-db-6.5.1-dist \
  /nix/store/pcis200l49vwiv3hpfy7cxrfivh2r0rn-python3.13-ds-analysis-lib-6.0.0 \
  /nix/store/h8cl2g44bbx6zz4srdvwcryv0m6pv5dh-python3.13-ds-analysis-lib-6.0.0-dist \
  /nix/store/xxh693yc41dl25hpyar3b3zjszddjsxw-python3.13-ds-reporting-lib-6.0.0 \
  /nix/store/j347hwfwbclzscmawfch6701hx2ly4xr-python3.13-ds-reporting-lib-6.0.0-dist \
  /nix/store/1qi1na0b1bpmasrgvhiy4q8jcwznrnpa-python3.13-ds-server-lib-6.0.0 \
  /nix/store/1xisvp1x7hfmnrh078xshdlj81lhksy0-python3.13-ds-server-lib-6.0.0-dist \
  /nix/store/ijxmm0czf3r7hic5gg1d5bhv7c787ykl-python3.13-ds-xbom-lib-6.0.0 \
  /nix/store/fk9gqk0fpvzi2a310m0bcr3z08vhqwxj-python3.13-ds-xbom-lib-6.0.0-dist \
  /nix/store/pizlazp4gxa3xqfphwdkdm6k6hc4m840-python3.14-appthreat-vulnerability-db-6.5.1 \
  /nix/store/nb7r9v6b49d5j0q67d50vz2rqpdqc0g1-python3.14-appthreat-vulnerability-db-6.5.1-dist \
  /nix/store/smcpz9hs01vdpgwxx0v8ap95p35qliny-python3.14-ds-analysis-lib-6.0.0 \
  /nix/store/kylg0s484f8wvqf07dmssixawf9rdnkc-python3.14-ds-analysis-lib-6.0.0-dist \
  /nix/store/yqnvb5yadar768c2s26pchxyz5qsybra-python3.14-ds-reporting-lib-6.0.0 \
  /nix/store/3665h3yby8pfbzhym92qrf7cfjdf0s3y-python3.14-ds-reporting-lib-6.0.0-dist \
  /nix/store/w5lzw3434wb3c6x10wljmprn2wxbxpsj-python3.14-ds-server-lib-6.0.0 \
  /nix/store/rm53cpy21mzh7l2j670jgrhfzgci8iqi-python3.14-ds-server-lib-6.0.0-dist \
  /nix/store/dxn4xzq1sf0pz6g87zanbggcfxzhgrwk-python3.14-ds-xbom-lib-6.0.0 \
  /nix/store/sld7dh08bk3gbkkrncwpkplxh6m6za2b-python3.14-ds-xbom-lib-6.0.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475740-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/7mmf40hwzvj32fl0xy3373hdj3hq5h08-dep-scan-6.0.0 \
  /nix/store/vnv8ninz1w9wm5sp7k8hb0ij61c1yw6h-dep-scan-6.0.0-dist \
  /nix/store/99c163qrzszschwkhrs8wl4x0h92n9p2-python3.13-appthreat-vulnerability-db-6.5.1 \
  /nix/store/2fh3sa5d28r02zifk6z8l3l9hzjn5qa6-python3.13-appthreat-vulnerability-db-6.5.1-dist \
  /nix/store/h9rj2sraxrlrw8ldaf3fcbj3nay0n1wa-python3.13-ds-analysis-lib-6.0.0 \
  /nix/store/f0d6b4qmd8r842ihk4vrmx6fhh161310-python3.13-ds-analysis-lib-6.0.0-dist \
  /nix/store/bgv9j6fzxn3nzg8n576rfi0faw8lcq0h-python3.13-ds-reporting-lib-6.0.0 \
  /nix/store/arjcn83xgs5s3q9xjg10c3c0gi60zggh-python3.13-ds-reporting-lib-6.0.0-dist \
  /nix/store/zj1ixz1xhc0ar9mifkazpdwa08fn5vcb-python3.13-ds-server-lib-6.0.0 \
  /nix/store/1mrl5d03ixzgsbscyjxbph849lqlj19y-python3.13-ds-server-lib-6.0.0-dist \
  /nix/store/5iaqsxr82pm08vpp27l2vma3hdhv9r7q-python3.13-ds-xbom-lib-6.0.0 \
  /nix/store/83bf7bqi68w2wzxchxr51ajpr0kj1z1b-python3.13-ds-xbom-lib-6.0.0-dist \
  /nix/store/r2gyp16hpsyzf9hk5c4d4ic7ii5nm4v4-python3.14-appthreat-vulnerability-db-6.5.1 \
  /nix/store/y2gcr49v7j3ab76h0mp222b0vah8c6z6-python3.14-appthreat-vulnerability-db-6.5.1-dist \
  /nix/store/rdna9gn0j7gri76d840yiknp94haqhqj-python3.14-ds-analysis-lib-6.0.0 \
  /nix/store/jg30mndxn35qd5jm8clbfxfpv2l8ds9c-python3.14-ds-analysis-lib-6.0.0-dist \
  /nix/store/4lpb1bx4a1dycgd8qq9vz242l72w1q4c-python3.14-ds-reporting-lib-6.0.0 \
  /nix/store/8liipks7i043hh16rgdwv5k5azgxqygr-python3.14-ds-reporting-lib-6.0.0-dist \
  /nix/store/7884bh3mc2mfy3kn6nk9664is3l8nr2x-python3.14-ds-server-lib-6.0.0 \
  /nix/store/ii1wza2ka5kpl3ii4j493n8d20gfczqr-python3.14-ds-server-lib-6.0.0-dist \
  /nix/store/lbh622rg798x6zaw67w967xhrsji7093-python3.14-ds-xbom-lib-6.0.0 \
  /nix/store/aqbg4w197wcwfzliq3sdwnpvnq9q5wqs-python3.14-ds-xbom-lib-6.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475740-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/71p18svk96q3k0alq50spcm6fpzw5zn9-dep-scan-6.0.0 \
  /nix/store/inkmqv1gyivi40ia3npzhy0q4xkgk5s6-dep-scan-6.0.0-dist \
  /nix/store/nb93sskrjcw27gqp0q0b8fbidvy2l93f-python3.13-appthreat-vulnerability-db-6.5.1 \
  /nix/store/bdpq1p3archwv6khv542i9pcid5abi08-python3.13-appthreat-vulnerability-db-6.5.1-dist \
  /nix/store/mqqsdi1gg3bb8dkd8ns81rx1z9v8888d-python3.13-ds-analysis-lib-6.0.0 \
  /nix/store/yr660yzhnr1ziq2wcdbddzkx8hi88bw5-python3.13-ds-analysis-lib-6.0.0-dist \
  /nix/store/qvf9nggy5wypns2sgdm9cz5h950fpshp-python3.13-ds-reporting-lib-6.0.0 \
  /nix/store/33q21afafz7gpjbnqdb0d5hvhp3ivs3x-python3.13-ds-reporting-lib-6.0.0-dist \
  /nix/store/lrw0mawz3s10hwprpvxpbpysaywp7l7k-python3.13-ds-server-lib-6.0.0 \
  /nix/store/n07cqi30053fd0diybsz3xcpyhsrxl0g-python3.13-ds-server-lib-6.0.0-dist \
  /nix/store/2hbhd2b7w6z5wqsmdf8s9cs0sdp56idq-python3.13-ds-xbom-lib-6.0.0 \
  /nix/store/fv7a4cp7i4whkxym8knv4gdy4vgqidqj-python3.13-ds-xbom-lib-6.0.0-dist \
  /nix/store/fka18za6a8a4p1dx1wh1xx2b5psa0s1m-python3.14-appthreat-vulnerability-db-6.5.1 \
  /nix/store/2i3iv9qqmx3wm86zffx1ifr8b58kz88c-python3.14-appthreat-vulnerability-db-6.5.1-dist \
  /nix/store/zh0qhanbf7y5g9awhk39wnlifv3nvlw3-python3.14-ds-analysis-lib-6.0.0 \
  /nix/store/3qzpk7qzjvl6nnnhm2wzrmdzyb4a0xhg-python3.14-ds-analysis-lib-6.0.0-dist \
  /nix/store/njrk69id3vrbbiyd95k14wwli1niq9bs-python3.14-ds-reporting-lib-6.0.0 \
  /nix/store/d8vxqyippf38nj058qkvd49560hs3l01-python3.14-ds-reporting-lib-6.0.0-dist \
  /nix/store/d914lav42xj4jj3c9hz9cbwxsdnqqyjr-python3.14-ds-server-lib-6.0.0 \
  /nix/store/4jxr32x484nc232v0zskh21j1ikirdcs-python3.14-ds-server-lib-6.0.0-dist \
  /nix/store/nx8cy6qh7rp3z0y0b7dfc0gni98lcsk4-python3.14-ds-xbom-lib-6.0.0 \
  /nix/store/ypz06zr7pa381q2d0k0zm6lvwffsfwkv-python3.14-ds-xbom-lib-6.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- dep-scan
- dep-scan.dist
- python313Packages.appthreat-vulnerability-db
- python313Packages.appthreat-vulnerability-db.dist
- python313Packages.ds-analysis-lib
- python313Packages.ds-analysis-lib.dist
- python313Packages.ds-reporting-lib
- python313Packages.ds-reporting-lib.dist
- python313Packages.ds-server-lib
- python313Packages.ds-server-lib.dist
- python313Packages.ds-xbom-lib
- python313Packages.ds-xbom-lib.dist
- python314Packages.appthreat-vulnerability-db
- python314Packages.appthreat-vulnerability-db.dist
- python314Packages.ds-analysis-lib
- python314Packages.ds-analysis-lib.dist
- python314Packages.ds-reporting-lib
- python314Packages.ds-reporting-lib.dist
- python314Packages.ds-server-lib
- python314Packages.ds-server-lib.dist
- python314Packages.ds-xbom-lib
- python314Packages.ds-xbom-lib.dist

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- dep-scan
- dep-scan.dist
- python313Packages.appthreat-vulnerability-db
- python313Packages.appthreat-vulnerability-db.dist
- python313Packages.ds-analysis-lib
- python313Packages.ds-analysis-lib.dist
- python313Packages.ds-reporting-lib
- python313Packages.ds-reporting-lib.dist
- python313Packages.ds-server-lib
- python313Packages.ds-server-lib.dist
- python313Packages.ds-xbom-lib
- python313Packages.ds-xbom-lib.dist
- python314Packages.appthreat-vulnerability-db
- python314Packages.appthreat-vulnerability-db.dist
- python314Packages.ds-analysis-lib
- python314Packages.ds-analysis-lib.dist
- python314Packages.ds-reporting-lib
- python314Packages.ds-reporting-lib.dist
- python314Packages.ds-server-lib
- python314Packages.ds-server-lib.dist
- python314Packages.ds-xbom-lib
- python314Packages.ds-xbom-lib.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 22 packages built:

- dep-scan
- dep-scan.dist
- python313Packages.appthreat-vulnerability-db
- python313Packages.appthreat-vulnerability-db.dist
- python313Packages.ds-analysis-lib
- python313Packages.ds-analysis-lib.dist
- python313Packages.ds-reporting-lib
- python313Packages.ds-reporting-lib.dist
- python313Packages.ds-server-lib
- python313Packages.ds-server-lib.dist
- python313Packages.ds-xbom-lib
- python313Packages.ds-xbom-lib.dist
- python314Packages.appthreat-vulnerability-db
- python314Packages.appthreat-vulnerability-db.dist
- python314Packages.ds-analysis-lib
- python314Packages.ds-analysis-lib.dist
- python314Packages.ds-reporting-lib
- python314Packages.ds-reporting-lib.dist
- python314Packages.ds-server-lib
- python314Packages.ds-server-lib.dist
- python314Packages.ds-xbom-lib
- python314Packages.ds-xbom-lib.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 22 packages built:

- dep-scan
- dep-scan.dist
- python313Packages.appthreat-vulnerability-db
- python313Packages.appthreat-vulnerability-db.dist
- python313Packages.ds-analysis-lib
- python313Packages.ds-analysis-lib.dist
- python313Packages.ds-reporting-lib
- python313Packages.ds-reporting-lib.dist
- python313Packages.ds-server-lib
- python313Packages.ds-server-lib.dist
- python313Packages.ds-xbom-lib
- python313Packages.ds-xbom-lib.dist
- python314Packages.appthreat-vulnerability-db
- python314Packages.appthreat-vulnerability-db.dist
- python314Packages.ds-analysis-lib
- python314Packages.ds-analysis-lib.dist
- python314Packages.ds-reporting-lib
- python314Packages.ds-reporting-lib.dist
- python314Packages.ds-server-lib
- python314Packages.ds-server-lib.dist
- python314Packages.ds-xbom-lib
- python314Packages.ds-xbom-lib.dist
