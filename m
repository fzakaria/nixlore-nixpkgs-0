From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.patiencediff: 0.2.19 -> 1.0.2
Date: Sun, 25 Oct 2026 02:33:28 +0000
Message-ID: <576244.c6392502548@nixpkgs.nixlore.dev>
In-Reply-To: <576244@nixpkgs.nixlore.dev>
References: <576244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576244#issuecomment-6392502548
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576244`
Commit: [`8bf0e09cee2b9a4f57236a59eb0580074e85381c`](https://github.com/NixOS/nixpkgs/commit/8bf0e09cee2b9a4f57236a59eb0580074e85381c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8bf0e09cee2b9a4f57236a59eb0580074e85381c..pull/576244/head))
Merge: [`253a17c1a9a3010f66d31ddde3caefef3514e20e`](https://github.com/NixOS/nixpkgs/commit/253a17c1a9a3010f66d31ddde3caefef3514e20e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40152489403/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c9hay0c1alazx1fx6a3s7krigw2z30j5-python3.13-check-manifest-0.51-dist \
  /nix/store/hpmjykkx6v3k848s7q5m6f7h1i6921lw-nix-prefetch-bzr-26.11 \
  /nix/store/2mmmkjc0sddmfbvipx0lp097v16djm38-flatpak-builder-1.4.10-doc \
  /nix/store/pmhx4vcdd9lb5hqd0qpc9a3iw7g1yyq8-python3.13-check-manifest-0.51 \
  /nix/store/62bpfs92jxc88n6nwk4vppaivxq2cjk7-flatpak-builder-1.4.10-man \
  /nix/store/6plzsfqis2lbbjhc7szyy8gl84607k3n-vcs2l-1.1.7 \
  /nix/store/clxdmvfvl91rwy9n016kxsn0nmji95pw-hydra-0-unstable-2026-10-08 \
  /nix/store/h3j89fci47jk2vjbakd50bi2ay3dy7sf-luarocks-packages-updater-0.0.1-dist \
  /nix/store/c0gbcn6fq8m6afbc2wmfdkihw5b9dvrz-flatpak-builder-1.4.10-installedTests \
  /nix/store/cwvanlnjwmln7yfjhwvlshm61rsaghqq-python3.13-breezy-3.3.21 \
  /nix/store/5g4xk3rbqha6a9wh5298xawi363cq8al-python3.14-patiencediff-1.0.1 \
  /nix/store/wgj14pyhslppcg2anic2prnhw79yjipr-hydra-0-unstable-2026-10-08-doc \
  /nix/store/fn0a43h26sprdki1kj3yg4z077qn80z6-python3.13-breezy-3.3.21-dist \
  /nix/store/fagxc2chx18546w4al7r5qb5qrlqzzps-python3.14-check-manifest-0.51-dist \
  /nix/store/gw8mcdvvksyc1b7fa80j1gcwx9f9ccs6-python3.14-breezy-3.3.21 \
  /nix/store/6x8dgklx0kyy5gr5i1p3r5v7d9jhvv8v-nix-prefetch-scripts \
  /nix/store/kl9dki3f4d2lg337l0p5k13ar6l6ik2k-luarocks-packages-updater-0.0.1 \
  /nix/store/6983mcpklrsp0cfrrklznpvarx79mr9b-python3.13-patiencediff-1.0.1 \
  /nix/store/17xpkc13dsn4blsmyvz5v32m6wr0hyh3-python3.14-breezy-3.3.21 \
  /nix/store/ci7ys9d9hjbmqzx0kb15wms23krqsscl-devpi-client-7.2.1 \
  /nix/store/l1m9c8cysl4rhqr4lqgvzg8xw0va31zj-python3.13-patiencediff-1.0.1-dist \
  /nix/store/7ybmm3s6ryv037l08rwl0g69l3h8vrya-python3.14-patiencediff-1.0.1-dist \
  /nix/store/7q83ksxckz18jxg0i19gkfdgjn8w20px-devpi-client-7.2.1-dist \
  /nix/store/9ywn071c6hkmpfdi6r0r2q3s9azih0iv-silver-platter-0.8.4 \
  /nix/store/s9759yyzv216y589bf90szhl6d1mda6y-nix-update-source-0.7.0 \
  /nix/store/2r9xz36zsf9r15y5jdzi5mcvy7ccwvy3-cabal2nix-2.21.3 \
  /nix/store/y92f53fpdh4k3p6n4ifzh4hyaf4wcv06-vcs2l-1.1.7-dist \
  /nix/store/s3rq94sjiwcmmrgx57b55q3kxxmzhnq4-flatpak-builder-1.4.10 \
  /nix/store/3v7hgx6sws9a75q83xhji3jkf3qihfgi-nix-update-source-0.7.0-dist \
  /nix/store/ng4zzsr9lfcp5wynrs46yiqz2z9qlndx-python3.14-breezy-3.3.21-dist \
  /nix/store/lb28ild1i23gn433pz66a76lcqli5ci2-python3.14-check-manifest-0.51 \
  /nix/store/kz8bdk41gq5p5ylcphy7prgdl832255j-python3.14-breezy-3.3.21-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9fb59amryly6qvjbzzcdwjn6p7x9cnvc-python3.13-breezy-3.3.21-dist \
  /nix/store/qcck9pmcvm8ljsmqffbpycflv1vljacd-python3.13-patiencediff-1.0.1 \
  /nix/store/pnyv78d4fsgidifhy7z7b85wgd6g841v-luarocks-packages-updater-0.0.1 \
  /nix/store/07g20f531nq796f20gcdxhm4jbvndflb-python3.13-breezy-3.3.21 \
  /nix/store/ldsk4js33ih0srkx67dr1snqa53aflwh-flatpak-builder-1.4.10-man \
  /nix/store/b4sz96hgqkldbgm05q6wb035crj96rlh-python3.13-check-manifest-0.51-dist \
  /nix/store/7x4bjnh6cwy71zpdxyn0w6d224vmhldc-vcs2l-1.1.7 \
  /nix/store/34nmbjs3dynj546apnvsi30lfm5a5978-nix-update-source-0.7.0-dist \
  /nix/store/nxbf1j5jgmpwgs3qgw6zhjnal62vwsld-flatpak-builder-1.4.10 \
  /nix/store/gc8v8gg1l2aaqissscsq2njsd88ff8vb-python3.13-patiencediff-1.0.1-dist \
  /nix/store/b6alm7p9ap6bcif7hszrj3s3862aiybm-flatpak-builder-1.4.10-doc \
  /nix/store/218dcgwir196yw1sv6sq6l395jqb392n-python3.14-breezy-3.3.21-dist \
  /nix/store/kf8jyf5hw54nlmc1f4lcar05d5s7yh0m-vcs2l-1.1.7-dist \
  /nix/store/6qrfj0k9c96brhm6yx68jxd3m9r4jwv5-devpi-client-7.2.1 \
  /nix/store/npfcp5lnv7xg4b3ximaqg84ga4xamjhq-python3.14-patiencediff-1.0.1 \
  /nix/store/2qvh1i2y1arkwrnml7wr8qydqk3c3knd-nix-prefetch-bzr-26.11 \
  /nix/store/6qky08ml7fsb26l3pvbhzzqi9kb3xdp1-nix-prefetch-scripts \
  /nix/store/zhbgawwg1mcm85v19cqr9hhsjwpm1qvk-hydra-0-unstable-2026-10-08-doc \
  /nix/store/6qcfj3x16p91agx26k2m0f9zd8vpwpw5-python3.14-check-manifest-0.51 \
  /nix/store/a163g53vrkffkhiag278jcj8c4ma17zd-nix-update-source-0.7.0 \
  /nix/store/ryy1xl6jf4zyr6x7bf063q02nwjy99yy-python3.14-breezy-3.3.21 \
  /nix/store/f65wn3mjigmxcnk4qz94aq3jm9r615g7-luarocks-packages-updater-0.0.1-dist \
  /nix/store/hc7p3pyc1lw7i6ixjbvvnd93s5pc3m3n-devpi-client-7.2.1-dist \
  /nix/store/jb69z2w4jhsj8rf1z1jvqpdzx1n7r244-flatpak-builder-1.4.10-installedTests \
  /nix/store/azag1xwrj49yynpj37mifv5sp1cln6g0-python3.14-breezy-3.3.21-dist \
  /nix/store/fcnk8qp9hmxvnyip62qpar1kdyicbd0f-cabal2nix-2.21.3 \
  /nix/store/r4hncbhfm0vgw7s68w5p62f9i8yybdad-hydra-0-unstable-2026-10-08 \
  /nix/store/qqajw6mkawx0m9l320i19hgc6dps5vnb-python3.13-check-manifest-0.51 \
  /nix/store/4wq4n5pyf0q92xwx04kd68pz2x5vxl83-python3.14-patiencediff-1.0.1-dist \
  /nix/store/vkr81ic37pc8xdsbnzf2ffxfyizppfvk-python3.14-breezy-3.3.21 \
  /nix/store/g24m1sspiay3r97viv4qhk5wn3lwpa1q-python3.14-check-manifest-0.51-dist \
  /nix/store/1nhkdqw8ghx43m7wc7lfba2ji4pr4yxs-silver-platter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/al3ngzg6h10krsrzvzaz6vzp97hcln8l-python3.13-check-manifest-0.51-dist \
  /nix/store/ibwvwh2y2p2z8dpnxrv9yx1hq46lhnv1-python3.14-breezy-3.3.21 \
  /nix/store/38yxgckqlrk3g3w1vgw1bhnbfddrpp37-python3.14-breezy-3.3.21-dist \
  /nix/store/smw7mzq7vxdznapsnlh03rlpq3hnmvaw-python3.13-breezy-3.3.21-dist \
  /nix/store/23g1azrghnmsmgnfknzkzmq3imkanyak-python3.13-patiencediff-1.0.1-dist \
  /nix/store/9br3mkh4wr33gf1z0csvcaadw5z33sis-python3.14-breezy-3.3.21 \
  /nix/store/9vc5888alxf6cxxkmn1l1xwgw8d6fmgd-python3.14-patiencediff-1.0.1-dist \
  /nix/store/3pg3vqrmrbngqazgr056qq436gkr484m-python3.14-breezy-3.3.21-dist \
  /nix/store/m4g7qsjhjc52vzz1lcd4y2lsaajq4i24-python3.13-breezy-3.3.21 \
  /nix/store/cvq2vhajbic0qg3l6qm1d4glcdk53ypc-python3.14-patiencediff-1.0.1 \
  /nix/store/hxyp1vpq7wnv9cpzly9yiy3bbp54nbwb-devpi-client-7.2.1 \
  /nix/store/i8wfz1ivnl0cmyx3xv8nj5afrb7b2f43-vcs2l-1.1.7 \
  /nix/store/6r0avwgphzfrk26p22x8z49mn9ckaw9i-vcs2l-1.1.7-dist \
  /nix/store/qigrsv0vd5ly74w5hs7jcvw1gaa7aw17-luarocks-packages-updater-0.0.1-dist \
  /nix/store/240fan5xw4jg4wrq20pfa1qbkxyq2aca-python3.14-check-manifest-0.51 \
  /nix/store/4p18dlsdrzbg7nc4ll270b5b7f7i965q-luarocks-packages-updater-0.0.1 \
  /nix/store/7ph0nnr19z0k8n96qlaa4xvj55djk6s0-python3.13-check-manifest-0.51 \
  /nix/store/yda5sc9q2a2zckndf2fh2hr8w1wgfsdg-nix-prefetch-scripts \
  /nix/store/bxxp6xd0arrwsa28k79y11k2k0mgpsvs-nix-update-source-0.7.0-dist \
  /nix/store/bxc7xbmgc38kgc7xxwrh3pxl1qc2s0in-nix-prefetch-bzr-26.11 \
  /nix/store/qrr3ly2yn02cdf4arpzxbvzcpn57kgk0-python3.14-check-manifest-0.51-dist \
  /nix/store/xfxw7vj12sm942bsw751b0rs2vbx6w4g-python3.13-patiencediff-1.0.1 \
  /nix/store/r6kmwy6zy0cm78jsvnj87377sghlacvx-devpi-client-7.2.1-dist \
  /nix/store/najhx9axdzq5hlwz4kp2v3n6h0kxrsxi-silver-platter-0.8.4 \
  /nix/store/6lv1pipwpmrnpyhvysfbzdaxwnb4z5vr-nix-update-source-0.7.0 \
  /nix/store/x2vn8v4l74yx2sv6324k6940b9y0b309-cabal2nix-2.21.3
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.silver-platter
- python313Packages.silver-platter

  :white_check_mark: 17 packages built:

- devpi-client
- breezy
- cabal2nix
- luarocks-packages-updater
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- flatpak-builder
- hydra
- python313Packages.patiencediff
- python313Packages.breezy
- python313Packages.check-manifest
- python314Packages.check-manifest
- python314Packages.patiencediff
- silver-platter
- vcs2l
- python314Packages.breezy

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.silver-platter
- python314Packages.silver-platter

  :white_check_mark: 17 packages built:

- breezy
- devpi-client
- cabal2nix
- flatpak-builder
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- luarocks-packages-updater
- hydra
- python313Packages.patiencediff
- python313Packages.breezy
- python314Packages.check-manifest
- python314Packages.patiencediff
- silver-platter
- vcs2l
- python314Packages.breezy
- python313Packages.check-manifest

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.silver-platter
- python314Packages.silver-platter

  :white_check_mark: 15 packages built:

- breezy
- cabal2nix
- devpi-client
- luarocks-packages-updater
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python313Packages.breezy
- python313Packages.check-manifest
- python313Packages.patiencediff
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.patiencediff
- silver-platter
- vcs2l
