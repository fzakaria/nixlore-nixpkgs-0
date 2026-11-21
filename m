From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiostream: 0.8.1 -> 0.8.2
Date: Sat, 21 Nov 2026 23:57:41 +0000
Message-ID: <591059.c7071217205@nixpkgs.nixlore.dev>
In-Reply-To: <591059@nixpkgs.nixlore.dev>
References: <591059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591059#issuecomment-7071217205
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591059`
Commit: [`55609c14346fdfb7aff2f0ad077101efb7e5a88f`](https://github.com/NixOS/nixpkgs/commit/55609c14346fdfb7aff2f0ad077101efb7e5a88f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55609c14346fdfb7aff2f0ad077101efb7e5a88f..pull/591059/head))
Merge: [`19e79f7cfadcc5326459df39f670a254c7951626`](https://github.com/NixOS/nixpkgs/commit/19e79f7cfadcc5326459df39f670a254c7951626)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44963292240/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ci0pf840958kf0d98jn6waw51pwqwpl3-python3.14-aiostream-0.8.2-dist \
  /nix/store/sl89gifsydyyfjlqz03wz0ymwyb7121p-python3.13-vdirsyncer-0.21.0-dist \
  /nix/store/jz4grjnxqwk4pplk1rifg2gcls5x185c-khal-0.14.1-man \
  /nix/store/vv25sskm6lbp7k18wa6p4znl0c2hdwhn-python3.13-aiostream-0.8.2-dist \
  /nix/store/scrjs0816z9q7idmhx2fvl0gir1q09qg-khal-0.14.1-dist \
  /nix/store/4skk5xqki7h518j9kfx9ycwhkrx8vfan-khal-0.14.1-doc \
  /nix/store/4n1jzixxcc3kzhh45hjq1mfh2mdl1jyx-khal-0.14.1 \
  /nix/store/2bs474yarb048kqvs2a1n8ycgwqs253a-python3.14-aiostream-0.8.2 \
  /nix/store/64c0h33h86lgm1b0cqmv6rfsilhwghar-python3.13-vdirsyncer-0.21.0 \
  /nix/store/cyxykkb1lig34xvb98sd600yppb6hl5r-python3.14-vdirsyncer-0.21.0-dist \
  /nix/store/dig4gg6sa9m8gzz523gjl8sfnjh7zc8p-python3.14-vdirsyncer-0.21.0-dist \
  /nix/store/gaxicmlj2948ca356gg9wnx0a04dlbnr-python3.14-vdirsyncer-0.21.0 \
  /nix/store/7hd210j5nrc08qmz4ndfrsqd0ygc3lpb-python3.13-aiostream-0.8.2 \
  /nix/store/3p9p6gxz7bbmi1pzpwcshqnx9dxsgn9x-python3.14-vdirsyncer-0.21.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lk5w17niy21zr85px3aygx1wp50hr4h4-python3.14-aiostream-0.8.2 \
  /nix/store/zw88scv451sr6pgvv4sfv30ysrp0m0v6-python3.14-aiostream-0.8.2-dist \
  /nix/store/rmyp2z0il8h57crd3xxha23a3m5hvd56-khal-0.14.1-man \
  /nix/store/jvzn5dl0r72hhy1h61a8pmcp3sax6fmi-python3.14-vdirsyncer-0.21.0 \
  /nix/store/lp0k5s3s082p3ylc4lav5as5991jbhia-khal-0.14.1-doc \
  /nix/store/dvxgrpbsaxvdhmzl73q00yfwvy0jdlhm-python3.13-vdirsyncer-0.21.0 \
  /nix/store/afjs11ca4jszkigg5m6jn9lxgwdan7ja-python3.13-aiostream-0.8.2 \
  /nix/store/6m40a3jlhl2wfypx77dj34kclqi29g3x-khal-0.14.1 \
  /nix/store/bck99351b0fg6rvfawms4kpxi8f25irf-python3.13-aiostream-0.8.2-dist \
  /nix/store/i273al4f945yw3n9sj6vj9pnzaqngrfg-khal-0.14.1-dist \
  /nix/store/frclqdybxf6zl75qraj66cxs60n41yka-python3.14-vdirsyncer-0.21.0 \
  /nix/store/lrw43cs90izf81fplhwhf5w2cwv6i134-python3.14-vdirsyncer-0.21.0-dist \
  /nix/store/h5p4cwv3g171322r3fyfkbpp86b9rdmd-python3.13-vdirsyncer-0.21.0-dist \
  /nix/store/k130s2i9sz54j3yck6cvblqvrh596b50-python3.14-vdirsyncer-0.21.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hd886rpvd2gfyh2jm95jgsrhkj1xz1hn-python3.14-aiostream-0.8.2 \
  /nix/store/3z0ilb8r1zax12x5irwrngdnfsy7l8qz-khal-0.14.1-man \
  /nix/store/fkyf89bmc17bwfrg4gw9zi14gwryh2vb-khal-0.14.1-dist \
  /nix/store/vhipnshgaq1jg9w2jvczhi506l9yxl6x-python3.13-vdirsyncer-0.21.0 \
  /nix/store/1n3f44l741gzkiyh39r4dwx0v27sc5y2-python3.14-vdirsyncer-0.21.0-dist \
  /nix/store/81almdqma47m1djrvx8w9gazmxxq7y2p-python3.13-aiostream-0.8.2 \
  /nix/store/kdl902afm6fjr0p0cb591jhf6afydgsy-python3.14-vdirsyncer-0.21.0 \
  /nix/store/z2bdy2d3bcf0y887srn44yh809vxp4kq-khal-0.14.1 \
  /nix/store/bcrrvqxkifkn2kz9b0y4p7h89wzph305-python3.13-aiostream-0.8.2-dist \
  /nix/store/4h155ndncd9fxqj2jqdgkcpwaii5igs7-python3.13-vdirsyncer-0.21.0-dist \
  /nix/store/kf40sgrai368l0avz9qxrx82rxzw196y-python3.14-aiostream-0.8.2-dist \
  /nix/store/62z37a4jx52scxsb7vkspi68scz2pyq8-python3.14-vdirsyncer-0.21.0 \
  /nix/store/05k3q42ggybvy23ai3nr9p695i0d0ify-khal-0.14.1-doc \
  /nix/store/0ayjh7ravri5g6y292r3a7assh7in3xl-python3.14-vdirsyncer-0.21.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.aiostream
- python314Packages.aiostream
- python314Packages.vdirsyncer
- vdirsyncer
- khal
- python313Packages.vdirsyncer

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.aiostream
- python314Packages.aiostream
- python314Packages.vdirsyncer
- vdirsyncer
- python313Packages.vdirsyncer
- khal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- khal
- python313Packages.aiostream
- python313Packages.vdirsyncer
- python314Packages.aiostream
- python314Packages.vdirsyncer
- vdirsyncer
