From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mrmime: 0.7.0 -> 0.8.1
Date: Thu, 19 Nov 2026 00:54:54 +0000
Message-ID: <589803.c6996268356@nixpkgs.nixlore.dev>
In-Reply-To: <589803@nixpkgs.nixlore.dev>
References: <589803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589803#issuecomment-6996268356
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589803`
Commit: [`9b1e275966ceb1d64f4a0282608090a109d54b3e`](https://github.com/NixOS/nixpkgs/commit/9b1e275966ceb1d64f4a0282608090a109d54b3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b1e275966ceb1d64f4a0282608090a109d54b3e..pull/589803/head))
Merge: [`715f7a5d24a9bea615909cf640c0fa5eb67d7f54`](https://github.com/NixOS/nixpkgs/commit/715f7a5d24a9bea615909cf640c0fa5eb67d7f54)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44429263265/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9h8dpj2qpx1v0dhwayjrbpg5hkxn9yik-ocaml5.5.2-mrmime-0.8.1-doc \
  /nix/store/xz96yxi7zqnzp1r1yk0s81iwn20j9dxw-ocaml5.5.2-letters-0.4.0-man \
  /nix/store/aihy36rgdlk0d37kipy9f8f1zdiv4y6y-ocaml5.5.2-sendmail-0.12.1 \
  /nix/store/ab4j70zyplgbrzwqy78v05za449wjrcm-ocaml5.5.2-sendmail-0.12.1-man \
  /nix/store/448622zl7mqibzh1zqvpbhms0qc1q9kv-ocaml5.5.2-mrmime-0.8.1-man \
  /nix/store/vyjijryxb116bpsddg4a351aymp5pbjm-ocaml5.5.2-sendmail-0.12.1-dev \
  /nix/store/3h4i3x0i965ix4ph2ja3rp5rzp1y3j57-ocaml5.5.2-mrmime-0.8.1 \
  /nix/store/ygaqq2g3rf0v63b39p449l6kikldb65i-ocaml5.5.2-sendmail-0.12.1-doc \
  /nix/store/s8kmzgkwa0wmplz182jccf71f5a916w6-ocaml5.5.2-letters-0.4.0-dev \
  /nix/store/wv0hnpq1053pvzyl2f3nwwqw3yfikxfl-ocaml5.5.2-letters-0.4.0 \
  /nix/store/nm21qcrqiylah16yyxv49n7a9sijk3h0-ocaml5.5.2-mrmime-0.8.1-dev \
  /nix/store/qrxnr1ppb6wzgm5m40wkwfzi2csknwdi-ocaml5.5.2-letters-0.4.0-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ny7kykzgscif22lb6sfrrpm8kalycl8z-ocaml5.5.2-letters-0.4.0-doc \
  /nix/store/02xkh4w6cnp5zpy327wc1ybxjjfpfq0i-ocaml5.5.2-letters-0.4.0-man \
  /nix/store/ahp2gy5wwnc442hvg0c5l27fmghlj4rg-ocaml5.5.2-letters-0.4.0-dev \
  /nix/store/ri4dyfn20pgwan4n6i8piagbd62gmyxs-ocaml5.5.2-sendmail-0.12.1 \
  /nix/store/5x8xl6cay1hvkvs0phpnyz48ddl91xvj-ocaml5.5.2-mrmime-0.8.1-man \
  /nix/store/1z508h2yxax5lzjdh4w175agfbh3awvk-ocaml5.5.2-mrmime-0.8.1-doc \
  /nix/store/kw415r2xwb8z0lcvp499i9h01q83dpxz-ocaml5.5.2-sendmail-0.12.1-doc \
  /nix/store/08298amky4fqvnlnhk9wqkg8xqbnd7sp-ocaml5.5.2-mrmime-0.8.1 \
  /nix/store/s12h5z3ji3gz095wh3812mrg0dfza6f0-ocaml5.5.2-sendmail-0.12.1-man \
  /nix/store/69cb9frz6435hgja0hjvjg7s0vwb547n-ocaml5.5.2-letters-0.4.0 \
  /nix/store/ilmbkgbp6kgg3xc342dzvmmbplzggi84-ocaml5.5.2-sendmail-0.12.1-dev \
  /nix/store/fclqja8lpqzih9axg8wck3hmc7ifr4lv-ocaml5.5.2-mrmime-0.8.1-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kr2aq8rwdh6xvwp3vg21r1bnx2d2h6iq-ocaml5.5.2-sendmail-0.12.1-dev \
  /nix/store/rqq1xghfj9hwshv1wvbrcz2wpvdgclm0-ocaml5.5.2-mrmime-0.8.1-man \
  /nix/store/z4jqsz3n72fl1wr77dwy1j4fk872g2x8-ocaml5.5.2-letters-0.4.0-doc \
  /nix/store/kz7wfzbfyaxysiqzzr2jvg0d05ph49ci-ocaml5.5.2-sendmail-0.12.1-doc \
  /nix/store/kz6fvnpcp6vjk1nnc5frhlbgx8fzfj21-ocaml5.5.2-letters-0.4.0-dev \
  /nix/store/yzxd7sczrd17ab2m8yhykrr1nbkz7j5b-ocaml5.5.2-letters-0.4.0 \
  /nix/store/jwvyqzm6wcixm3pqi5gq7qndfcn6rp5v-ocaml5.5.2-letters-0.4.0-man \
  /nix/store/zc9xckcz281v1an2rbx27rci8ikyg478-ocaml5.5.2-mrmime-0.8.1-doc \
  /nix/store/ygrxs4hm5hsm9n1if012dd32a7vx0i2y-ocaml5.5.2-mrmime-0.8.1 \
  /nix/store/gapi9l0cwyrh9lk06297daks6xij49fl-ocaml5.5.2-sendmail-0.12.1 \
  /nix/store/rmwa1qpcyb5v7h1qx325p5fklwqzh3ql-ocaml5.5.2-mrmime-0.8.1-dev \
  /nix/store/xf01rjy4x8rqih45nm9zs94jwl6rbqnb-ocaml5.5.2-sendmail-0.12.1-man
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ocamlPackages.mrmime (ocamlPackages_latest.mrmime)
- ocamlPackages.sendmail (ocamlPackages_latest.sendmail)
- ocamlPackages.letters (ocamlPackages_latest.letters)

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- ocamlPackages.mrmime (ocamlPackages_latest.mrmime)
- ocamlPackages.sendmail (ocamlPackages_latest.sendmail)
- ocamlPackages.letters (ocamlPackages_latest.letters)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- ocamlPackages.letters (ocamlPackages_latest.letters)
- ocamlPackages.mrmime (ocamlPackages_latest.mrmime)
- ocamlPackages.sendmail (ocamlPackages_latest.sendmail)
