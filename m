From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdeltachat: 2.66.0 -> 2.67.0
Date: Tue, 03 Nov 2026 05:01:15 +0000
Message-ID: <582434.c6595875061@nixpkgs.nixlore.dev>
In-Reply-To: <582434@nixpkgs.nixlore.dev>
References: <582434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582434#issuecomment-6595875061
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582434`
Commit: [`bd6f64bbb44f5776011afdec122e234ddc97e561`](https://github.com/NixOS/nixpkgs/commit/bd6f64bbb44f5776011afdec122e234ddc97e561) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd6f64bbb44f5776011afdec122e234ddc97e561..pull/582434/head))
Merge: [`e5ab408281ce940133ee045a497af2ca493b719a`](https://github.com/NixOS/nixpkgs/commit/e5ab408281ce940133ee045a497af2ca493b719a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41577674721/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vz4apzskjqbfi9bh40pzjgwdrl5nikha-python3.14-deltachat-rpc-client-2.67.0 \
  /nix/store/sy11lbw7i7i3zm1rbs4c9g66ybr13hgp-deltachat-repl-2.67.0 \
  /nix/store/drqiaaf5gb2j4fb085jg6njcpayq0g94-python3.14-deltachat2-2.58.0-dist \
  /nix/store/7zr8a5j8wp779lp42172czb9nls3rrpl-python3.14-deltachat-rpc-client-2.67.0-dist \
  /nix/store/6ynzxday7i0dnlh58qrmlf42i74qk0qp-parla-0.10.6 \
  /nix/store/lvk4gf8wpvk6mq4h9lfhpf3npsp4waxj-arcanechat-tui-0.12.0-dist \
  /nix/store/x0a7fmdmsm6ybk9imyg1b6slqv4ysrsi-python3.14-deltachat-2.67.0 \
  /nix/store/3fr0a4qxp8qgxm6i7w9w17awas3rpslg-python3.13-deltachat2-2.58.0 \
  /nix/store/9yxsgzcwvwp8z1ckzglcacskfsr92n7f-python3.13-deltachat2-2.58.0-dist \
  /nix/store/qp75fkxhaq9lm6zx3x9p7gqfw2d3i6z5-deltachat-rpc-server-2.67.0 \
  /nix/store/f9x4r9g64ln8bak606c1gjfi9xpwsr44-python3.14-deltachat-2.67.0-dist \
  /nix/store/bm2sp65yfqslq9f6ppbj45dfi10y17ha-python3.13-deltachat-rpc-client-2.67.0-dist \
  /nix/store/snzp5syimrxd6578c5lra2dcc59mb53z-arcanechat-tui-0.12.0 \
  /nix/store/vflq75pzdb077s8957k91wdyr3h9jasg-python3.13-deltachat-rpc-client-2.67.0 \
  /nix/store/3h63sck0wc07rclhvlz4s5v8m2zsdcyg-python3.13-deltachat-2.67.0-dist \
  /nix/store/c16ypv86xpyw0wyl7mxhj6qg51dx3n2j-libdeltachat-2.67.0 \
  /nix/store/883267q3d91vlm3b7sq73l7qinvv8ymb-python3.14-deltachat2-2.58.0 \
  /nix/store/5mwh1fmp9i971jh5x1qlyzigh5dlvzk8-python3.13-deltachat-2.67.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/31hylwc0np90f1360733qwnw467ix7m2-python3.13-deltachat-2.67.0-dist \
  /nix/store/ibywrr3vv8pssqg0yvqyncnyykqrh6n8-arcanechat-tui-0.12.0-dist \
  /nix/store/yyb7kzaj9nvj587d4rxdw9cvxv313g8d-python3.13-deltachat2-2.58.0 \
  /nix/store/7xsh2sibkc555894zxd6km7w9lhab6kf-python3.14-deltachat2-2.58.0 \
  /nix/store/gnwqcsdfzhg1f6ps797qygb1yxqnshys-python3.13-deltachat2-2.58.0-dist \
  /nix/store/7v0prnc0hmnfj3zjisnrrxc19mmby8db-python3.13-deltachat-rpc-client-2.67.0-dist \
  /nix/store/2ywg0bwpp4c50w1cs937jg48v84f7njc-deltachat-rpc-server-2.67.0 \
  /nix/store/qqs1sbwmy9ib2ykcx1vvb9rvzd0hwghw-libdeltachat-2.67.0 \
  /nix/store/c0x949syknv8gzfgh8cgw6qxlma3x7w7-parla-0.10.6 \
  /nix/store/w4jzrgwrkp4d1g4cl9i64kiim0zkdbbv-python3.13-deltachat-rpc-client-2.67.0 \
  /nix/store/5s6k7xl6yzg7ksxpaa854g8f1kqyrrxy-arcanechat-tui-0.12.0 \
  /nix/store/z1krszi4n8v92d4jbxl5jya6pwv6wfid-python3.14-deltachat-2.67.0 \
  /nix/store/8b9x2p50xrnz99lylcx11kjahia9c1v6-deltachat-repl-2.67.0 \
  /nix/store/jhdj5pgcn3g3vh8g8qqlnyvnpmwpy91c-python3.14-deltachat-rpc-client-2.67.0 \
  /nix/store/g16myvbrh3hrij46ng2ifns1gsfdf0ry-python3.14-deltachat-2.67.0-dist \
  /nix/store/03ycs80incinihg5janizfqfiydqsbr4-python3.13-deltachat-2.67.0 \
  /nix/store/wiqdhr8izfgg940gsz8s79m4k6kpgkj3-python3.14-deltachat2-2.58.0-dist \
  /nix/store/q8c291vbldygrj3mg4b3c7hsbmxk2l9k-python3.14-deltachat-rpc-client-2.67.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hpsd6zsggxrnxzwf3hlwqhf5j1xm23ga-python3.14-deltachat-rpc-client-2.67.0 \
  /nix/store/6mab3d6kgy7732maqhkn5bzjx6yssygc-python3.13-deltachat2-2.58.0 \
  /nix/store/gpp3dr5zhfqmxb11xjcc9l9kbmvzay5v-libdeltachat-2.67.0 \
  /nix/store/szbw5ia0bmbl8vw00gz0qprvvv7z6j8l-arcanechat-tui-0.12.0-dist \
  /nix/store/9zbgncwppa4clsia16ks71yar8lk76m0-python3.14-deltachat2-2.58.0-dist \
  /nix/store/03skibmwrfb3x1aj92hjx4pxf38ri2r6-python3.13-deltachat-rpc-client-2.67.0-dist \
  /nix/store/qnn7kwxkdiyqn2zcyd3jv7g05l74b7ba-deltachat-repl-2.67.0 \
  /nix/store/x235bwrnhqg6lpx14mzxnhbix16b9fjb-arcanechat-tui-0.12.0 \
  /nix/store/gfv2p4qlcrqap6ryzpnh2y234vrl2aac-python3.14-deltachat2-2.58.0 \
  /nix/store/qd7gkigzz55s36kqyg26wniqg36w4h72-python3.13-deltachat2-2.58.0-dist \
  /nix/store/2byz5n85fxirz3dsd305j2axyb03jj1x-python3.14-deltachat-2.67.0 \
  /nix/store/0dgia27ng1rg4y1xx7d0lndywhsahxbi-python3.14-deltachat-rpc-client-2.67.0-dist \
  /nix/store/9mlpvsrfrv0k9ydr1jmaj7zffnkais0d-deltachat-rpc-server-2.67.0 \
  /nix/store/5i34drhgnl1id5zikh5q6d6nhz3d67s9-python3.13-deltachat-rpc-client-2.67.0 \
  /nix/store/7xvc0gy9q82pwsir4sgrbv4ifzgw0nz4-python3.13-deltachat-2.67.0 \
  /nix/store/nlddavrnpj2wyd88jzzag8prwqzqghyw-python3.13-deltachat-2.67.0-dist \
  /nix/store/cmam4ybrdikmb4vckzzb5hr8i5x6qzlw-python3.14-deltachat-2.67.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- deltachat-rpc-server
- deltachat-repl
- libdeltachat
- python313Packages.deltachat
- python313Packages.deltachat-rpc-client
- python313Packages.deltachat2
- python314Packages.deltachat
- python314Packages.deltachat-rpc-client
- python314Packages.deltachat2
- arcanechat-tui
- parla

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- deltachat-rpc-server
- libdeltachat
- deltachat-repl
- python313Packages.deltachat
- python313Packages.deltachat-rpc-client
- python313Packages.deltachat2
- python314Packages.deltachat
- python314Packages.deltachat-rpc-client
- python314Packages.deltachat2
- arcanechat-tui
- parla

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- arcanechat-tui
- deltachat-repl
- deltachat-rpc-server
- libdeltachat
- python313Packages.deltachat
- python313Packages.deltachat-rpc-client
- python313Packages.deltachat2
- python314Packages.deltachat
- python314Packages.deltachat-rpc-client
- python314Packages.deltachat2
