From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resvg: 0.49.0 -> 0.50.0
Date: Thu, 12 Nov 2026 19:48:07 +0000
Message-ID: <587008.c6834205607@nixpkgs.nixlore.dev>
In-Reply-To: <587008@nixpkgs.nixlore.dev>
References: <587008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587008#issuecomment-6834205607
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587008`
Commit: [`7024c8b6ca91a6c8a46ec8f441335eb2818ae13b`](https://github.com/NixOS/nixpkgs/commit/7024c8b6ca91a6c8a46ec8f441335eb2818ae13b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7024c8b6ca91a6c8a46ec8f441335eb2818ae13b..pull/587008/head))
Merge: [`199022f36967a8af25de22eade918652f068ac3f`](https://github.com/NixOS/nixpkgs/commit/199022f36967a8af25de22eade918652f068ac3f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43257053450/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/82bfq4gm6xh34s5mbav7jb9ivkfvv0d9-yazi-26.9.1 \
  /nix/store/w70g1715ywx79rynz624b1v14jjicclk-fuzzel-1.15.0 \
  /nix/store/5ypar45z4nawgwswm6bpd1nnl4rs7xw4-python3.14-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/zyy1fks0p6m08h0y193gdacqvfbw5gdp-openshot-qt-3.5.1-unstable-2026-07-23-dist \
  /nix/store/mwms4rr4zi0kzgj44bx7ygccd5a9s9rz-python3.14-nanoemoji-0.16.0 \
  /nix/store/pr2vb6wj2chrvbdckllahg8vhqwmpvqi-python3.14-gftools-0.10.8-dist \
  /nix/store/593b6k35jvjz0mhk6zbr197sn5a71ccs-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/2npbb8dmzj18msl9kvyg3wr3b5adfg9q-resvg-0.50.0 \
  /nix/store/fja60b5xiaxr39n0w433jp9x4x9qf3x2-martian-mono-1.1.0-webfont \
  /nix/store/9555phm1k1z8icc5mgzlrcl05ac3i3pd-caelestia-shell-2.5.0 \
  /nix/store/c78g29wwilv3rsqxxjfjmnii2p2kq8mx-python3.14-nwg-clipman-0.2.8 \
  /nix/store/fkpf9jxigprq2k4mkrbqhdccdl4awxdn-stowaway-1.0.1 \
  /nix/store/1932y2n97m78wi1n26iq4y3jm6sl43di-raffi-0.26.0 \
  /nix/store/sg6p62d5xcy4cvalpqbk70y5jb5qxc9a-python3.14-gftools-0.10.8 \
  /nix/store/bwgrzyhk0j4kaywn50ryfna00rw18b8y-python3.13-nanoemoji-0.16.0 \
  /nix/store/jmhw2vb6l1s7vvh0q70yw7sfw6bz3rjf-jetbrains-mono-2.304 \
  /nix/store/kb359q8pvfn03607lvsfysv3lajn79kh-openmoji-17.0.0 \
  /nix/store/n8v55l39xnx5gliwrj0jal7b745y64pl-libopenshot-1.1.1 \
  /nix/store/15vk6kn605miwr8p9y7yas67yp2b8fds-openshot-qt-3.5.1-unstable-2026-07-23 \
  /nix/store/m5yplz8h1zyyw2py27rs57bgb2kwd2pd-python3.13-notobuilder-0-unstable-2026-10-12 \
  /nix/store/f5sfp2aimsafac5dfg77mpxp11613wxj-python3.14-nanoemoji-0.16.0 \
  /nix/store/27fsv01y6yq1ssprlkn3mr7n0vk6j5aq-python3.14-nwg-clipman-0.2.8-dist \
  /nix/store/20417d3j5nipljp7dp6q6izzaspjj2gq-caelestia-cli-1.1.3-dist \
  /nix/store/4p5ji03lbpfn46bk0fzw6k2i0vgbf5q6-caelestia-cli-1.1.3 \
  /nix/store/pkd89115811lfbciwl8r9fvi6d9jnqcn-gerbolyze-3.2.0 \
  /nix/store/v3cvfvhxm29q0x9q4g045dwg68jmgvzf-serenityos-emoji-font-0-unstable-2025-05-31 \
  /nix/store/jv2mwshwvdrbg6d62vijkxwhbr78wdgq-cliphist-0.7.0 \
  /nix/store/g8knk944mj2kv3lqdnra1v0aph85f0i6-python3.14-gftools-0.10.8-dist \
  /nix/store/87zijd0s4bwxzdcwx515ad02gn4jv7b9-python3.13-gftools-0.10.8 \
  /nix/store/vxjhyrsnm5wgjr9fpgln6ckckdhyp3jg-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/zs5y28jmy5y4mir5vcmcy2910y0f35jm-openmoji-17.0.0 \
  /nix/store/ms9kysd209kg2q1lc0690abjpwrf43j6-python3.13-nanoemoji-0.16.0-dist \
  /nix/store/6j586hdc7v4bb6msaa5440vgn76xd1cw-previewqt-6.0 \
  /nix/store/n6p1vmik2mmcni0wlfasn7p0gmvlhp70-jetbrains-mono-2.304-webfont \
  /nix/store/p1bf3mbf67cngnzsdhngv39x7hd7xmfm-convertx-0.20.0 \
  /nix/store/ghgmwikpd5p1lrl0vzllky22xqvi5dny-python3.13-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/yry4m67imj800l7g9d40vanghxml823q-martian-mono-1.1.0 \
  /nix/store/m888jv7v1bfmk2k7r1j3gnqx64w0yf8f-python3.13-gftools-0.10.8-dist \
  /nix/store/l6rvd9j85jkhsn3xaav50ryq3jk7q4vs-python3.14-notobuilder-0-unstable-2026-10-12 \
  /nix/store/n6r2pb3x8ncnfdd13grbb6rw53vchws7-gerbolyze-3.2.0-dist \
  /nix/store/gim1x5980vpf065j6ycb5a33kj3iy1vw-python3.14-gftools-0.10.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ipdi227cihc14g5p79rwbn7k2mnf6nkc-cliphist-0.7.0 \
  /nix/store/xsdlkxm1rpl7iqj4jdk40iivd7w04wpp-martian-mono-1.1.0-webfont \
  /nix/store/z6dvbvkm694clwmrhxvig1fdr2qkqdka-jetbrains-mono-2.304 \
  /nix/store/2adv95nzw6ns9zhghhhc0hh7lgdv9d5f-python3.13-nanoemoji-0.16.0-dist \
  /nix/store/69hj8kflvx4w5174zpn4y2v7jw12ks89-caelestia-cli-1.1.3-dist \
  /nix/store/8qzr8ybpxqpb3vqdlivr71c4vqbq67dn-yazi-26.9.1 \
  /nix/store/f9k0wn9cacvpfw7hf7bip6xfy7m9dfbd-openmoji-17.0.0 \
  /nix/store/s9bbg0va95lzhyl6grj4i3zxik8s0h2p-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/5c33xpg7mk0h79j60aqkdbm7fyirjlhc-python3.14-nanoemoji-0.16.0 \
  /nix/store/5a59gb5yq9j50brxh5vrxwgfmpmvl0ww-resvg-0.50.0 \
  /nix/store/m2kgf2wwpa3brzlk4l1rvr779cb6cf34-stowaway-1.0.1 \
  /nix/store/npqn6vaxkq7smbhj0pjf5iqpq9fwv2nh-fuzzel-1.15.0 \
  /nix/store/bp8bissr1p2lsa0l5xqgs9cl0i79gm6y-python3.13-gftools-0.10.8 \
  /nix/store/0cidlc6jwnlcfqqgn0xv002q0h186q9j-raffi-0.26.0 \
  /nix/store/9sinbmc1qw8wzkjw3vhbxz34qpdppcw8-jetbrains-mono-2.304-webfont \
  /nix/store/qvsyzfsswyccc8hj82yxbkpd6gl3ly89-gerbolyze-3.2.0-dist \
  /nix/store/5szhc4b5qbfy86rin3d66afx79c9zg3p-serenityos-emoji-font-0-unstable-2025-05-31 \
  /nix/store/gy2zyl78k7xgd5ibjhchsnyz4mb7hvng-python3.14-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/6rwnwdcaim7bcqv6p1f07lsmzb8frs8n-python3.14-gftools-0.10.8-dist \
  /nix/store/f5kmd9vj55fpyfp4iy8cm4k2i7iqqr29-python3.14-notobuilder-0-unstable-2026-10-12 \
  /nix/store/67dh2k2618a44kmzdwavxvcvdwkw3w9r-openshot-qt-3.5.1-unstable-2026-07-23 \
  /nix/store/i32ycg7acfhfl1f798qqqrivdwqmbrzf-martian-mono-1.1.0 \
  /nix/store/v0wgdaf0c5cw5fj2hsw8grvra17v0nx2-python3.14-gftools-0.10.8 \
  /nix/store/ijl6zk9vm7zq29ji0yrv14ci0km4ap50-caelestia-shell-2.5.0 \
  /nix/store/avsllrvr5zbj0d6w33ykzh3b3a5absc7-convertx-0.20.0 \
  /nix/store/95xljvrna632fqs9f51fpi0pnk0dfckh-python3.14-nanoemoji-0.16.0 \
  /nix/store/48ygp1ivk68wl6wfzwls2c2502mfik54-libopenshot-1.1.1 \
  /nix/store/fa0c9lkv0qlg3gz27h15s2b1ygsgxzkc-previewqt-6.0 \
  /nix/store/wcc7j4bpnajs17izkhk5zhw7g2xrgw11-openshot-qt-3.5.1-unstable-2026-07-23-dist \
  /nix/store/h6pm6i30k1wvnzlgkmkk18pa6bqpd4pl-python3.13-notobuilder-0-unstable-2026-10-12 \
  /nix/store/qw8f9vl30f21pc1wnygv69bhf5fhzcjd-python3.13-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/wnbzdzw1wh7syyz9c05rfdn8d13fw8y8-python3.14-gftools-0.10.8 \
  /nix/store/wwzk11vcqwarcvnwg1dfv63qg305dr2r-python3.14-gftools-0.10.8-dist \
  /nix/store/7jp0hg8irvz77448n8j39iw61xwrn0qa-gerbolyze-3.2.0 \
  /nix/store/zb3s9wvb0kwr4fb2iw1pbzsflb5yib4q-openmoji-17.0.0 \
  /nix/store/8r9l0368vhfnpl5i1r6ayr0hm92qiw0f-python3.13-nanoemoji-0.16.0 \
  /nix/store/frnxjafba42pcgn1jchw0xjdx7xy9qb7-python3.14-nwg-clipman-0.2.8-dist \
  /nix/store/m3vdlf92k503vcjq9d829zyp6s09pci0-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/x0hhv64fl68kkjr6srqir2gwpyrnz0wd-caelestia-cli-1.1.3 \
  /nix/store/rhrn71449862ggidhxcgrb71ynl1dy3y-python3.13-gftools-0.10.8-dist \
  /nix/store/2hp3nacy0wabyw3mjzlva75m3w2615dm-python3.14-nwg-clipman-0.2.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/849b04c5az6sv2fdcyzfqj2zypd8c3zj-serenityos-emoji-font-0-unstable-2025-05-31 \
  /nix/store/gss3fpqq6jn5mxp3cjfmlzcfpdlpa7db-python3.14-gftools-0.10.8-dist \
  /nix/store/dn2lqzj8217br12qlzzhgkcvwzgdcrr1-martian-mono-1.1.0 \
  /nix/store/rk5nbs1cpacpqryzn0qfrfwc12hfyk4s-python3.14-notobuilder-0-unstable-2026-10-12 \
  /nix/store/4rlddf86klfzijz1g22hjl1mxpk1b4hw-python3.13-nanoemoji-0.16.0-dist \
  /nix/store/gmz2n42bzp4kbmsv2mdxq0dr06ym2qdb-python3.13-notobuilder-0-unstable-2026-10-12 \
  /nix/store/40lm0irp2r8969akjs3g96wx5ynrnlq4-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/jppd3765nfpqd6a40qixg22gp5ay289d-resvg-0.50.0 \
  /nix/store/60j8gcn0axfj225smsimxhv4nb8limiw-jetbrains-mono-2.304-webfont \
  /nix/store/r0zk5n48g9dsf330z4zxvk9c5jp8fplq-stoat-desktop-1.5.4 \
  /nix/store/z2w3d7sgskdlxcmghakjx83iivpqxnf2-openmoji-17.0.0 \
  /nix/store/4xizr1lsxskbjv0zw1wz38k60w0hp8rh-openmoji-17.0.0 \
  /nix/store/icgqvp3xscm1b823jpzkr12m7w7pmaar-python3.14-gftools-0.10.8 \
  /nix/store/l99fcax0ymb5xjqfwzry7hmyiw3g6f3q-python3.13-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/kg9f3d1rh80cjyppjszzjlbzfcn37wn2-python3.14-gftools-0.10.8 \
  /nix/store/6n91hm0xfrl9byqlpmfk4631dky0581k-python3.14-nanoemoji-0.16.0 \
  /nix/store/c0y8cm67hf0sc6si31jf0x0vzj9hwkyy-martian-mono-1.1.0-webfont \
  /nix/store/5dg3bhnwz7w0gzrhdwg016vrb0vyc61a-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/pliy8p0va5xflghb3mj5g3vra4dvqjxp-python3.14-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/f8s87ylwxzah1rdf13yd03w3m83ak10m-python3.13-gftools-0.10.8 \
  /nix/store/gx6yc43xvij5l7ryvyayrq164vqsajgc-python3.13-nanoemoji-0.16.0 \
  /nix/store/m4x8x3cgakyrzpp85rijd210xxhfm9vi-jetbrains-mono-2.304 \
  /nix/store/ngln0lb3pzbgckfk90r3n6rz3r411lmj-python3.13-gftools-0.10.8-dist \
  /nix/store/xk24a0273g5qsggildk3x0g1wijl0fbl-yazi-26.9.1 \
  /nix/store/l13bn5mkm8rx1zbx1jsv2ysga0xjv8w0-python3.14-nanoemoji-0.16.0 \
  /nix/store/8yrlwb4bpbw6l511fw1scnycbsk4ijzh-python3.14-gftools-0.10.8-dist
```
---
### `x86_64-linux`

  :white_check_mark: 27 packages built:

- cliphist
- caelestia-cli
- fuzzel
- gerbolyze
- caelestia-shell
- gftools
- jetbrains-mono
- martian-mono
- nanoemoji
- nwg-clipman
- openmoji-black
- openmoji-color
- libopenshot
- openshot-qt
- previewqt
- python313Packages.nanoemoji
- python313Packages.gftools
- python313Packages.notobuilder
- python314Packages.nanoemoji
- python314Packages.gftools
- raffi
- resvg
- serenityos-emoji-font
- stowaway
- yazi
- python314Packages.notobuilder
- convertx

---
### `aarch64-linux`

  :white_check_mark: 27 packages built:

- cliphist
- caelestia-cli
- fuzzel
- caelestia-shell
- gerbolyze
- gftools
- jetbrains-mono
- libopenshot
- nanoemoji
- nwg-clipman
- openmoji-black
- openmoji-color
- martian-mono
- openshot-qt
- python313Packages.gftools
- python313Packages.nanoemoji
- python313Packages.notobuilder
- python314Packages.gftools
- python314Packages.nanoemoji
- previewqt
- raffi
- resvg
- python314Packages.notobuilder
- stowaway
- yazi
- serenityos-emoji-font
- convertx

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- libopenshot
- openshot-qt

  :white_check_mark: 16 packages built:

- gftools
- jetbrains-mono
- martian-mono
- nanoemoji
- openmoji-black
- openmoji-color
- python313Packages.gftools
- python313Packages.nanoemoji
- python313Packages.notobuilder
- python314Packages.gftools
- python314Packages.nanoemoji
- python314Packages.notobuilder
- resvg
- serenityos-emoji-font
- stoat-desktop
- yazi
