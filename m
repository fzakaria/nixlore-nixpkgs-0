From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coloraide: 8.8.1 -> 8.14
Date: Wed, 04 Nov 2026 10:09:05 +0000
Message-ID: <536175.c6628107968@nixpkgs.nixlore.dev>
In-Reply-To: <536175@nixpkgs.nixlore.dev>
References: <536175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536175#issuecomment-6628107968
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 536175`
Commit: [`97d59da3f73e03ffc90f693f87d71a58b08edd1d`](https://github.com/NixOS/nixpkgs/commit/97d59da3f73e03ffc90f693f87d71a58b08edd1d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/97d59da3f73e03ffc90f693f87d71a58b08edd1d..pull/536175/head))
Merge: [`e2e22d2890d941ed6db1e39c148792b6564cb899`](https://github.com/NixOS/nixpkgs/commit/e2e22d2890d941ed6db1e39c148792b6564cb899)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41802104050/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q4ljv0xsxzqmwy790wh4cj6hdcxhx73d-python3.13-rich-tables-0.10.0 \
  /nix/store/lvml15gqzs4icis6xr3r0yppn1177g1p-python3.14-coloraide-8.14 \
  /nix/store/pibwpsii4z8zm7vqy5gi5hy2zzhqxnws-python3.13-coloraide-8.14-dist \
  /nix/store/vkx7qd9g19d9yp2w5lzklgx3cpsdl222-python3.13-beetcamp-0.24.3-dist \
  /nix/store/03avw4d5sg7ysvcz6fscl9v6q5ad2y86-python3.13-coloraide-8.14 \
  /nix/store/96a7d011f678r5qanp3c3wsnmqilmv8c-python3.14-beetcamp-0.24.3 \
  /nix/store/in2763cm9bn1gnw5hvph81aibdnfi199-python3.14-rich-tables-0.10.0-dist \
  /nix/store/jkzgb4p1ijv890hhb3nblzzw6lykpmzm-python3.13-beetcamp-0.24.3 \
  /nix/store/ysb7bv7zccs5wp42mq17lpn4w3pav79z-python3.14-rich-tables-0.10.0 \
  /nix/store/rzhq5rmslwyldghf9fibx9lh1yz3nhhy-python3.14-beetcamp-0.24.3-dist \
  /nix/store/jlsm0b4rxxs4znfs7z58y2j8dmacd0n1-python3.14-coloraide-8.14-dist \
  /nix/store/zdvpvxq0a1nw82jw8a3h0mpylwzriczk-python3.13-rich-tables-0.10.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bddnfrnz526yiky5s46y6wpzp1rwvq0b-python3.14-coloraide-8.14-dist \
  /nix/store/qa5157r162gq4nxlh1ywbx9h32h9q2l2-python3.13-beetcamp-0.24.3-dist \
  /nix/store/y2y959pg7kdgdnz8r65qdq1xf622h5ll-python3.13-coloraide-8.14-dist \
  /nix/store/7ha37lfgqqzw40011rqh8nv62bzgazsb-python3.13-coloraide-8.14 \
  /nix/store/dvgd5l9digmsmhsda9sajwa70g0mnqq0-python3.13-beetcamp-0.24.3 \
  /nix/store/44ky9znlclxni0i9imr47016nkxrk1qg-python3.14-coloraide-8.14 \
  /nix/store/rab48g9y55g2slbg3xds9bdb3r67wx9d-python3.14-rich-tables-0.10.0-dist \
  /nix/store/j22i771r6sp1kwm7bacinj6cvbcczj8r-python3.13-rich-tables-0.10.0-dist \
  /nix/store/rk5pi2d9i9sz8mrfqzb7c559a2jlr1xi-python3.14-rich-tables-0.10.0 \
  /nix/store/7zcrng8hc4aynaqczka3wypqyshljmrq-python3.13-rich-tables-0.10.0 \
  /nix/store/3d2s4fy5i3sbh7lmayx74pp6fa937nm2-python3.14-beetcamp-0.24.3 \
  /nix/store/p4qpd39yly6165hvnifbn0bjpc0h6zdx-python3.14-beetcamp-0.24.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3fkbi7p0fkkdib6r143rdskn6q99asdr-python3.14-coloraide-8.14 \
  /nix/store/l4azyjs7z4krxc3zlalddasz28pqs18s-python3.14-beetcamp-0.24.3 \
  /nix/store/3bfb8hnnp1wvgj4ngnq261lxpk7kd9d9-python3.14-beetcamp-0.24.3-dist \
  /nix/store/vq1nkkjcb8zspjgs7i5qp79nwwg8ni8q-python3.13-coloraide-8.14 \
  /nix/store/qdymjlshrqqil422g2rsz0iiwkqrdqf5-python3.13-beetcamp-0.24.3-dist \
  /nix/store/iy40j52jjcribcxhbzrrw9v6qyzn6l33-python3.13-coloraide-8.14-dist \
  /nix/store/b0q9gwac0ldpbn8bf0dfzz2j4hrpr5ij-python3.13-rich-tables-0.10.0 \
  /nix/store/8vmirmdwfvjjgqgn7n7qs4xi60zr2rvj-python3.14-coloraide-8.14-dist \
  /nix/store/c2xf3wlbx7lcmlmhp19gr02cx223h9y9-python3.14-rich-tables-0.10.0-dist \
  /nix/store/mw16zwc2y46nhinny271h3pa5pkz699h-python3.13-beetcamp-0.24.3 \
  /nix/store/qcvfa53j63dz6mvys77xsyfch12fcxnx-python3.13-rich-tables-0.10.0-dist \
  /nix/store/90fq8zn9z8j4f03y55b12kg50hla8q6h-python3.14-rich-tables-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.coloraide
- python313Packages.rich-tables
- python314Packages.coloraide
- python314Packages.rich-tables
- python313Packages.beetcamp
- python314Packages.beetcamp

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
