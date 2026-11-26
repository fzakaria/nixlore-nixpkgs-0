From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libresidfp: 1.2.3 -> 1.3.0
Date: Thu, 26 Nov 2026 02:28:21 +0000
Message-ID: <593117.c7180835228@nixpkgs.nixlore.dev>
In-Reply-To: <593117@nixpkgs.nixlore.dev>
References: <593117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593117#issuecomment-7180835228
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593117`
Commit: [`b19c37079b017edb209c4ce8d9a4ae20a0698304`](https://github.com/NixOS/nixpkgs/commit/b19c37079b017edb209c4ce8d9a4ae20a0698304) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b19c37079b017edb209c4ce8d9a4ae20a0698304..pull/593117/head))
Merge: [`c1930eeae9fe25304870115a29098e71aef96f59`](https://github.com/NixOS/nixpkgs/commit/c1930eeae9fe25304870115a29098e71aef96f59)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45740698265/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hlmwbn4chhs6n5x22v51dmyka6ygkp8a-libsidplayfp-3.1.2 \
  /nix/store/p5x9bjfdlg7wq2yl12prqgdw8slzg4xi-qmplay2-qt6-26.06.27 \
  /nix/store/bs0agm5vsgrmrpdrzk8amy6xy5xypaim-libresidfp-1.3.0 \
  /nix/store/44j61validwvyrdaiw8bjnajs7jiyd7q-qmplay2-qt5-26.06.27 \
  /nix/store/ad1b271w3ns4qb480m7mip87cdp98v6w-libsidplayfp-3.1.2-dev \
  /nix/store/0g6savlh5p8w3sk2rlizlhcyw2q7il6x-libsidplayfp-3.1.2-doc \
  /nix/store/5f2wngrxxv1cf66k3w0vn3rlnzjdm5wa-sidplayfp-3.2.3 \
  /nix/store/zb3p1kp8xzwcn7fl8aisn8s01bn7f7i1-libresidfp-1.3.0-dev \
  /nix/store/x2zn0618zmidp9wsbvclhwzld1k7xjd0-audacious-4.6.2 \
  /nix/store/banzjw66d4icjbwkfn3s9gi590a20wp1-qmmp-2.3.3 \
  /nix/store/i7ajpqdavr474p7zjs8kvswxwnb1qf6i-libresidfp-1.3.0-doc \
  /nix/store/711fq2q1ypyiicg74s84179q0n1l6r8i-audacious-plugins-4.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/faa1jz1g7hcp37vpa64pv0gawp5xw190-qmplay2-qt6-26.06.27 \
  /nix/store/ny9g19g12rcancsf25fxg4f34p5j2wch-libresidfp-1.3.0 \
  /nix/store/28lnili3y03n38lg4kq17lhbl4winm97-sidplayfp-3.2.3 \
  /nix/store/5d9kvvr83wyiz3pg9j1rbv48vpsanj23-libsidplayfp-3.1.2-dev \
  /nix/store/kl1vxlmn147sklff4dqvd763js0gm5gr-audacious-4.6.2 \
  /nix/store/pp72s3iv148pwacrbpz71lsnjlnaj1ip-libresidfp-1.3.0-dev \
  /nix/store/p6yrfn0yk72pd2hc61znl913wwhd4jld-libsidplayfp-3.1.2 \
  /nix/store/51k974q9n5z43wsfc8w1nga7xjmlf3q3-qmplay2-qt5-26.06.27 \
  /nix/store/081jg9c2ygflyd5pbpwk98sg69hpm7zn-qmmp-2.3.3 \
  /nix/store/pz62p5h11ifs5vpi6gpwsxsv5s1mzqjj-audacious-plugins-4.6.2 \
  /nix/store/4f4gww3sacamkkmva5vfkrsf0vfdyjih-libsidplayfp-3.1.2-doc \
  /nix/store/0jh97ccpvzdigz1cf4xdrdlj3fzmcljn-libresidfp-1.3.0-doc
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pa69yybkkdbq9an8mbc193cj5rinhd05-libsidplayfp-3.1.2 \
  /nix/store/rl3hplmbggpc3h10614agl9l11x5djj9-libsidplayfp-3.1.2-doc \
  /nix/store/pgnn206c47av753s3n9dhml0c7pkqxpf-libsidplayfp-3.1.2-dev \
  /nix/store/xwfjk7nbx13kqrhyvdlv8pf10iainp60-libresidfp-1.3.0-doc \
  /nix/store/w7mx29dywlq0ggz468nyhq2kn9dl4598-libresidfp-1.3.0 \
  /nix/store/nkn9wliddb0cjlm15hzd8gfydf4bscjh-libresidfp-1.3.0-dev \
  /nix/store/5090m9f1p4nzd9jdpixrz41vzr9xxm2z-sidplayfp-3.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- libresidfp
- libsidplayfp
- qmmp
- qmplay2 (qmplay2-qt6)
- audacious-plugins
- audacious
- sidplayfp
- qmplay2-qt5

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- libresidfp
- libsidplayfp
- qmmp
- audacious-plugins
- audacious
- qmplay2 (qmplay2-qt6)
- sidplayfp
- qmplay2-qt5

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- libresidfp
- libsidplayfp
- sidplayfp
