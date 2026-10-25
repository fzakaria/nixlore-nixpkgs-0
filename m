From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coloraide: 8.8.1 -> 8.14
Date: Sun, 25 Oct 2026 13:30:28 +0000
Message-ID: <536175.c6398262815@nixpkgs.nixlore.dev>
In-Reply-To: <536175@nixpkgs.nixlore.dev>
References: <536175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536175#issuecomment-6398262815
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 536175`
Commit: [`4ee668e07cf10c477a0b94d2774ee4a7411ed807`](https://github.com/NixOS/nixpkgs/commit/4ee668e07cf10c477a0b94d2774ee4a7411ed807) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ee668e07cf10c477a0b94d2774ee4a7411ed807..pull/536175/head))
Merge: [`b80a2203c7433b69c7e74a852f0eac82150508f6`](https://github.com/NixOS/nixpkgs/commit/b80a2203c7433b69c7e74a852f0eac82150508f6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40191463067/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qg1mv4qnjal7n6fxj704y67zwj4sv1dd-python3.13-beetcamp-0.24.3-dist \
  /nix/store/hm13hs0a1l0as9nmd1mb99azvhwaxy8s-python3.14-beetcamp-0.24.3 \
  /nix/store/j8jkxg3js9xkh96kk8hvy450w2g5w3bb-python3.13-rich-tables-0.10.0-dist \
  /nix/store/qlnzxx4zqk3x626sgkcn9n0ml56shfxr-python3.14-rich-tables-0.10.0 \
  /nix/store/xid0wffkh0g16ks8jf63bfnsqf1frylh-python3.14-coloraide-8.13.1 \
  /nix/store/kqmnfi94a8j1m14k0sjy4bp3158sfzd8-python3.13-coloraide-8.13.1-dist \
  /nix/store/2y61ljsbm83a9f759icch5ghvdcbn3b2-python3.14-beetcamp-0.24.3-dist \
  /nix/store/s6blpnh4b5gy1yfx45cjw68ryvh1mw4x-python3.14-coloraide-8.13.1-dist \
  /nix/store/0ag7rwpsfcss3ydlrn5l94c7r7xdzfg5-python3.14-rich-tables-0.10.0-dist \
  /nix/store/q07dlc8q5qqmw9v8vzab08lvg2h0j4xk-python3.13-rich-tables-0.10.0 \
  /nix/store/yjvhs3lgbb5lk5zr216h5k5pczp7m245-python3.13-beetcamp-0.24.3 \
  /nix/store/zhzx4zn2va182xszb3awvgl3z18rnllq-python3.13-coloraide-8.13.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8k6b2yw9103jv7s8rjxjhwmhi6m45v01-python3.14-coloraide-8.13.1 \
  /nix/store/baf1n6akky5wf0qc89gig7nh9dgvq0df-python3.13-coloraide-8.13.1-dist \
  /nix/store/kns12nyw2x4jq2jzjdi67nnliis23j6n-python3.14-beetcamp-0.24.3 \
  /nix/store/7dqj8k7m8r170dci8g6bw4y8n8a2yr6n-python3.13-beetcamp-0.24.3 \
  /nix/store/lfxhwmg7x7kw9pk6zvbqq6yk0b0inhva-python3.13-beetcamp-0.24.3-dist \
  /nix/store/dpbs1ymi0hgwj1rif1avzxzaspigcwv8-python3.13-rich-tables-0.10.0 \
  /nix/store/i01n7zxw5hrndfbi5gh0q9rmgpxi25hc-python3.14-beetcamp-0.24.3-dist \
  /nix/store/nhsgffrv793z7jn4d9waz67p62ss5qky-python3.14-coloraide-8.13.1-dist \
  /nix/store/xaps5as4xzakdgjpz1v44kwr3bca91zh-python3.13-rich-tables-0.10.0-dist \
  /nix/store/60gkvbaxnmna6kw4pk3h6rhwvk4m6lpw-python3.13-coloraide-8.13.1 \
  /nix/store/z3qdm3sgv0pmafvhdllwh2wf64i2jagl-python3.14-rich-tables-0.10.0-dist \
  /nix/store/kiardxgx86pf46fg4in2h2rpl8qp5iha-python3.14-rich-tables-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dyx5yrgbiys56zag9dsihhw3qpyaj0mh-python3.14-coloraide-8.13.1 \
  /nix/store/y9y30w48ndq8prhc69sa5j9i2jv1si8k-python3.14-beetcamp-0.24.3 \
  /nix/store/cix4g83mvp4n0wiqnhm6zm0m460l2d3m-python3.14-beetcamp-0.24.3-dist \
  /nix/store/rg730bx5zak18cjf8zj2i1lpm91x1giw-python3.13-coloraide-8.13.1 \
  /nix/store/q51nazqlk41898fmfs4hgsvj4fy5sfx5-python3.13-beetcamp-0.24.3-dist \
  /nix/store/8jpp82nmbqxzs6l8h20w4lmn7ddq46yh-python3.13-coloraide-8.13.1-dist \
  /nix/store/qsa8a3qkikb5pl7ahr1n6bbgcwg1r3fl-python3.13-rich-tables-0.10.0 \
  /nix/store/7bxxc9d4q7dbmnc9bmsbaagdlzyy0lw4-python3.14-coloraide-8.13.1-dist \
  /nix/store/dbzm665g15bzlq1h23ypfkzvn0xqxpkz-python3.14-rich-tables-0.10.0-dist \
  /nix/store/3sj4my4k3c0fwdah30fy3lhxxlb16rq5-python3.13-beetcamp-0.24.3 \
  /nix/store/07izhkv8fk5hg7ikyk046m2zpn58jbz1-python3.13-rich-tables-0.10.0-dist \
  /nix/store/p4q8fcixvj2nm6g4sxad35hm4i7n1kss-python3.14-rich-tables-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.coloraide
- python313Packages.rich-tables
- python314Packages.coloraide
- python314Packages.rich-tables
- python314Packages.beetcamp
- python313Packages.beetcamp

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.coloraide
- python313Packages.rich-tables
- python314Packages.coloraide
- python314Packages.rich-tables
- python314Packages.beetcamp
- python313Packages.beetcamp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.beetcamp
- python313Packages.coloraide
- python313Packages.rich-tables
- python314Packages.beetcamp
- python314Packages.coloraide
- python314Packages.rich-tables
