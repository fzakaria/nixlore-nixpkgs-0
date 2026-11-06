From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 1.0.0-beta.24 -> 1.0.0-beta.26
Date: Fri, 06 Nov 2026 01:02:48 +0000
Message-ID: <583826.c6673790098@nixpkgs.nixlore.dev>
In-Reply-To: <583826@nixpkgs.nixlore.dev>
References: <583826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583826#issuecomment-6673790098
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583826`
Commit: [`4047199f5cd99275dedc985d2f3909cd82f9ec56`](https://github.com/NixOS/nixpkgs/commit/4047199f5cd99275dedc985d2f3909cd82f9ec56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4047199f5cd99275dedc985d2f3909cd82f9ec56..pull/583826/head))
Merge: [`c75630050739b6233a21151ee297842a1831ed99`](https://github.com/NixOS/nixpkgs/commit/c75630050739b6233a21151ee297842a1831ed99)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42139645205/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kcwq97dyji0yg60bhjdzppkydaa7nzjp-ocaml5.5.1-nixtamal-2.4.0-doc \
  /nix/store/y4f6i259r0ph0dqk3mxnb7ahnl4b6snk-ocaml5.5.1-nixtamal-2.4.0 \
  /nix/store/bb2n4sxhrbsn6mi96wf9bsbyp66n44al-ocaml5.5.1-nixtamal-2.4.0-lib \
  /nix/store/myx035qjgwwyng3bmrxmhqfrxaakc0qd-pijul-1.0.0-beta.26 \
  /nix/store/k2jr8inijsyd6kyn5p8n5ki69kyv2g2f-nix-update-source-0.7.0 \
  /nix/store/k4c330hi3ky711kigc1j3mccn2x5jfvm-ocaml5.5.1-nixtamal-2.4.0-man \
  /nix/store/6z8fkkdacrv35a5dr5i56ml0krc3q5b0-ocaml5.5.1-nixtamal-2.4.0-data \
  /nix/store/9jyfdrjaichfajflvc6n17zl4rlndhql-luarocks-packages-updater-0.0.1-dist \
  /nix/store/37xcs1slfqn8izbb7bqdp7y610jh92ij-nix-update-source-0.7.0-dist \
  /nix/store/gnhw7rc8kqc254jfd2bccp9ybcv7dgy0-nix-prefetch-scripts \
  /nix/store/9spnfg5dfjqlxlmbgn6r7ip1hand3kn9-luarocks-packages-updater-0.0.1 \
  /nix/store/kp4iz2y3ki828flcfqfzv69srlw7szr7-cabal2nix-2.21.3 \
  /nix/store/kv041d6z65al9m4mfmipn4iv3qzrr2nh-ocaml5.5.1-nixtamal-2.4.0-bin \
  /nix/store/z8fbdn89rkn6xsjf34xwqq8s0ld8jz8j-nix-prefetch-pijul-26.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8gqvpwsxslsvhay613jcz6lsmklbmr4-nix-prefetch-pijul-26.11 \
  /nix/store/cb2zyapldiaqbsrc5n9n1547smkp0dmj-ocaml5.5.1-nixtamal-2.4.0-lib \
  /nix/store/lxccs2mf71c6jmyxm5cf3ryfn8xb8zjn-cabal2nix-2.21.3 \
  /nix/store/5cj0w39c58s3y8l9zgmr9imihwrmfpfg-ocaml5.5.1-nixtamal-2.4.0-doc \
  /nix/store/i6sbms23pb0pc8n9rrjabq9y5yl4brna-pijul-1.0.0-beta.26 \
  /nix/store/v5bc507y2k87dpmlmkhlx3hpgyawi2nm-ocaml5.5.1-nixtamal-2.4.0-data \
  /nix/store/fivxbslnrv689gb849ljh6vkr1kir0f0-luarocks-packages-updater-0.0.1-dist \
  /nix/store/lbxmky922sk8ixnk3salairnmjqxamga-nix-update-source-0.7.0 \
  /nix/store/ia2agdg1xsmhlgk4vviyqgyfmz7bcmyb-ocaml5.5.1-nixtamal-2.4.0-man \
  /nix/store/735l8s3b769b8llz40hw6bvjhvx55pcr-ocaml5.5.1-nixtamal-2.4.0 \
  /nix/store/f36d66a5j7r15c2milxy7crdpx21rh6g-luarocks-packages-updater-0.0.1 \
  /nix/store/iyi4pzsvlzwcc65zd5yl09wkfx4ryw9p-ocaml5.5.1-nixtamal-2.4.0-bin \
  /nix/store/nwhzhlpfivz0r3z35kygm850bh3i06rf-nix-update-source-0.7.0-dist \
  /nix/store/6lb6mp3ym11p22drhlc9430axk9qpb8q-nix-prefetch-scripts
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wxlbd840sw59awq0igvk63lzfflx3vdh-ocaml5.5.1-nixtamal-2.4.0-data \
  /nix/store/lrj4z6ywdvssxfjm8ax81miiygry8ncr-pijul-1.0.0-beta.26 \
  /nix/store/is461fmpaiv8id1z6wv6h2fhydwms1dm-ocaml5.5.1-nixtamal-2.4.0-doc \
  /nix/store/lj2afk2dqf6xl8wr86381736qydka81b-luarocks-packages-updater-0.0.1-dist \
  /nix/store/dnvrsmfrgy78jsdw3cgl4vgknfpjcljb-luarocks-packages-updater-0.0.1 \
  /nix/store/9wb56l0r7qm5rl13sh7ha10kdzxfai55-nix-prefetch-pijul-26.11 \
  /nix/store/c1g1vg1355dl3cp4xkz71xv6fkpqq7rz-nix-prefetch-scripts \
  /nix/store/5kl43qky1wpxavv3qah0izc70gk7jzln-nix-update-source-0.7.0-dist \
  /nix/store/9dha65b2838c7i538313za6a6wcqyaih-ocaml5.5.1-nixtamal-2.4.0-lib \
  /nix/store/6v5hw4mvx79r7zq03cnyqdgxgqhdg2va-ocaml5.5.1-nixtamal-2.4.0 \
  /nix/store/yc6289bd3mnbgn8rklgniscp2a8y7hyy-nix-update-source-0.7.0 \
  /nix/store/5p459h5k4fyip94nmcixd1srj9rrmh3w-ocaml5.5.1-nixtamal-2.4.0-bin \
  /nix/store/l2kc91r2m8g90qsn3020n8mlw05d2ng9-ocaml5.5.1-nixtamal-2.4.0-man \
  /nix/store/8kaqnl90j3kfdqrvan85bnbhhsbjj3n4-cabal2nix-2.21.3
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- nix-prefetch-pijul
- nix-prefetch-scripts
- nix-update-source
- cabal2nix
- pijul
- luarocks-packages-updater
- nixtamal

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- nix-prefetch-pijul
- nix-prefetch-scripts
- nix-update-source
- cabal2nix
- pijul
- luarocks-packages-updater
- nixtamal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- cabal2nix
- luarocks-packages-updater
- nix-prefetch-pijul
- nix-prefetch-scripts
- nix-update-source
- nixtamal
- pijul
