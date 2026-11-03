From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylibjpeg-libjpeg: 2.4.0 -> 2.5.0
Date: Tue, 03 Nov 2026 09:13:50 +0000
Message-ID: <581561.c6599725751@nixpkgs.nixlore.dev>
In-Reply-To: <581561@nixpkgs.nixlore.dev>
References: <581561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581561#issuecomment-6599725751
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581561`
Commit: [`f8aea6464aca53d37f3779e6dd019418183f4f75`](https://github.com/NixOS/nixpkgs/commit/f8aea6464aca53d37f3779e6dd019418183f4f75) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8aea6464aca53d37f3779e6dd019418183f4f75..pull/581561/head))
Merge: [`60922699c3c5ab8ab35640c1e66210564e56e0cd`](https://github.com/NixOS/nixpkgs/commit/60922699c3c5ab8ab35640c1e66210564e56e0cd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41606246089/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mj2pn26s2cbzg5y7wb82gb6k44w56m7m-python3.13-pylibjpeg-2.1.0-dist \
  /nix/store/4kipd3fxfjlbnh5fs6n1h7mpnvkq137m-python3.14-pylibjpeg-openjpeg-2.6.0-dist \
  /nix/store/m2b4pxwkz3la7sdrqkwjwg9zv5giswra-python3.14-highdicom-0.27.0 \
  /nix/store/1v7fnswz79qy1z41g6bik4dsjpbj092s-python3.13-heudiconv-1.5.1 \
  /nix/store/3df2l6bksfwprj024ax6jr1ihr6cr1cb-python3.13-highdicom-0.27.0 \
  /nix/store/qgyfilbliwqn873fmzp5vxs390pday8l-python3.14-pylibjpeg-2.1.0 \
  /nix/store/q119b3m21garx1agx59ny121bhnv41d0-python3.14-dicom2nifti-2.6.2 \
  /nix/store/g2gmg7d9x74z3h850rn77q6fmxvlarr7-python3.13-pylibjpeg-openjpeg-2.6.0-dist \
  /nix/store/n37w8m8d3abjamfnnkfgqbn3nxh1qbb6-python3.13-heudiconv-1.5.1-dist \
  /nix/store/aqlgmaqss39shrd8vbk7lc1kfkyhcbpw-python3.13-pylibjpeg-libjpeg-2.5.0-dist \
  /nix/store/a3ps81vscrw46kl96fkjqxll4wiyixw0-python3.13-dicom2nifti-2.6.2 \
  /nix/store/i17fbwv2glr24z1xji29yd5v2qpgqrmb-python3.14-heudiconv-1.5.1-dist \
  /nix/store/vn41nbz5s2chv9bb4l83hfklz0zq8vy8-python3.14-highdicom-0.27.0-dist \
  /nix/store/vxgap2c3v69gi2x9ppiz08v4dykhmhix-python3.13-pylibjpeg-libjpeg-2.5.0 \
  /nix/store/ndsrn8qkr9knz49zc9jvf90w678r5hqm-python3.13-dcmstack-0.9-unstable-2024-12-05 \
  /nix/store/316d17rvd3r2mjyvnbm11554vk2ki0fg-python3.13-pylibjpeg-2.1.0 \
  /nix/store/fkg1v5k3kaqm79dms43jdm381my29yxa-python3.14-pylibjpeg-2.1.0-dist \
  /nix/store/mnm7ll0cc9x39rf9q3k3af72i0kdy0xn-python3.14-dcmstack-0.9-unstable-2024-12-05-dist \
  /nix/store/q3qcgpdrc9cg4j4xysdcp2571dz0k28l-python3.14-dcmstack-0.9-unstable-2024-12-05 \
  /nix/store/dbz9j4zmqvqqc34xmkl49a5nda3fdix0-python3.14-dicom2nifti-2.6.2-dist \
  /nix/store/w4gzdz80wwi6arhq0r6k7w2sdmxl9l9v-python3.13-pylibjpeg-openjpeg-2.6.0 \
  /nix/store/hja13pp1ad627s4wy78rh2bi3q68bvv9-python3.14-pylibjpeg-libjpeg-2.5.0-dist \
  /nix/store/z7crh7b5w8qmfckk5pg07nmc85brm0da-python3.14-pylibjpeg-libjpeg-2.5.0 \
  /nix/store/9vfvj3sj8l653fvcwh0vfbnr90z1p446-python3.13-dicom2nifti-2.6.2-dist \
  /nix/store/q8bn9zb6a1bbxdhd9nvv26vvyj0fgik2-python3.14-pylibjpeg-openjpeg-2.6.0 \
  /nix/store/6mbd3lz4a77wh3dmkaby5n0lpllrk3kx-python3.13-highdicom-0.27.0-dist \
  /nix/store/xr8v674ssfyc25f01vf0kh92pd0s1yaf-python3.13-dcmstack-0.9-unstable-2024-12-05-dist \
  /nix/store/5zadj31b2g4m79qckchky7wj5gilxgz9-python3.14-heudiconv-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bi0kc3wh4fi1ri6cvlhx8h82h2pspq95-python3.13-pylibjpeg-libjpeg-2.5.0-dist \
  /nix/store/pg5qvgxfg56x20zpzw61nchsp8d08zy5-python3.14-dcmstack-0.9-unstable-2024-12-05-dist \
  /nix/store/qdxsqrslg125kz4zpf5dvd0hsh5n08kb-python3.14-pylibjpeg-libjpeg-2.5.0-dist \
  /nix/store/skk2yx0fzv5i0k4avj6g3sxfcf383hyp-python3.14-highdicom-0.27.0 \
  /nix/store/33k7b7xnj324sivrnzhi3myzk02ymd5z-python3.13-heudiconv-1.5.1 \
  /nix/store/nskysvmk1yy03hfnjgzyrcdzl0cjbgq2-python3.14-pylibjpeg-openjpeg-2.6.0 \
  /nix/store/i1zh4xc0ca1d6lxyphlrdy12h3d0k2yz-python3.13-dcmstack-0.9-unstable-2024-12-05 \
  /nix/store/fyl7da6gdq51c4divbgfkhjmivj5pp5j-python3.14-dicom2nifti-2.6.2 \
  /nix/store/f7cl5556i912drdx49pk0xpsja38k876-python3.13-highdicom-0.27.0-dist \
  /nix/store/vpcqp31wf2vlwknhfsbjyk315na45fsm-python3.13-pylibjpeg-libjpeg-2.5.0 \
  /nix/store/3qd7a0zcbfa8vz0qyzkz4npji72wxnfl-python3.13-dicom2nifti-2.6.2-dist \
  /nix/store/54j9r2mqbr1y6w0fzp9nnm98kj97945z-python3.13-dicom2nifti-2.6.2 \
  /nix/store/zwcsliijly8vcdrvxns6dvb5rsdkdpik-python3.14-pylibjpeg-2.1.0 \
  /nix/store/k6s6xnb6q5c0qbshf98smn240lhvszz6-python3.14-dcmstack-0.9-unstable-2024-12-05 \
  /nix/store/krbrsyyxvv3clf2ckvmg7iiksz1iv1wg-python3.13-pylibjpeg-openjpeg-2.6.0 \
  /nix/store/8psdl6nbpfpkb0x5ak27v0y8z5hkr5jp-python3.13-pylibjpeg-2.1.0-dist \
  /nix/store/wj98xkxgnp0y9spzcbsy2zq88r87kglr-python3.14-dicom2nifti-2.6.2-dist \
  /nix/store/69m3inp78vlrwndjq12pciy4gf8lq60a-python3.14-heudiconv-1.5.1 \
  /nix/store/divh0axlg42wivmhd25cdwspizwqn0fq-python3.14-highdicom-0.27.0-dist \
  /nix/store/0fvaf096670lb4bxr3ibxgsc2iyh2r9w-python3.14-pylibjpeg-libjpeg-2.5.0 \
  /nix/store/ynrnzzqnmac909674jpqnf1zj66bzy95-python3.13-pylibjpeg-2.1.0 \
  /nix/store/6iqvn3v0jdm9v530hy1p7181djbq4h54-python3.13-pylibjpeg-openjpeg-2.6.0-dist \
  /nix/store/6pwq5np9g2nrk5qhrax40w7gfk5i03am-python3.13-dcmstack-0.9-unstable-2024-12-05-dist \
  /nix/store/ic2kb75y3yx2ljfp0zl4lxrdp3ykmmcd-python3.14-pylibjpeg-openjpeg-2.6.0-dist \
  /nix/store/z9141ksf1av1yjc1d2n7nppyfwjlnw5d-python3.14-heudiconv-1.5.1-dist \
  /nix/store/6yblyy9xh7z1c4jwz56x8phzgy7cqriv-python3.14-pylibjpeg-2.1.0-dist \
  /nix/store/5fjgdydm6i5fp28avlzwaz4dg35n2dln-python3.13-heudiconv-1.5.1-dist \
  /nix/store/fz36mmwh63vfvdij9k582ygs6kz8bi0x-python3.13-highdicom-0.27.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ph8kpwvndk69yk86i11bkfxq6wh8kk5n-python3.13-pylibjpeg-libjpeg-2.5.0-dist \
  /nix/store/jqgrgsm2616c7r4kqhnppbj38nf36m2q-python3.14-dicom2nifti-2.6.2 \
  /nix/store/mpln3kmg1b1mqccx5aaa208ii5xhdpqv-python3.13-dcmstack-0.9-unstable-2024-12-05-dist \
  /nix/store/q6zm33mgxv6m620bdqwk99syczjimpjr-python3.14-dcmstack-0.9-unstable-2024-12-05-dist \
  /nix/store/f9qm661yr50gp2hfblbplp9y4sj7z9qm-python3.14-dcmstack-0.9-unstable-2024-12-05 \
  /nix/store/c8szd0bkslicm1yd9gr36gqdvrg8hv1b-python3.13-dicom2nifti-2.6.2 \
  /nix/store/knij44hf6ah3a6nbcbyyi0zbbfins8qb-python3.13-dicom2nifti-2.6.2-dist \
  /nix/store/36ajjlw2f3qg3vgpgxszvmr908djf40s-python3.14-heudiconv-1.5.1 \
  /nix/store/1hgf8ngrrvdq4jwcv5dnrfbh8jn124al-python3.13-pylibjpeg-2.1.0 \
  /nix/store/cax4k8zrlx7m4ygd8jfmalv4f3i9vpg2-python3.13-pylibjpeg-libjpeg-2.5.0 \
  /nix/store/875n0kqm46fnn985f8ajhhkp68qk3wac-python3.14-dicom2nifti-2.6.2-dist \
  /nix/store/391h5sy7k9hxrlkcmcg0ax1hg46d5l1l-python3.14-pylibjpeg-libjpeg-2.5.0 \
  /nix/store/76yi12rd9ykq8ryvjpqrclqz9r2l4bk8-python3.14-pylibjpeg-2.1.0-dist \
  /nix/store/jvp5kh71n3916w4i12h7p0c0kdg423m9-python3.13-heudiconv-1.5.1-dist \
  /nix/store/y9z689sjwhymkqcffmlx7gdw2d33ajs5-python3.13-dcmstack-0.9-unstable-2024-12-05 \
  /nix/store/8r1m8mhmha4c85i09mzx1qwm9qjmmhzv-python3.14-pylibjpeg-2.1.0 \
  /nix/store/2c4zz5xq479fw5p75ralcdcbrsiklxrm-python3.14-pylibjpeg-libjpeg-2.5.0-dist \
  /nix/store/p3wpb2l9dsdrpmp8ailagjm7np5c1b31-python3.13-heudiconv-1.5.1 \
  /nix/store/5zx7zj5vwqlm56bq69vcjr93zb2g05kb-python3.13-pylibjpeg-2.1.0-dist \
  /nix/store/10aw34gyi629yi0s3kkizrg8aknn9a7r-python3.14-heudiconv-1.5.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- python313Packages.dcmstack
- python313Packages.highdicom
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-libjpeg
- python313Packages.pylibjpeg-openjpeg
- python314Packages.dcmstack
- python314Packages.dicom2nifti
- python313Packages.dicom2nifti
- python314Packages.highdicom
- python314Packages.pylibjpeg
- python314Packages.pylibjpeg-libjpeg
- python314Packages.pylibjpeg-openjpeg
- python313Packages.heudiconv
- python314Packages.heudiconv

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- python313Packages.dcmstack
- python313Packages.highdicom
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-libjpeg
- python313Packages.pylibjpeg-openjpeg
- python314Packages.dcmstack
- python313Packages.dicom2nifti
- python314Packages.dicom2nifti
- python314Packages.highdicom
- python314Packages.pylibjpeg
- python314Packages.pylibjpeg-libjpeg
- python314Packages.pylibjpeg-openjpeg
- python314Packages.heudiconv
- python313Packages.heudiconv

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- python313Packages.dcmstack
- python313Packages.dicom2nifti
- python313Packages.heudiconv
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-libjpeg
- python314Packages.dcmstack
- python314Packages.dicom2nifti
- python314Packages.heudiconv
- python314Packages.pylibjpeg
- python314Packages.pylibjpeg-libjpeg
