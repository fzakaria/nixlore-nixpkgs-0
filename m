From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: 5.11.0 -> 5.12.0
Date: Sun, 25 Oct 2026 00:05:00 +0000
Message-ID: <578104.c6391201862@nixpkgs.nixlore.dev>
In-Reply-To: <578104@nixpkgs.nixlore.dev>
References: <578104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578104#issuecomment-6391201862
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578104`
Commit: [`bf7dc4cb03435bb6cd43a4bfbbd590e9c5373df3`](https://github.com/NixOS/nixpkgs/commit/bf7dc4cb03435bb6cd43a4bfbbd590e9c5373df3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf7dc4cb03435bb6cd43a4bfbbd590e9c5373df3..pull/578104/head))
Merge: [`502cced9785856aa781cfbb16d07f210b9781404`](https://github.com/NixOS/nixpkgs/commit/502cced9785856aa781cfbb16d07f210b9781404)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40142114368/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9r246gzwqqmilqrk28vnhbfqwld6wk1j-ocaml5.5.1-nixtamal-2.3.0-lib \
  /nix/store/f74f5xik8dmbk9m9xmws8rvsgmnqk2jg-aws-lc-5.12.0-dev \
  /nix/store/mvzzrxxjxf5n8rzvl5pr1brgwqqq53sp-ocaml5.5.1-nixtamal-2.3.0-bin \
  /nix/store/arr58nm2cwycyx038xh71xdrk0ivq12i-luarocks-packages-updater-0.0.1-dist \
  /nix/store/axdvprdh3ydwmn395n1ma4h6n6fy02qx-pijul-1.0.0-beta.24 \
  /nix/store/fc7zabsbckh81gpk1nplfsa772gd5mpj-nix-prefetch-pijul-26.11 \
  /nix/store/hp706g8kldy7yzw8k1s3vh939fr84xni-rustical-0.16.7 \
  /nix/store/y7i5ml4y3nr83vdz2am1gsxcnssk51mz-ocaml5.5.1-nixtamal-2.3.0-data \
  /nix/store/d1idyb3cjznch6bsdyp9ans70vrlwpjr-nix-prefetch-scripts \
  /nix/store/i9pnvvljy426km66gar8ipzdhmnwb6ji-npins-0.5.1 \
  /nix/store/gdll2n6ilshzznznckm0irf6v2656yb5-luarocks-packages-updater-0.0.1 \
  /nix/store/9n8r19wpgq70vv1kwll66k2m0hvs02y4-aws-lc-5.12.0 \
  /nix/store/7cvyn4vfk84hsxs1b00gyab8p7858718-ocaml5.5.1-nixtamal-2.3.0-man \
  /nix/store/9s3ywxk65632s66n8ph9nfx6cssy645n-nix-update-source-0.7.0 \
  /nix/store/y1w59b7d4phi1299zzh6ys2khyin28ad-cabal2nix-2.21.3 \
  /nix/store/vwg947ggf2ly7np0n5aznq5s5i5xazw0-ocaml5.5.1-nixtamal-2.3.0 \
  /nix/store/0v9ss6c2zyshqcw0k2pqsk6rf48zlawp-jsonschema-cli-0.58.6 \
  /nix/store/95hwvsysj34nk1i66cayjj9fh6xbmm8b-ocaml5.5.1-nixtamal-2.3.0-doc \
  /nix/store/dg28f8qxn612dkjg96wrzikvd6z4qkn3-nix-update-source-0.7.0-dist \
  /nix/store/mnda4qmznkap5rzj6capjb6zh48zrjck-zola-0.23.6 \
  /nix/store/lanyrrj07012rxinmfz0zx4yy8hz8mqy-aws-lc-5.12.0-bin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b7cy2p6cf0ljifldii8s8fck3cgdlg46-luarocks-packages-updater-0.0.1 \
  /nix/store/vsdkh34bzaarc6lns7dfby8smj0w40kb-npins-0.5.1 \
  /nix/store/3jvi86kfxc192dkgfqclgdk36y11sxc8-nix-update-source-0.7.0-dist \
  /nix/store/4ilzjkyhnjv165d7y4pk86s48clx35iy-ocaml5.5.1-nixtamal-2.3.0-data \
  /nix/store/c8wkn2cd7lam8lrl4f3gq99k7m5aa62q-rustical-0.16.7 \
  /nix/store/sk0jz4bwp8kq0fjczffwpf9jc4kpz39h-ocaml5.5.1-nixtamal-2.3.0 \
  /nix/store/z3dsb1lgfkaz4380ihrzsxffx33wndb8-ocaml5.5.1-nixtamal-2.3.0-lib \
  /nix/store/fyy03d62kwi23cfqqwjmi2z3q6vxs5km-pijul-1.0.0-beta.24 \
  /nix/store/k9wgvxy88nm7hdgjghvpgbnn35l05j8v-nix-prefetch-scripts \
  /nix/store/3cgyar9ji9w30j71s7p6bd32am6gwryv-ocaml5.5.1-nixtamal-2.3.0-bin \
  /nix/store/d41d08p55p3plp3fqpwfqyc0fk4gp592-nix-update-source-0.7.0 \
  /nix/store/6yfkiwyn5k6mncrx6rvinc9izk694cl2-nix-prefetch-pijul-26.11 \
  /nix/store/97200shlpsdg0picrmyrx8hfmi9i4k1k-luarocks-packages-updater-0.0.1-dist \
  /nix/store/whz9k8wglpl8w3z8gnpkclg6k4bf91i6-ocaml5.5.1-nixtamal-2.3.0-man \
  /nix/store/b2z9f9wlbrl6bdhymdgddz8gbisk2jdg-aws-lc-5.12.0-dev \
  /nix/store/wdivr8yfqsayinxrs8c64iyaw8ivdfw6-cabal2nix-2.21.3 \
  /nix/store/xhkqk2bc3kd5q99kmy24mjqdg1hgha5d-aws-lc-5.12.0-bin \
  /nix/store/7mwffr2fbpd0srishnld5lnqb0nhcmjz-aws-lc-5.12.0 \
  /nix/store/24x3366nwikchi2vgwvq2r1sr9njpwvv-ocaml5.5.1-nixtamal-2.3.0-doc \
  /nix/store/78pdph5s56y53ygm8cc0am6wdvhj62nn-zola-0.23.6 \
  /nix/store/qgz8sx5aqhk4lig6q25v14x3pzh113n7-jsonschema-cli-0.58.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j9jxfg1k02kdhw49b2p818kvkzjf37j3-ocaml5.5.1-nixtamal-2.3.0-data \
  /nix/store/cca0hzzjvkagqzw795pll68cr0cspjn8-pijul-1.0.0-beta.24 \
  /nix/store/c41p44a8ddm3dxnp6xkkbzjq6klr1i00-zola-0.23.6 \
  /nix/store/r011lq6d7jlpdkagw3sldxqkgc3pcm0y-ocaml5.5.1-nixtamal-2.3.0-doc \
  /nix/store/zxcf00s40wf9n12139a3zrjvxlk62lcl-jsonschema-cli-0.58.6 \
  /nix/store/wzi2hqczlp5ydj20jjha03hyjgnmcrzp-rustical-0.16.7 \
  /nix/store/xy6x694hdrpnq6ns7hr4j64xjafhi6vr-aws-lc-5.12.0-bin \
  /nix/store/lg39wqa6psh9yggja5y7ky2i6h6afynk-luarocks-packages-updater-0.0.1-dist \
  /nix/store/q9a6px4dqx7ir4rfi8a3ilpxzcxj3i3w-luarocks-packages-updater-0.0.1 \
  /nix/store/6jci9m5rnvb1g16k3dg74zv9y2h5s43f-nix-prefetch-pijul-26.11 \
  /nix/store/xppzaa0v4ql66c1v67w76mgpl26bh1wc-nix-prefetch-scripts \
  /nix/store/9584l3bf1z9h2i2sj2cxfm3vzmqhyx29-nix-update-source-0.7.0-dist \
  /nix/store/ipigdkg7cz17vp703lgglnbrcbpf4gyc-aws-lc-5.12.0 \
  /nix/store/r00k9l334jq1miqgqjk3knqar0rfc6s0-ocaml5.5.1-nixtamal-2.3.0-lib \
  /nix/store/q43n1x5fiwwgzlxlam4wxijifxyff97r-aws-lc-5.12.0-dev \
  /nix/store/q9q8q1l22279q1yjwa0sxxwbp2brpx26-npins-0.5.1 \
  /nix/store/ilm347mmrdbgiv6qri1s469nw8833a17-ocaml5.5.1-nixtamal-2.3.0 \
  /nix/store/iskhdxzc6wh2kh1kiy3cm1992xknm2ff-nix-update-source-0.7.0 \
  /nix/store/r457fjyzx3ialcvv6p8sh0pp50n8pb23-ocaml5.5.1-nixtamal-2.3.0-bin \
  /nix/store/yw60s855ncnb9hlf3gdmfn1vcs8s9s11-ocaml5.5.1-nixtamal-2.3.0-man \
  /nix/store/63mikva20v3iv3ymqh9lqs7in41ssb92-cabal2nix-2.21.3
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- aws-lc
- jsonschema-cli
- nix-prefetch-pijul
- nix-prefetch-scripts
- nix-update-source
- cabal2nix
- npins
- pijul
- rustical
- zola
- luarocks-packages-updater
- nixtamal

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- aws-lc
- jsonschema-cli
- nix-prefetch-pijul
- nix-prefetch-scripts
- nix-update-source
- cabal2nix
- npins
- pijul
- rustical
- zola
- luarocks-packages-updater
- nixtamal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 12 packages built:

- aws-lc
- cabal2nix
- jsonschema-cli
- luarocks-packages-updater
- nix-prefetch-pijul
- nix-prefetch-scripts
- nix-update-source
- nixtamal
- npins
- pijul
- rustical
- zola
