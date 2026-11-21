From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylibjpeg-data: unstable-2024-03-28 -> 0-unstable-2024-03-28
Date: Sat, 21 Nov 2026 23:13:44 +0000
Message-ID: <591183.c7070732204@nixpkgs.nixlore.dev>
In-Reply-To: <591183@nixpkgs.nixlore.dev>
References: <591183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591183#issuecomment-7070732204
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591183`
Commit: [`91b2b77a20be1569bc99a86318324f455412c47d`](https://github.com/NixOS/nixpkgs/commit/91b2b77a20be1569bc99a86318324f455412c47d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91b2b77a20be1569bc99a86318324f455412c47d..pull/591183/head))
Merge: [`9b0a3370d12b3386999172629a67eac08aac3db7`](https://github.com/NixOS/nixpkgs/commit/9b0a3370d12b3386999172629a67eac08aac3db7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44958348368/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/axmr9x86ki0iyikdjz60pjiq6fwdin8n-python3.13-dicom2nifti-2.6.2-dist \
  /nix/store/sp6fj3g9bz7z48wpn1l9hwr59yi8mvl7-python3.13-dcmstack-0.9-unstable-2024-12-05-dist \
  /nix/store/qfx55yy57xzqi68ysp77jyqk0mdgx65p-python3.13-dcmstack-0.9-unstable-2024-12-05 \
  /nix/store/pijc5mzvk2g268lq9c18fhs2dzv019gz-python3.14-pylibjpeg-rle-2.2.0-dist \
  /nix/store/ffvkndcmgggwixz4whc9fm46ciph6f64-python3.13-pylibjpeg-2.1.0 \
  /nix/store/595dqlhkz1xcbi06v5yfd3xyk4qlx956-python3.13-pylibjpeg-2.1.0-dist \
  /nix/store/qjspx2l3s0mmnnd9qhz125vmpi36qa2a-python3.13-pylibjpeg-data-0-unstable-2024-03-28-dist \
  /nix/store/n1515mp8r6l2msrjxwlr5y2w5myc23vw-python3.13-pylibjpeg-rle-2.2.0-dist \
  /nix/store/n5qmbnad3f3jyddj75938whvxrgqlrc7-python3.13-heudiconv-1.5.1 \
  /nix/store/4xy5fzcqicka3vdhdqwa5a50gda0dv0b-python3.14-highdicom-0.27.0-dist \
  /nix/store/32zhy1rmgrbk87fk5vdbkfb7aa9arm33-python3.14-dicom2nifti-2.6.2 \
  /nix/store/vkf9jzkgn5w824vg4j4s5rv0864a58wy-python3.13-heudiconv-1.5.1-dist \
  /nix/store/cqqx7l5zmhv8qz5j4x48sggdim6a8zk9-python3.13-pylibjpeg-rle-2.2.0 \
  /nix/store/ldf8nwxgy2jadzn2kshqcm7v19136j62-python3.13-highdicom-0.27.0 \
  /nix/store/v67gq12197s0dazl730b12n3hwplkvkz-python3.14-pylibjpeg-data-0-unstable-2024-03-28-dist \
  /nix/store/gv8gx5160jlgi57ky6j3935dwav4xcfi-python3.13-pylibjpeg-openjpeg-2.6.0-dist \
  /nix/store/r8idxgfzvwjp6vi3g6fmfjbxzh1pjxxb-python3.14-pylibjpeg-openjpeg-2.6.0-dist \
  /nix/store/as1h48w1fdd360j54saa0bw8hy91j18s-python3.14-pylibjpeg-rle-2.2.0 \
  /nix/store/a0fpqf3ld966gbzpfckfcr9srplcaviz-python3.14-dcmstack-0.9-unstable-2024-12-05-dist \
  /nix/store/1495v5fq3gs3vxs5qwvzj0b3zdqwswd3-python3.14-dcmstack-0.9-unstable-2024-12-05 \
  /nix/store/4khamjd83r8adg7j7gm6lb886rqmwgad-python3.13-pylibjpeg-data-0-unstable-2024-03-28 \
  /nix/store/vdwbm9lqzjq64736la36hgf1kqxixbnr-python3.13-highdicom-0.27.0-dist \
  /nix/store/m04fdqiv9lg98iwdg14pr1nccnrm8rl3-python3.14-heudiconv-1.5.1-dist \
  /nix/store/wpls2ild1n2mlvf34fjwdi98sbg074lh-python3.14-pylibjpeg-2.1.0-dist \
  /nix/store/4s0axd258ccpj39rha3qxnac374a5cgh-python3.14-pylibjpeg-data-0-unstable-2024-03-28 \
  /nix/store/f463zfsn872r7lqkhrkyf6isfgijpf3f-python3.14-pylibjpeg-openjpeg-2.6.0 \
  /nix/store/4hgcsdhph3ni04hrw2jw780gnldzxwmb-python3.13-dicom2nifti-2.6.2 \
  /nix/store/mn923b2w7f8q05ybv29gzlq51jb5h624-python3.14-dicom2nifti-2.6.2-dist \
  /nix/store/gjghijb2rjyah7s4lgm0fjqw77i8b909-python3.14-pylibjpeg-2.1.0 \
  /nix/store/jjb8pcnljfiajvh2fxh6i89rfqg6rlzz-python3.14-heudiconv-1.5.1 \
  /nix/store/pc8g3fwr1a03sv7kyzhvda11sgynpp3y-python3.14-highdicom-0.27.0 \
  /nix/store/h1382cay7hb5afpsbbcmhbi5v4id8f4r-python3.13-pylibjpeg-openjpeg-2.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v6fb83vr7wq9yc1pya3gw99qjshfbm1s-python3.14-dcmstack-0.9-unstable-2024-12-05-dist \
  /nix/store/qfy3yl54h7yva5b56slzvs3ifxgl5nqq-python3.14-pylibjpeg-openjpeg-2.6.0-dist \
  /nix/store/8b9c3x87x9z8f5vpnn9xv2qk4irffrv3-python3.13-highdicom-0.27.0-dist \
  /nix/store/iywqx90yp6f0q7n2v45jqxd7xyijrmcn-python3.13-pylibjpeg-openjpeg-2.6.0-dist \
  /nix/store/l1slp4m8ssp2sx4yj06px86q26q9437y-python3.14-pylibjpeg-2.1.0-dist \
  /nix/store/h4xi0ykkgfbiiv2ijcq55hqh335l2q0k-python3.13-highdicom-0.27.0 \
  /nix/store/nrmds62rgnngcgv476q25x6ii08pnhr2-python3.13-pylibjpeg-2.1.0 \
  /nix/store/32asiqa3r0w5x345bnmg2ai0crlh24na-python3.13-dcmstack-0.9-unstable-2024-12-05-dist \
  /nix/store/prkmckbx0q7zv7kb355xq6lvsfnla5fa-python3.13-pylibjpeg-2.1.0-dist \
  /nix/store/nvk80wvmnl3iqcwc2z1jbaxx5f2if7hz-python3.14-pylibjpeg-data-0-unstable-2024-03-28-dist \
  /nix/store/a9zhjxr63isb80k39806k6s4wbyikbhc-python3.13-heudiconv-1.5.1 \
  /nix/store/maxjg3swlan8fjkw6kmhjck9dxi2sg10-python3.13-dcmstack-0.9-unstable-2024-12-05 \
  /nix/store/p1mbglwxfdvpksl4ixham6c5553p3nip-python3.14-pylibjpeg-rle-2.2.0-dist \
  /nix/store/dvwaxpqa0l6cx7dkp4wy6d2jaxc8bram-python3.14-pylibjpeg-2.1.0 \
  /nix/store/5khywyhcnwk3s86kfzqw72gx6y1ixb7k-python3.14-highdicom-0.27.0-dist \
  /nix/store/znfvayaadzc8b63299ry1848lhwlb5jg-python3.13-dicom2nifti-2.6.2-dist \
  /nix/store/80l40ygb3qfbhnadw8jl33d45nw4sbrr-python3.13-heudiconv-1.5.1-dist \
  /nix/store/46ihhxvg3zy9n6pipq788kkczy7dwx8a-python3.14-heudiconv-1.5.1 \
  /nix/store/kvfawray5y7z6yj93x5kwrk7zhc88kxq-python3.13-pylibjpeg-rle-2.2.0 \
  /nix/store/41m3dv4banda3zb3p0vkl517rgsmamsz-python3.13-pylibjpeg-data-0-unstable-2024-03-28-dist \
  /nix/store/qf8yvg4fybfrzknydlwhjdzwyx8bmk0a-python3.14-dcmstack-0.9-unstable-2024-12-05 \
  /nix/store/7qqh7r8nrnlk87kfgbmw0wjc2l2lc7bz-python3.13-pylibjpeg-data-0-unstable-2024-03-28 \
  /nix/store/d9n903bymlk4p3hs27bpl5bzaac8llr5-python3.14-pylibjpeg-data-0-unstable-2024-03-28 \
  /nix/store/h4ivd9m8hc8wrqwdrvbpz7k2saprw4pl-python3.14-dicom2nifti-2.6.2 \
  /nix/store/v3lsk1gl73mw2avmj0j73hpsyghb440b-python3.14-dicom2nifti-2.6.2-dist \
  /nix/store/d1x8xdmsa71mbnlv8z47vz77v0ms0z14-python3.13-pylibjpeg-rle-2.2.0-dist \
  /nix/store/089mxw07c7qq1y1spg4kvmmbhf87rq75-python3.14-pylibjpeg-openjpeg-2.6.0 \
  /nix/store/h93fza3aagn3i4y8zpmbxdazzi9bcr2l-python3.13-dicom2nifti-2.6.2 \
  /nix/store/92rrjvwc361s4fxxx0kldhblvmi8cg74-python3.14-highdicom-0.27.0 \
  /nix/store/v6bq26sana8rpyz861y615i2kbjniqny-python3.13-pylibjpeg-openjpeg-2.6.0 \
  /nix/store/zx683msh2kswm1h5j76bipf05xzvfg36-python3.14-heudiconv-1.5.1-dist \
  /nix/store/yy87j5qd2wirrzn5ircwim3l17a3glfr-python3.14-pylibjpeg-rle-2.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d3jcv2153xiayd98xnspm6z9aacmmjlk-python3.14-dicom2nifti-2.6.2 \
  /nix/store/69yylxvpzi1q66makd5vlx1chpc0z8jj-python3.13-pylibjpeg-data-0-unstable-2024-03-28-dist \
  /nix/store/7f4l733hylbwhq8kv3yzdd8xl29p48vr-python3.13-dcmstack-0.9-unstable-2024-12-05-dist \
  /nix/store/cpxd64ahjb74y8yls5s3adc3kpfy8h5j-python3.14-dcmstack-0.9-unstable-2024-12-05-dist \
  /nix/store/s3688aqp80pxlkm4q3c613c6cx15bnhi-python3.14-dcmstack-0.9-unstable-2024-12-05 \
  /nix/store/68saqvfgmyy81mayg6l00kyn3m4d48zb-python3.13-dicom2nifti-2.6.2 \
  /nix/store/d6fjc8zbl2yq58g1a5mjc6cr86mmckxx-python3.13-dicom2nifti-2.6.2-dist \
  /nix/store/ybvdl4rzj4fb3iddwnyzxw7zcicqg89z-python3.14-pylibjpeg-data-0-unstable-2024-03-28-dist \
  /nix/store/aqxbnyg7crh5viyvafgygzzv7v3w9g9k-python3.14-heudiconv-1.5.1 \
  /nix/store/brmq4va8imb2s6gfsaqajfw6mvl2xyry-python3.13-pylibjpeg-2.1.0 \
  /nix/store/wwnkrs38h8rjr8gh3m99xim3xsqkbimc-python3.14-dicom2nifti-2.6.2-dist \
  /nix/store/6rlp001lp9m2gadvp57rla9shcmbihdq-python3.14-pylibjpeg-2.1.0-dist \
  /nix/store/vqjlr5s2p87izlw2qvbrpdi9w5jr7lp9-python3.13-heudiconv-1.5.1-dist \
  /nix/store/gjh8jczxj2gryjfch1wpmb999br982xb-python3.13-dcmstack-0.9-unstable-2024-12-05 \
  /nix/store/h0k0mjfzzy8k61v5f0cs3pkaj83xxpq1-python3.14-pylibjpeg-2.1.0 \
  /nix/store/b6ixy3czn8ga4zkjv8j2hlvhg94vjq0l-python3.14-pylibjpeg-data-0-unstable-2024-03-28 \
  /nix/store/pwysy71zlxcgw458vvkr7dq68azy0lm7-python3.13-pylibjpeg-data-0-unstable-2024-03-28 \
  /nix/store/qv6qg0ibxcvsq9v1niizbp9bknqadi8g-python3.13-heudiconv-1.5.1 \
  /nix/store/hfsp5pp05451fdn3y6jc0c4i8vk32mvv-python3.13-pylibjpeg-2.1.0-dist \
  /nix/store/8y2hgd4p2475dyggr9zqn59n1rmz2jxd-python3.14-heudiconv-1.5.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.dcmstack
- python313Packages.highdicom
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-data
- python313Packages.pylibjpeg-openjpeg
- python313Packages.pylibjpeg-rle
- python314Packages.dcmstack
- python314Packages.dicom2nifti
- python313Packages.dicom2nifti
- python314Packages.highdicom
- python314Packages.pylibjpeg
- python314Packages.pylibjpeg-data
- python314Packages.pylibjpeg-openjpeg
- python314Packages.pylibjpeg-rle
- python314Packages.heudiconv
- python313Packages.heudiconv

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.dcmstack
- python313Packages.highdicom
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-data
- python313Packages.pylibjpeg-openjpeg
- python313Packages.pylibjpeg-rle
- python314Packages.dcmstack
- python314Packages.dicom2nifti
- python313Packages.dicom2nifti
- python314Packages.highdicom
- python314Packages.pylibjpeg
- python314Packages.pylibjpeg-data
- python314Packages.pylibjpeg-openjpeg
- python314Packages.pylibjpeg-rle
- python313Packages.heudiconv
- python314Packages.heudiconv

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.pylibjpeg-rle
- python314Packages.pylibjpeg-rle

  :white_check_mark: 10 packages built:

- python313Packages.dcmstack
- python313Packages.dicom2nifti
- python313Packages.heudiconv
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-data
- python314Packages.dcmstack
- python314Packages.dicom2nifti
- python314Packages.heudiconv
- python314Packages.pylibjpeg
- python314Packages.pylibjpeg-data
