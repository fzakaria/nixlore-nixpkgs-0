From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcloudproviders: 0.4.1 -> 0.4.2
Date: Wed, 11 Nov 2026 13:24:38 +0000
Message-ID: <585733.c6797027392@nixpkgs.nixlore.dev>
In-Reply-To: <585733@nixpkgs.nixlore.dev>
References: <585733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585733#issuecomment-6797027392
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585733`
Commit: [`5e4eb273c8ec5a1f5b9afc8176a00a27cf047678`](https://github.com/NixOS/nixpkgs/commit/5e4eb273c8ec5a1f5b9afc8176a00a27cf047678) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e4eb273c8ec5a1f5b9afc8176a00a27cf047678..pull/585733/head))
Merge: [`d6745c3094c45a495de1ae673dbee200750b9d2e`](https://github.com/NixOS/nixpkgs/commit/d6745c3094c45a495de1ae673dbee200750b9d2e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43024949342/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9m329aq2k8lqfmg973lkb2mlns6dpjz2-cinnamon-gsettings-overrides \
  /nix/store/rm3bllq9hd6vmbz0vwg6yd28rb5wyic7-python3.14-nautilus-open-any-terminal-0.8.3-dist \
  /nix/store/6w47hws47flf21wyalsvrvgcpiqcnvi7-libcloudproviders-0.4.2-devdoc \
  /nix/store/ch02mi9sbcdkvdzcda9qnzlpgc259fmz-themechanger-0.12.1 \
  /nix/store/x4kg8ajwpg7n6m3qawq5wjd5jchf0aik-gnome-shell-extension-desktop-icons-ng-ding-102 \
  /nix/store/9q3y60zsk1p2jsc9cq206585vi3gx5xj-gnome-shell-extension-gtk4-desktop-icons-ng-ding-147 \
  /nix/store/6r89ns99y6fk97bzjagmqd3j3n0ryp5z-dropbox-cli-2024.04.17-nautilusExtension \
  /nix/store/r4yphzg8cq7xwa9kkzyn8cmpv3dq5zg0-python3.14-nautilus-open-any-terminal-0.8.3 \
  /nix/store/shrpanxc0bkpkm1flyj2d492bav4vzix-nautilus-python-4.2.0-dev \
  /nix/store/bmm6xln6s9sp88gj32dx20n31hwhmcwr-dropbox-cli-2024.04.17 \
  /nix/store/f7l46ws0q2ij4160zcw5kzm8vg1lgd60-papers-51.0-dev \
  /nix/store/qdq9grkkvfwma0bb9cb7mwr2i8lnyrmh-nautilus-51.0.1 \
  /nix/store/lbfgaybk2swdkclkgyq8h6dg0cp546n1-papers-51.0 \
  /nix/store/kz0bdgqisqj948g7768517fzbjma8mqc-nautilus-open-in-blackbox-0.1.1 \
  /nix/store/ziz3w4926xlshgcckf34yizmr5vbdrq2-nemo-fileroller-6.6.0 \
  /nix/store/kirmd9inf89wxnwnas319j454v5mca0w-papers-51.0-devdoc \
  /nix/store/y16ij101plqcjgcdd8s0mc97sq0alc7n-gnome-terminal-3.60.0 \
  /nix/store/m7bc0jm589fix1fyjsah6kbp9ihf8ji1-nautilus-51.0.1-devdoc \
  /nix/store/4l38hwz4pv1acrkw0hwqr0xhd707jwwq-file-roller-contract-0-unstable-2021-02-22 \
  /nix/store/n2cj6bji3s2xswz51y5mcs6hc9rv3syr-nautilus-python-4.2.0-doc \
  /nix/store/pswk38aygnh7ilb78qn5d08blkgy6xz5-nextcloud-client-35.0.3-dev \
  /nix/store/q8lscklrfsp58v4kl93r0pfyz9g7vm73-sushi-51.0 \
  /nix/store/rbz103l2aviwhfq69ikvm2h3z1zm81l7-libcloudproviders-0.4.2 \
  /nix/store/a5wi06wp091aprg0dy3jpblc019kqcjl-nextcloud-client-35.0.3 \
  /nix/store/4r54bpl9lxbbvcz5bkd5p5nklvpwdi6m-nautilus-python-4.2.0-devdoc \
  /nix/store/w66wqkwclyq2d67q410vxl6b8n30ds8i-elementary-files-7.3.3-dev \
  /nix/store/2sdwyfigr7qwil9hm3jl79j90mz01c3v-Collision-3.14.0 \
  /nix/store/qkw67wcmpis6lay2q45d78y31g7whppq-libcloudproviders-0.4.2-dev \
  /nix/store/v0aallbv7ryv2cxbxd7dwji6qcxkg1dh-insync-nautilus-3.9.5.60024 \
  /nix/store/l4zgb0ykmqixi71jasg141h33y9w4l11-eiciel-0.10.1 \
  /nix/store/n2m9myp0gklfbgr5cn949gm262ra306y-nemo-with-extensions-6.6.4 \
  /nix/store/h7sygqb6943v2i4nck4mfpixbcchc5w0-elementary-files-7.3.3 \
  /nix/store/waqjbz2lmksmbzjak72rxscziicdnal5-eiciel-0.10.1-nautilusExtension \
  /nix/store/nnip97w1wm40a5d6s6qgaigcqa9d55yh-file-roller-44.7 \
  /nix/store/wqd12lhxmzai70hplj68862knvdv1395-code-nautilus-0-unstable-2024-09-11 \
  /nix/store/l44svrzc1pk5jp9yp53zpc7dmjknpyi6-pantheon-tweaks-2.6.0 \
  /nix/store/xlpxpabvylx3n5nbb2j4lf8fb4p121kb-nautilus-51.0.1-dev \
  /nix/store/z41xpi5cxjn31w7r674lqgz8zkka9yvd-nautilus-python-4.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kwm6nzrc7d12mb9a94i9b1lb97p4jhxa-nextcloud-client-35.0.3-dev \
  /nix/store/pgn6hszy617x3p8g3h97iq484rdy1zvb-eiciel-0.10.1 \
  /nix/store/k04lp30jpm768iql6miv7ly443958rxl-nautilus-python-4.2.0 \
  /nix/store/fanpmqjsi41bgf56wxvs6b864yr8x8nn-papers-51.0 \
  /nix/store/qws05gpfr78y050dqdd9qf47xv19iz7i-python3.14-nautilus-open-any-terminal-0.8.3-dist \
  /nix/store/k84zqsyi33bdl46fvhlripl5mwd637wv-libcloudproviders-0.4.2-dev \
  /nix/store/75sd72fh5vj4b7rdzdwf8i73xbz45b4b-pantheon-tweaks-2.6.0 \
  /nix/store/7vc3vds536l99bqzflh7cn1d2j4xa9q1-elementary-files-7.3.3 \
  /nix/store/zb29h9fr1dsaszgr8phhv5fs38dqdzds-nautilus-open-in-blackbox-0.1.1 \
  /nix/store/60dn82ahyqa9mb817lsdzamx4bs0vkkl-nemo-with-extensions-6.6.4 \
  /nix/store/c9c60jbksk8jcb573wn4xh8ldk7n2vh3-nautilus-51.0.1-dev \
  /nix/store/c9izhys99yzn9z2jzkl5ha752n2lwkzg-elementary-files-7.3.3-dev \
  /nix/store/nwa3pyhxla1y194gf3p3zcjrbk7qgkbr-nautilus-python-4.2.0-dev \
  /nix/store/p3wb38fbvxc3bq240fpcwfjjxxa9a1g1-nextcloud-client-35.0.3 \
  /nix/store/1r30pgcn9702jxw36n2gbj629n0j83yx-cinnamon-gsettings-overrides \
  /nix/store/bkzaqs1pc1rm2kxwlnc9a1vbzrkbkkjj-nautilus-python-4.2.0-doc \
  /nix/store/h5q95ishywq71azz71i7f68ybzfm4wvy-file-roller-contract-0-unstable-2021-02-22 \
  /nix/store/h4ln1gnqlzj59qlmcgyr256by4bvcrgs-gnome-shell-extension-desktop-icons-ng-ding-102 \
  /nix/store/8dyngvy7j96zzrm1hm0plxmnwcwc04zj-gnome-terminal-3.60.0 \
  /nix/store/fvg84i8l1d5jg01mkd31vf4vlck6ban7-Collision-3.14.0 \
  /nix/store/634rxh5gcb33gk51yrwimv9agdl60jh8-libcloudproviders-0.4.2-devdoc \
  /nix/store/05pnssvzl3rjxmqgxlgpn0cqm884vnhi-themechanger-0.12.1 \
  /nix/store/sljh4xmzka1m3zrxipqd6d3glqairbmv-libcloudproviders-0.4.2 \
  /nix/store/fd66ff3czigi361kq38qdii2y7zwdx91-papers-51.0-dev \
  /nix/store/82n0lzaazg4aj2hbrd77r0ggmw1kmb6f-sushi-51.0 \
  /nix/store/vq3jzrb0aiqy0mnb4y8yys9i8044842l-papers-51.0-devdoc \
  /nix/store/9ra35y7qqgwkb6fmrzj73hp8f27wv3ak-nemo-fileroller-6.6.0 \
  /nix/store/yfamdca3n7gbyz0p0q9h87lsi5hf0w0f-file-roller-44.7 \
  /nix/store/9rjjpdidhgvz92064x6y14bpyrym6x4c-nautilus-51.0.1-devdoc \
  /nix/store/4f652s7h97wrzp4i2mws6gq3xqv9113r-gnome-shell-extension-gtk4-desktop-icons-ng-ding-147 \
  /nix/store/79v9s455nw7affc9mhxq7hq4rhxfv5i8-code-nautilus-0-unstable-2024-09-11 \
  /nix/store/yc997kwfqbfxy0aspby2fh97jlm66vq4-nautilus-51.0.1 \
  /nix/store/500w07x19vcpkgznh37rhpk5q76dnizw-eiciel-0.10.1-nautilusExtension \
  /nix/store/7rga2i04mq1vqj8v0bypp4vbyni7xk8z-python3.14-nautilus-open-any-terminal-0.8.3 \
  /nix/store/hqv27siva1689zqf66zvgn3pvzak4853-nautilus-python-4.2.0-devdoc
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gnwpr15x568mbbjh7950p1cw3i1dvf78-libcloudproviders-0.4.2-devdoc \
  /nix/store/na1jwj3ynpvc58js96grayigbqc8m5j0-libcloudproviders-0.4.2 \
  /nix/store/pinsk69fa6xgzdcnv43j80qfq234cyy7-libcloudproviders-0.4.2-dev
```
---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- code-nautilus
- dropbox-cli
- eiciel
- file-roller
- gnome-terminal
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- insync-nautilus
- libcloudproviders
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- collision
- nemo-fileroller
- nemo-with-extensions
- pantheon-tweaks
- pantheon.elementary-files
- pantheon.file-roller-contract
- papers
- nextcloud-client
- sushi
- cinnamon-gsettings-overrides
- themechanger

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- code-nautilus
- eiciel
- file-roller
- gnome-terminal
- collision
- gnomeExtensions.desktop-icons-ng-ding
- libcloudproviders
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- nemo-fileroller
- nemo-with-extensions
- pantheon-tweaks
- pantheon.elementary-files
- pantheon.file-roller-contract
- papers
- sushi
- nextcloud-client
- cinnamon-gsettings-overrides
- themechanger

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libcloudproviders
