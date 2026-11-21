From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tree-sitter-sql: 0.3.11 -> 0.3.13
Date: Sat, 21 Nov 2026 22:02:09 +0000
Message-ID: <591430.c7069893094@nixpkgs.nixlore.dev>
In-Reply-To: <591430@nixpkgs.nixlore.dev>
References: <591430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591430#issuecomment-7069893094
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591430`
Commit: [`0e1abeb5fba01fb2cda31567717010eb99703b77`](https://github.com/NixOS/nixpkgs/commit/0e1abeb5fba01fb2cda31567717010eb99703b77) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e1abeb5fba01fb2cda31567717010eb99703b77..pull/591430/head))
Merge: [`dca4e457fcb5571eff093491bd94ff6c849ec206`](https://github.com/NixOS/nixpkgs/commit/dca4e457fcb5571eff093491bd94ff6c849ec206)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44953247499/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/px54zihml5p5fbb4fk44m17gf4v9ih48-posting-2.11.2-dist \
  /nix/store/sc95lknc8wly1fx0wrfbcyyaygjzb8xj-python3.14-textual-fastdatatable-0.19.3 \
  /nix/store/9bg8rwb1ydy9hya581dr173mfnlc8nf7-python3.13-textual-fastdatatable-0.19.3-dist \
  /nix/store/6pagmcq0mrawfi8jg957s8idr8fm1s8k-python3.14-textual-textarea-0.18.5 \
  /nix/store/y8piibdvpxpf5w3f9zjw1lhdlyxwl7dj-jiratui-1.19.0 \
  /nix/store/hxdkdd03f2lrxblkj83dl9nlby11a18k-python3.14-tree-sitter-sql-0.3.13 \
  /nix/store/vngr3hmdadc9mq5znca5w09h3afvw702-harlequin-2.17.0 \
  /nix/store/h313jf3z43wzsdgn20kjw3razkl36bbd-posting-2.11.2 \
  /nix/store/j2zx6jbjmklnm4jwcc61dhy350l1p1l9-python3.13-textual-textarea-0.18.5-dist \
  /nix/store/0k2z83xwwkbmlql78kzk3dfkg10y8acy-harlequin-2.17.0-dist \
  /nix/store/gha706vh63kp270rbr83h97lah9jj8z5-jiratui-1.19.0-dist \
  /nix/store/5qayibgsas70gy43gyli9dsgn120j1pk-python3.14-textual-textarea-0.18.5-dist \
  /nix/store/ikfp880pammkzc2c0dhx9l37nzxqrrvv-python3.13-tree-sitter-sql-0.3.13 \
  /nix/store/n60vpf5yikq2x2j6c240ap5l0h28jrh6-python3.14-textual-fastdatatable-0.19.3-dist \
  /nix/store/mzwli3xhv3wcyiydcf4041ns5a0cjdx2-sqlit-tui-1.6.5 \
  /nix/store/hb6khwxablbqrg6rzdvzld1gmy321b0x-python3.14-tree-sitter-sql-0.3.13-dist \
  /nix/store/0a1mh7pw5109197cs7kgm5hip77fdw38-python3.13-tree-sitter-sql-0.3.13-dist \
  /nix/store/zd5zmalllrad97gjjnfdscns8n68wr02-sqlit-tui-1.6.5-dist \
  /nix/store/w6fp4db75j6yf2jqh2xmbndbbzh5f2ka-python3.13-textual-fastdatatable-0.19.3 \
  /nix/store/qsggb9y42j667cw3cwc4cddl5s0vy618-python3.13-textual-textarea-0.18.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8igdbl00h7c6zks4gyk5mpn3m0p7xjb3-python3.14-textual-textarea-0.18.5-dist \
  /nix/store/xv950b4brlcnrmnwzrqgljb01bwz9wnp-python3.13-textual-textarea-0.18.5-dist \
  /nix/store/njbbsbphxwwlba9wq6ijmgffmrdr6rdn-python3.14-textual-fastdatatable-0.19.3-dist \
  /nix/store/4s31kn53mbpn3k7zm8vz1dxsin678dax-python3.14-tree-sitter-sql-0.3.13 \
  /nix/store/7hj88ra6baq3fqvn1km90i0198wf9r89-python3.14-tree-sitter-sql-0.3.13-dist \
  /nix/store/vcfjkx9096adyf6vszh1cn51fwjgyh8c-posting-2.11.2-dist \
  /nix/store/vp58bbgfrb094ialha8clkxdw0n5zrbw-jiratui-1.19.0 \
  /nix/store/9d8dzpv1fxyi0ixvkz2zm3lf5xlnjzzh-jiratui-1.19.0-dist \
  /nix/store/5k4ril7dx1yy6wr7i2693his2zb2c1f7-python3.13-textual-fastdatatable-0.19.3 \
  /nix/store/bk2bzhf13bf1b8kmxnf2jdazd8m1yb2z-harlequin-2.17.0 \
  /nix/store/0az0kmzmc8pq9n4y89949xf20gw3fpak-harlequin-2.17.0-dist \
  /nix/store/01jd2521m6970n5mrq04rs94llhdgn3n-python3.14-textual-textarea-0.18.5 \
  /nix/store/slycc28h9yg3cixq0r6dkz3xlgy4xsbz-python3.13-textual-textarea-0.18.5 \
  /nix/store/ijxdjbb68g5dwc7disxzif64z7mzky04-python3.13-tree-sitter-sql-0.3.13-dist \
  /nix/store/myzwdlwfcsvi8yk8f7052x18npmi3l1z-posting-2.11.2 \
  /nix/store/d465n7yz22j5mzmlcq7v7yzpq56y660k-python3.13-textual-fastdatatable-0.19.3-dist \
  /nix/store/ywhgj95831qiprdrm8fmb8nyqpjk6j6r-python3.13-tree-sitter-sql-0.3.13 \
  /nix/store/gpaa93lssxa2x4q1qappwcwsdylasdcz-sqlit-tui-1.6.5-dist \
  /nix/store/yidhrziwzfnwr895xvnwprh1h0mzx5ag-sqlit-tui-1.6.5 \
  /nix/store/fac6sr99jrj636089hi12qvyvazgb357-python3.14-textual-fastdatatable-0.19.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yhfwjdqxsi5pnbfnirw5gj96aq9x52yf-posting-2.11.2 \
  /nix/store/mn76y6f54cvqis0cv7d44xwch734cw19-jiratui-1.19.0-dist \
  /nix/store/ma1c96aggf6bl5a583adv344gm2db6j2-python3.14-textual-fastdatatable-0.19.3-dist \
  /nix/store/bdhh0z6p76qyxj023s7k31picfbzmncw-harlequin-2.17.0-dist \
  /nix/store/gf4b2lh595icnrb52kr1y6729jjpivag-python3.13-textual-textarea-0.18.5-dist \
  /nix/store/k0dd3bnlhnfa2vmq52qq91jniacrk61i-posting-2.11.2-dist \
  /nix/store/4s7w72gcs4sq9q9ypll4wh3fn4nh09j5-python3.14-tree-sitter-sql-0.3.13-dist \
  /nix/store/8l2sz7vp1nrf7dww10ddk7bm5n2ghd55-python3.14-textual-textarea-0.18.5-dist \
  /nix/store/2c777zccm37ia88sk0gydcbb3s1ffkw7-python3.13-tree-sitter-sql-0.3.13 \
  /nix/store/7spx19lr0rll6r0s7wwh08hldpfxx4sm-python3.14-textual-fastdatatable-0.19.3 \
  /nix/store/dk5fkjx83fjldk4j5fspjr6ig4fcsqml-harlequin-2.17.0 \
  /nix/store/a4dil72cmg2lfgmvid3i83zhd8ar99kl-python3.13-textual-textarea-0.18.5 \
  /nix/store/l3imr6blnzgp6i9bc629fvc4g5kqvbrp-python3.13-tree-sitter-sql-0.3.13-dist \
  /nix/store/99df0cyp5l7d5q4dwraabin95lybzwv8-sqlit-tui-1.6.5 \
  /nix/store/vz84skwcimcpiwj4pni8agzfmvvnwdny-python3.14-tree-sitter-sql-0.3.13 \
  /nix/store/vpq3bg9rg6zdhxfhc5dmdvyhzvag9klp-python3.13-textual-fastdatatable-0.19.3 \
  /nix/store/9vx0yya0l741whss7hf6fn61fl2qik4y-sqlit-tui-1.6.5-dist \
  /nix/store/ssfa2yby7sq0y9ai8b013y6dav7yilf8-jiratui-1.19.0 \
  /nix/store/xldcyq6gi2w0mknp8hvxr4ihfjhi0zc5-python3.13-textual-fastdatatable-0.19.3-dist \
  /nix/store/2wazg5qh3w5hi9a8mfgv8q03nh3k7zz5-python3.14-textual-textarea-0.18.5
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- posting
- jiratui
- python313Packages.textual-textarea
- python313Packages.tree-sitter-sql
- python314Packages.textual-fastdatatable
- python314Packages.textual-textarea
- python314Packages.tree-sitter-sql
- sqlit-tui
- python313Packages.textual-fastdatatable
- harlequin

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- posting
- jiratui
- python313Packages.textual-textarea
- python313Packages.tree-sitter-sql
- python314Packages.textual-fastdatatable
- python314Packages.textual-textarea
- python314Packages.tree-sitter-sql
- python313Packages.textual-fastdatatable
- harlequin
- sqlit-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- harlequin
- jiratui
- posting
- python313Packages.textual-fastdatatable
- python313Packages.textual-textarea
- python313Packages.tree-sitter-sql
- python314Packages.textual-fastdatatable
- python314Packages.textual-textarea
- python314Packages.tree-sitter-sql
- sqlit-tui
