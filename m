From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentype-feature-freezer: 1.32.3 -> 1.32.4
Date: Tue, 24 Nov 2026 04:39:06 +0000
Message-ID: <592376.c7122214012@nixpkgs.nixlore.dev>
In-Reply-To: <592376@nixpkgs.nixlore.dev>
References: <592376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592376#issuecomment-7122214012
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592376`
Commit: [`2d2bed309b57cfcbdc45d5553536c2b837b4658c`](https://github.com/NixOS/nixpkgs/commit/2d2bed309b57cfcbdc45d5553536c2b837b4658c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d2bed309b57cfcbdc45d5553536c2b837b4658c..pull/592376/head))
Merge: [`95abb10c9a719bd0d8e51ce5f5a1eb57e814fac1`](https://github.com/NixOS/nixpkgs/commit/95abb10c9a719bd0d8e51ce5f5a1eb57e814fac1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45326067264/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jn492j1nw6p00n6am6r516hs8slbzfqi-martian-mono-1.1.0 \
  /nix/store/v9xpj52hwbxgqbkibrmqhnhv6f3dhkcd-python3.13-gftools-0.10.8-dist \
  /nix/store/wzv4hfjs6s97zwsrx31h8xd3z0rkbxym-python3.14-gftools-0.10.8-dist \
  /nix/store/nn3f53080l8qpkhykcxa81lnyn0gdbd6-python3.14-gftools-0.10.8 \
  /nix/store/bh2bsnqzgnb361piy6iayka48sp1v899-jetbrains-mono-2.304 \
  /nix/store/qiyqrvr715654g6fchhdrbnl06jplr16-python3.13-opentype-feature-freezer-1.32.4-dist \
  /nix/store/a1hgzdi79rffvhcfr5nz7ggy1smdp0cl-jetbrains-mono-2.304-webfont \
  /nix/store/8vyvb3d1cqw4p79fj0wapz5knha47dmq-python3.14-opentype-feature-freezer-1.32.4-dist \
  /nix/store/pm2mmaglps4wrb9r8p0rvliw6ckvzpbm-python3.14-gftools-0.10.8-dist \
  /nix/store/lv17fqf8vwpbbbkmpq5wjhgxrckbq0a5-python3.13-opentype-feature-freezer-1.32.4 \
  /nix/store/kvxdwf0whvwb3viy03d3wsnwvb4ai6z5-python3.13-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/i0x788arfy9yigxv1224zir0lsy0my2r-python3.13-gftools-0.10.8 \
  /nix/store/s2yy3nglwd09400g18qsnqllwc7kq63z-martian-mono-1.1.0-webfont \
  /nix/store/q7cqliq6z2l00fdpbqw39fvy98kb3kql-python3.13-notobuilder-0-unstable-2026-10-12 \
  /nix/store/b9yna9axi42xiai7gj09620nqlvmm341-python3.14-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/xwq6lywsjf9lr9f0pymyq9vwn9crp835-python3.14-gftools-0.10.8 \
  /nix/store/bm0q57i8s9qrq6sm9w73qxjsvyy4n5h1-python3.14-notobuilder-0-unstable-2026-10-12 \
  /nix/store/yaq845azp3rl139929s87mv10ksj9yhy-python3.14-opentype-feature-freezer-1.32.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3kkv5idqx4i9sb1narmqc0hyhr5mmqxh-python3.14-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/p7g6ij4bqgnh6b6ygbv41xjply48i21p-python3.13-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/jgwsmql0dfvzgj28vppa0g1jdcc75rz6-python3.14-opentype-feature-freezer-1.32.4 \
  /nix/store/9a99cfanhxigp5qpxgalxxr246wmbqad-martian-mono-1.1.0 \
  /nix/store/wbsy2j17izd5wyqwmahfg9k7q6va1n53-python3.13-notobuilder-0-unstable-2026-10-12 \
  /nix/store/mplzy3jb9pswxfdsa10w15rsxdkhyhah-python3.14-opentype-feature-freezer-1.32.4-dist \
  /nix/store/608bzwjzi6666y9njazf05zac5772siv-python3.13-opentype-feature-freezer-1.32.4 \
  /nix/store/7nqmz9jxn21jhv6a3f3x3j5zcw67zng3-martian-mono-1.1.0-webfont \
  /nix/store/bqqbcjqvmvh4yqss4fql84xb84mqamxb-python3.14-notobuilder-0-unstable-2026-10-12 \
  /nix/store/5h92xl84bravhh3idgn7f01r4xc6l6dk-python3.13-gftools-0.10.8-dist \
  /nix/store/ijs1qcw7diwcvvk2h80zr9hlq0b79px1-python3.14-gftools-0.10.8 \
  /nix/store/pkc42ispf65k8z48v6pzwd72j0hm7pcp-python3.14-gftools-0.10.8-dist \
  /nix/store/jr5nxaizb6lgcfjp8v6324p82nvjyxxm-jetbrains-mono-2.304 \
  /nix/store/70mmf6dldw9qbcj26wpv0hl9npwd5iw3-jetbrains-mono-2.304-webfont \
  /nix/store/wmyqgrknw90ivxc8xxk3s8nwndlwjik7-python3.14-gftools-0.10.8 \
  /nix/store/larq4fnwqldg0zbsnplys2ia984j49mx-python3.13-gftools-0.10.8 \
  /nix/store/w5sxqsy3yrfdv6dr01m82zxy99bq8zxc-python3.13-opentype-feature-freezer-1.32.4-dist \
  /nix/store/6i6pmdd5x9f5zm70d7d7972whqwk0wrv-python3.14-gftools-0.10.8-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/28nd6l4rswcv70vxrqy9ha152wksjmqg-python3.14-gftools-0.10.8-dist \
  /nix/store/f09gi7kzpxicvvr284njmc21d3dk32y0-martian-mono-1.1.0 \
  /nix/store/i92jd0k77ccxw9jy803fhr53qmm7b1is-python3.13-opentype-feature-freezer-1.32.4-dist \
  /nix/store/zrvrnc8ya9fyaz0z23d1bk2axxlhsycm-python3.14-notobuilder-0-unstable-2026-10-12 \
  /nix/store/6y721p5bhl8alfw6sd90wj7dlhp25dkg-python3.13-notobuilder-0-unstable-2026-10-12 \
  /nix/store/c4x9j8mmnqp18k1sd767ivfw3yzan2s9-jetbrains-mono-2.304-webfont \
  /nix/store/w18d3jk8pqg8jr6gilwyfzl0mj16d9cs-python3.14-gftools-0.10.8 \
  /nix/store/7qzaqsw6wn5xm0lx563jqhzhcbkb9yxx-python3.13-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/6y9qljxn1pdm6y7nlm0hnfrgk7fybihf-python3.14-gftools-0.10.8 \
  /nix/store/1fkh46qr65vkk9dqn37g9zq2kmmj6x2z-python3.14-opentype-feature-freezer-1.32.4 \
  /nix/store/gzhi20vbv0mhxzkss45549d3mdxr9dah-martian-mono-1.1.0-webfont \
  /nix/store/n2vskmwp0fs4jy8dhvsrhl7yybr0njlv-python3.14-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/ywvzgix76dymgj3r1sd1bw1c4dzvf7vr-python3.13-opentype-feature-freezer-1.32.4 \
  /nix/store/gk0h0fl5jsjp9kkqmnnijaav7kdabr6f-python3.13-gftools-0.10.8 \
  /nix/store/snv98hwhl1v083jgg6v62dz7n79556hb-jetbrains-mono-2.304 \
  /nix/store/9ils8q8yrvs3vnix9hc5whhqcdihcvla-python3.13-gftools-0.10.8-dist \
  /nix/store/69nymkl0lq8gyjckj4dpxmzq085rs910-python3.14-opentype-feature-freezer-1.32.4-dist \
  /nix/store/14w409kxidk5dsm4h7j20c33qk4iyi5c-python3.14-gftools-0.10.8-dist
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- gftools
- jetbrains-mono
- martian-mono
- python313Packages.opentype-feature-freezer
- python314Packages.gftools
- python314Packages.notobuilder
- python314Packages.opentype-feature-freezer
- python313Packages.gftools
- python313Packages.notobuilder

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- gftools
- martian-mono
- jetbrains-mono
- python313Packages.opentype-feature-freezer
- python314Packages.gftools
- python314Packages.notobuilder
- python314Packages.opentype-feature-freezer
- python313Packages.gftools
- python313Packages.notobuilder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- gftools
- jetbrains-mono
- martian-mono
- python313Packages.gftools
- python313Packages.notobuilder
- python313Packages.opentype-feature-freezer
- python314Packages.gftools
- python314Packages.notobuilder
- python314Packages.opentype-feature-freezer
