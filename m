From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uritools: 6.1.3 -> 7.0.1
Date: Wed, 11 Nov 2026 13:31:00 +0000
Message-ID: <585428.c6797179044@nixpkgs.nixlore.dev>
In-Reply-To: <585428@nixpkgs.nixlore.dev>
References: <585428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585428#issuecomment-6797179044
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585428`
Commit: [`5d7562b42d7ad2a742cb2352e8ca3b49166108d4`](https://github.com/NixOS/nixpkgs/commit/5d7562b42d7ad2a742cb2352e8ca3b49166108d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d7562b42d7ad2a742cb2352e8ca3b49166108d4..pull/585428/head))
Merge: [`530ce33e007e558229a62a825023483f975d1e52`](https://github.com/NixOS/nixpkgs/commit/530ce33e007e558229a62a825023483f975d1e52)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43027702962/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/md36a2bvfdjwd2gdmapjnslw7rs46fg7-python3.14-pyhanko-certvalidator-0.31.4-dist \
  /nix/store/drsjvqxs0gnddfcjp8jc80an9g8wm63s-pyhanko-cli-0.4.2-dist \
  /nix/store/9rs3nbvwcli6ncmzw76xnp0diyv37r3r-pyhanko-cli-0.4.2 \
  /nix/store/7pjn6jq2nwgsz7dqvl3p07b1lgfj4373-python3.13-urlextract-1.10.0-dist \
  /nix/store/wcb8x1piky4afh1fr9w5pwgnm0xlz2qa-python3.13-certomancer-0.14.0 \
  /nix/store/k1yvznm4gvacff8divwklkhm73zd9p1k-mopidy-local-3.3.0 \
  /nix/store/5yfca9jkr2m2cx64yqy8i41wvwndiwc7-python3.14-pyhanko-0.36.2-dist \
  /nix/store/9mhkniz0pis7r9z4m8l8sg3833awh2xs-python3.13-uritools-7.0.0-dist \
  /nix/store/f8h6w8cj9kr92kmv3f5qr77cnrbf52cr-waymore-8.9-dist \
  /nix/store/yh6lfmxbzjir0np74yvb4d0qxzkknh2s-mopidy-podcast-3.0.1 \
  /nix/store/3w2kjd5hv2sy8p5xsm91qdgp9vcvjh2j-python3.13-pyhanko-0.36.2-dist \
  /nix/store/0vh37nwv86mvp2n32cvdh49xlx8ncfhq-python3.14-uritools-7.0.0 \
  /nix/store/cd35amrdkywk3l3m7xm9xyvdf34f3i01-python3.14-uritools-7.0.0-dist \
  /nix/store/i9brdyag619dxp7vhf9fi9x7s1iaz818-python3.14-urlextract-1.10.0-dist \
  /nix/store/04xvv2wl2fwc7qck9mrca65q3i6rxnbv-fromager-0.101.0-dist \
  /nix/store/i0nkc1piwpxyhpvh7n05nqb54y1k4qkf-python3.14-certomancer-0.14.0 \
  /nix/store/h94q2m0gv8x5zdamg60vg8nvf1cam4im-python3.14-urlextract-1.10.0 \
  /nix/store/l6fj8z3hw27xi699i3pa7ii7zssp2f38-mopidy-local-3.3.0-dist \
  /nix/store/032ycpv14kkjaidy1qh1s60kmdh08bw5-python3.14-pyhanko-certvalidator-0.31.4 \
  /nix/store/5bpcabd9k3j0zqryvw0mxql6fs3qypfy-python3.13-pyhanko-0.36.2 \
  /nix/store/qbrd8890sy3rnxzkzwwlz7h0bdi85wcd-python3.13-spdx-tools-0.8.5-dist \
  /nix/store/06s74ddnw4vdndhfw2c3ayxm9nqm2g0m-python3.14-certomancer-0.14.0-dist \
  /nix/store/3aylnjak5nigz9q086sxn2ln0szkfayb-python3.14-pyhanko-0.36.2 \
  /nix/store/0cz3azvdj0bwh48kd2dvalapln0xphgr-python3.13-certomancer-0.14.0-dist \
  /nix/store/radnwyqz23flfwfm8x6vm4i6fxm4w0aw-python3.14-spdx-tools-0.8.5-dist \
  /nix/store/6p4hjqslb7zs4pryq1bch98waklzlr26-python3.13-pyhanko-certvalidator-0.31.4-dist \
  /nix/store/zpvmz9q8qxvlqssnz61vjx65bsw1hylw-python3.13-urlextract-1.10.0 \
  /nix/store/6zf5wrlvf4gqxgwgkfgf20kpfnvy7qv9-python3.14-spdx-tools-0.8.5 \
  /nix/store/c9619y85xziyhzzjjc179vlr11qfik3a-python3.13-spdx-tools-0.8.5 \
  /nix/store/bf41w7y439k6y3y5ghdm7js9pwy03109-python3.13-pyhanko-certvalidator-0.31.4 \
  /nix/store/q01jxhi0mkl4d1ks5npfnz8ax0w270x2-fromager-0.101.0 \
  /nix/store/cnrb96jn1pyh6w09k6kc5al86hs58hci-waymore-8.9 \
  /nix/store/2dvi90mljrksncy84a9f79j972bisqzy-mopidy-podcast-3.0.1-dist \
  /nix/store/z2nqgr342nw7nksv9jd5jj1bigmwjdar-python3.13-uritools-7.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xm2lmd779sn8rlr383q72cl9a5dyvzf6-pyhanko-cli-0.4.2 \
  /nix/store/f554n0w52j99000yv6cn1nmm4xj9yk27-mopidy-podcast-3.0.1 \
  /nix/store/fr61irm761ykglf5nj7l32sjdxl11fr4-python3.14-spdx-tools-0.8.5 \
  /nix/store/n92av4wbc4n9058lcd1hh4rvzc3vhw3f-python3.14-urlextract-1.10.0 \
  /nix/store/gjn34vvhv5sh6f65sp41j7ypw7pli8mg-python3.13-pyhanko-0.36.2 \
  /nix/store/gfplzvh8881bdhnpxv6w4b8f2rkxdffq-python3.14-certomancer-0.14.0-dist \
  /nix/store/bqlgfpl4hqcdnc9k1h59xig4smwb77qy-python3.13-certomancer-0.14.0 \
  /nix/store/hawbj48pad3n9hwn6n7v61rnmh4gqf9a-python3.13-urlextract-1.10.0-dist \
  /nix/store/fv90ppp9c8hxr27vmp3p5va7c0a8bmwr-fromager-0.101.0-dist \
  /nix/store/ncmmgzad4jaii16lwrxgdhn0rjmn4iw0-python3.14-certomancer-0.14.0 \
  /nix/store/hhaga8h4d1gbf842ishlbj270ip1c6n5-python3.14-pyhanko-certvalidator-0.31.4 \
  /nix/store/azlkq4v4jdc7awl2ixac2zfx2xqv2ivn-python3.13-pyhanko-certvalidator-0.31.4-dist \
  /nix/store/y4q90aaxn4hs2c20kr51686sxplnzi30-python3.13-uritools-7.0.0 \
  /nix/store/mzn8c1r659wrmil471v1vjxq898hspzc-waymore-8.9 \
  /nix/store/7sgnrglcyjrxfb0z9h13d5k09s24wy55-python3.14-spdx-tools-0.8.5-dist \
  /nix/store/xxhp1pm8jp3cjc3r3scxkg5l88cj5bkz-python3.13-spdx-tools-0.8.5 \
  /nix/store/wwmprbakx8x26x9wysw2v59jwzhmlg9a-python3.14-uritools-7.0.0 \
  /nix/store/mnh0kw700c3gdphb8xqgg7kslcbxbvw1-waymore-8.9-dist \
  /nix/store/vjrg85whziava5y32prhbnnci0apymbc-python3.14-pyhanko-0.36.2-dist \
  /nix/store/9z5lgdscd5r7psf4k64p8vp6lf9hw5xm-mopidy-local-3.3.0-dist \
  /nix/store/mk8b7gbc5f7nbyqs2klcag3q670p33r2-python3.13-pyhanko-0.36.2-dist \
  /nix/store/cphavsnw0igmdvbi7rvdw2mwmiwwp6gp-python3.14-urlextract-1.10.0-dist \
  /nix/store/r4by4p90a8qm225vjrd14gciwcvdm7lp-fromager-0.101.0 \
  /nix/store/vcarsak1fzvvarcvqsrbpm71516yv2sk-mopidy-local-3.3.0 \
  /nix/store/z2ynw6vjlssqb0brda5f98cpvisav268-python3.13-uritools-7.0.0-dist \
  /nix/store/5hzc211v0xa6cg3wsy7gmrfwbrwxqcsp-python3.13-certomancer-0.14.0-dist \
  /nix/store/3qyrb12xqzvc1y108kkr24lzkzgi36p0-python3.14-pyhanko-0.36.2 \
  /nix/store/5gxlk5spprbsnn8spa27jvhfd0gja2yw-python3.14-uritools-7.0.0-dist \
  /nix/store/brnrbcp1dpcgvxrzbjp2jm198ap57in5-python3.13-spdx-tools-0.8.5-dist \
  /nix/store/g267czp2v6vmc6ww0gp1pb4v4g2ayvri-python3.13-urlextract-1.10.0 \
  /nix/store/19gz8wpayyi09hba3yq7cnnxknmx85sw-python3.14-pyhanko-certvalidator-0.31.4-dist \
  /nix/store/c5i71if0pkmkfs72hx6947mn5mafrp1r-python3.13-pyhanko-certvalidator-0.31.4 \
  /nix/store/0cj2xsiwhzplxvplfpi43qv60wircycq-pyhanko-cli-0.4.2-dist \
  /nix/store/c4b75i1002dpdsiymc8jkjlzjk738spw-mopidy-podcast-3.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bm1vlkg52hwz4r7vn0k2jqygrzk4qasx-python3.14-pyhanko-certvalidator-0.31.4-dist \
  /nix/store/wn3ahydrcwdv68p7lvc3xzzm8xfzi68i-python3.14-urlextract-1.10.0-dist \
  /nix/store/ipgkdnb8c9mh3xp1hibrldil89my8fgm-python3.13-urlextract-1.10.0 \
  /nix/store/agnlaj17myhwsmmdp90dcbm7pyvl4ipf-python3.14-uritools-7.0.0 \
  /nix/store/qn0rqbqkspbaq2vnv6yjc34c0xvw6khi-python3.14-spdx-tools-0.8.5-dist \
  /nix/store/8mdyh0arlmzjgv63gihl889p8ynm2kh2-mopidy-local-3.3.0-dist \
  /nix/store/g8dpqqnx1xb6yxh3q0kjmpzrx8rjmpcc-python3.14-spdx-tools-0.8.5 \
  /nix/store/nhkxlvcn39pq9bsyb2nhg5g074jgzav2-checkov-3.3.26-dist \
  /nix/store/7b6i34rmbkmdz2sdxhiqrpv1g6cil2w4-mopidy-podcast-3.0.1 \
  /nix/store/nlhq0hzc54lgz9h3w5ixp2jqbfdsyc4h-mopidy-local-3.3.0 \
  /nix/store/yb31ldnvnp04ajfqa2p7801qbqm3amh3-fromager-0.101.0-dist \
  /nix/store/gfa91yn4bxlqp1yy8xvcqrhc235c7lv0-waymore-8.9-dist \
  /nix/store/b2v0yrg8pj3rdvz15h0dfvb4rkb651bs-python3.13-spdx-tools-0.8.5 \
  /nix/store/s87l11z59k23k0x4izypvc6nyxqcyby9-python3.14-certomancer-0.14.0 \
  /nix/store/c785nri4691ah6l9cmnya4491slhbjg7-python3.13-pyhanko-certvalidator-0.31.4 \
  /nix/store/s7k68yw8p0sxxk8d5zc02lgyil2gmcc6-waymore-8.9 \
  /nix/store/6p0zzbyd5w82zjj9hv88dc35afclwgl0-python3.14-certomancer-0.14.0-dist \
  /nix/store/xyhl0vhnysmn0jp5a6w427a6yxzmgqnm-python3.14-urlextract-1.10.0 \
  /nix/store/dfy8l9yi1ih860gpkqbfhyg61n22wah0-python3.13-uritools-7.0.0 \
  /nix/store/4zgwswzdc08lqsx7g0xj92qpc637x8y8-fromager-0.101.0 \
  /nix/store/47qph9m1ngbiygdpb0h4rgg8k4pryky7-python3.13-uritools-7.0.0-dist \
  /nix/store/j9np9w8hb5zdpsj1fcamm8xb8197cw9v-python3.14-uritools-7.0.0-dist \
  /nix/store/8lbz5cmkl9n3qpx9mp7yjzg4v79qxpg5-checkov-3.3.26 \
  /nix/store/jm62wwzf6k4cjq3fc7vcw67y05zf5qhj-python3.13-certomancer-0.14.0-dist \
  /nix/store/77ns0zlg76khbdcf4d8jycb9d9b80j2b-python3.13-urlextract-1.10.0-dist \
  /nix/store/3aw1gc1z4mc6klmv3gipmlxq3b074icj-python3.14-pyhanko-certvalidator-0.31.4 \
  /nix/store/l53w50xbbywpkj5j7gi7a60q0fwg9pxb-python3.13-spdx-tools-0.8.5-dist \
  /nix/store/z3dwygxbgdq4vp3agc73v4wjcz3sahy2-mopidy-podcast-3.0.1-dist \
  /nix/store/mzw8c0r2gzql8lxfyykijaz7p1xrb08p-python3.13-certomancer-0.14.0 \
  /nix/store/jw7a7dln1qmbdgp4h8dpad0sm92568w3-python3.13-pyhanko-certvalidator-0.31.4-dist
```
---
### `x86_64-linux`

  :x: 12 packages failed to build:

- lookup-license
- maigret
- python313Packages.lookup-license
- python313Packages.xhtml2pdf
- python314Packages.lookup-license
- python314Packages.scancode-toolkit
- python314Packages.xhtml2pdf
- python313Packages.scancode-toolkit
- sbom-compliance-tool
- checkov
- strictdoc
- sasview

  :white_check_mark: 17 packages built:

- fromager
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-local (mopidyPackages.mopidy-local)
- pyhanko-cli
- python313Packages.certomancer
- python313Packages.pyhanko
- python313Packages.pyhanko-certvalidator
- python313Packages.spdx-tools
- python313Packages.uritools
- python313Packages.urlextract
- python314Packages.certomancer
- python314Packages.pyhanko
- python314Packages.pyhanko-certvalidator
- python314Packages.spdx-tools
- python314Packages.uritools
- python314Packages.urlextract
- waymore

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- sasview

  :x: 11 packages failed to build:

- lookup-license
- maigret
- python313Packages.scancode-toolkit
- python313Packages.lookup-license
- python313Packages.xhtml2pdf
- python314Packages.scancode-toolkit
- python314Packages.xhtml2pdf
- python314Packages.lookup-license
- sbom-compliance-tool
- checkov
- strictdoc

  :white_check_mark: 17 packages built:

- fromager
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-local (mopidyPackages.mopidy-local)
- pyhanko-cli
- python313Packages.certomancer
- python313Packages.pyhanko
- python313Packages.pyhanko-certvalidator
- python313Packages.spdx-tools
- python313Packages.uritools
- python313Packages.urlextract
- python314Packages.certomancer
- python314Packages.pyhanko
- python314Packages.pyhanko-certvalidator
- python314Packages.spdx-tools
- python314Packages.uritools
- python314Packages.urlextract
- waymore

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 15 packages built:

- checkov
- fromager
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- python313Packages.certomancer
- python313Packages.pyhanko-certvalidator
- python313Packages.spdx-tools
- python313Packages.uritools
- python313Packages.urlextract
- python314Packages.certomancer
- python314Packages.pyhanko-certvalidator
- python314Packages.spdx-tools
- python314Packages.uritools
- python314Packages.urlextract
- waymore
