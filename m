From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgedit-gfls: 0.5.0 -> 0.5.1
Date: Fri, 27 Nov 2026 11:54:53 +0000
Message-ID: <594051.c7217620695@nixpkgs.nixlore.dev>
In-Reply-To: <594051@nixpkgs.nixlore.dev>
References: <594051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594051#issuecomment-7217620695
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594051`
Commit: [`04329fe1de5c0bdbcb8b83804e295d12772ed291`](https://github.com/NixOS/nixpkgs/commit/04329fe1de5c0bdbcb8b83804e295d12772ed291) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04329fe1de5c0bdbcb8b83804e295d12772ed291..pull/594051/head))
Merge: [`1754f993ba196198b0b5c054840f1675030caa1c`](https://github.com/NixOS/nixpkgs/commit/1754f993ba196198b0b5c054840f1675030caa1c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45993816288/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jbvg4mzpcd3kk19vi8gdcs7liqxmwvhb-libgedit-gtksourceview-299.8.0-devdoc \
  /nix/store/gw66zjma7rknm43a10a0c0acfjx72wir-libgedit-gtksourceview-299.8.0-dev \
  /nix/store/s1zrlp3pmq8nv0mzs2nzz8gqac38na9i-libgedit-tepl-6.15.0 \
  /nix/store/1b95k99l84gpnbgh1agr0yrw23qncaw7-libgedit-gfls-0.5.1-dev \
  /nix/store/da1j80il54kcsna4yahyssq1hgzkdxbz-gedit-51.1 \
  /nix/store/2qy0z61xsdpp10mhyppahphlw1bfklyf-libgedit-gfls-0.5.1-devdoc \
  /nix/store/5pk1gsjny6xs7zdwppjlcy8rhlgj3gv1-libgedit-tepl-6.15.0-devdoc \
  /nix/store/rai30zvwzja4hxb9ysy19r26aimqqb8d-libgedit-gfls-0.5.1 \
  /nix/store/a46cgziz19k3va44hkgbmbpvbrfw4b45-libgedit-tepl-6.15.0-dev \
  /nix/store/yiygfmkc2nmn72zc8bhzy33pn16z5x95-gedit-51.1-devdoc \
  /nix/store/yjhsqwzyz7r0scli852q51dvz78afz4d-libgedit-gtksourceview-299.8.0 \
  /nix/store/ffian4y24hq2agkhwgjc6rcv34arbn2c-enter-tex-3.51.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xaizvcvxlgkcqf7rbcpc9rrgjipwnxym-libgedit-gfls-0.5.1-dev \
  /nix/store/dz4vpvg34z7gfa55b45s5lkyfkklsf09-gedit-51.1 \
  /nix/store/k8vdplx5fiqxa4zw0hhi8yy6h82cmvcs-libgedit-tepl-6.15.0-devdoc \
  /nix/store/rhphhrjc1kn790gcl937r3l21wy0bkyx-libgedit-gtksourceview-299.8.0-devdoc \
  /nix/store/rdmff9dr534pf7nc5spsdmzmlgn40ikx-libgedit-tepl-6.15.0 \
  /nix/store/ckma4jsgwspfbh4w94g55ias6am4ysas-libgedit-gfls-0.5.1-devdoc \
  /nix/store/4yzivwr2nd4rk1mwv29a3c5hfynyl797-libgedit-gtksourceview-299.8.0-dev \
  /nix/store/37ar6v2l7dzllprq567rgv734cczwd6c-libgedit-gfls-0.5.1 \
  /nix/store/cpvz9wcyjbjmncdp9fll0jfq2ky64aqp-libgedit-gtksourceview-299.8.0 \
  /nix/store/3m8b48df5jlw7bl7lzbjd94l8bxlasm7-enter-tex-3.51.0 \
  /nix/store/7gz342dqf9mzbns9dpyx2fwx5amcjk1p-libgedit-tepl-6.15.0-dev \
  /nix/store/b9adnr48y5f4gmiaf7bf616rcrkmmhk6-gedit-51.1-devdoc
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- libgedit-gfls
- libgedit-gtksourceview
- libgedit-tepl
- enter-tex
- gedit

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- libgedit-gfls
- libgedit-gtksourceview
- libgedit-tepl
- enter-tex
- gedit
