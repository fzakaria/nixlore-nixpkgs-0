From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.css-inline: 0.23.1 -> 0.25.0
Date: Thu, 26 Nov 2026 04:48:36 +0000
Message-ID: <592740.c7182921905@nixpkgs.nixlore.dev>
In-Reply-To: <592740@nixpkgs.nixlore.dev>
References: <592740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592740#issuecomment-7182921905
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592740`
Commit: [`12d7ceaa5ca00aeee6c75490bbcf72f5918c4703`](https://github.com/NixOS/nixpkgs/commit/12d7ceaa5ca00aeee6c75490bbcf72f5918c4703) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12d7ceaa5ca00aeee6c75490bbcf72f5918c4703..pull/592740/head))
Merge: [`bffc7e5893cbaaba14482c32cd31e2c1db4019e9`](https://github.com/NixOS/nixpkgs/commit/bffc7e5893cbaaba14482c32cd31e2c1db4019e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45755912814/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7jl85ks0pc1rj4dsp9s5bw8lg8w5i4hw-python3.13-great-tables-0.21.0 \
  /nix/store/cin6b46lqr299dl4x1yqjnmwkjp872lq-python3.13-css-inline-0.25.0-dist \
  /nix/store/1r0bdxfq1fxb40n0gwkscw6x4b7nsvxf-pretalx-2026.2.1-dist \
  /nix/store/rmnw5amvdimj26cvyxjgg5kmaci0gp82-pretalx-2026.2.1 \
  /nix/store/sb7lgi05cd8xxkwj79zvs8xf4ynrib7g-pretix-2026.9.3 \
  /nix/store/w0fih5pg5yfrz4mz2h1ijz6rb3fsizfk-python3.14-css-inline-0.25.0 \
  /nix/store/md1j9vlnjzn0laqbn1i9wbim7imkqrib-python3.13-great-tables-0.21.0-dist \
  /nix/store/4ngm1kyhsd99vrvfq8vzri3iijzd7ky8-python3.14-css-inline-0.25.0-dist \
  /nix/store/199jvs31l0pri34badvg1ll2cvbpy206-python3.14-great-tables-0.21.0 \
  /nix/store/dqcslyhljpc1sn5fijr3dfbs05vzg8ir-python3.14-great-tables-0.21.0-dist \
  /nix/store/b1y7yn1z8ag5d2qn3z60dlg47iqvvmwb-pretix-2026.9.3-dist \
  /nix/store/v8sl6csp3nkmng6qp4zsk0h5zp8zdiki-pretalx-2026.2.1-static \
  /nix/store/yahabzxfpyhqlf0skmbghfwrhs8dxfw0-python3.13-css-inline-0.25.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/51qys5m7skc15xhn3i906nhzhas785wa-python3.14-great-tables-0.21.0-dist \
  /nix/store/58b50v1zamwkqlk6mb0dzl98nqd2ky13-pretix-2026.9.3 \
  /nix/store/y1q9dlxcd6qgjcxzax0n5fxwwn9gz9z6-python3.14-css-inline-0.25.0 \
  /nix/store/dgbf7cprh106a2c8kpfvvmfzs4wc499w-python3.14-great-tables-0.21.0 \
  /nix/store/syqd6wh79fchzhip5fhbqv5796nl7yhd-pretalx-2026.2.1-static \
  /nix/store/gknq576h99mql2m0ny5j09g9npz6vx55-pretalx-2026.2.1-dist \
  /nix/store/8ckadypncynmccny4np6dch4nlmfhj3p-python3.13-great-tables-0.21.0 \
  /nix/store/2sbl6i79r2jawh49qrx6nj902fnwmc5v-pretalx-2026.2.1 \
  /nix/store/ra94z543rv32shhvx8kv331mq3f15sqf-python3.13-css-inline-0.25.0 \
  /nix/store/51s07rw8z1g9r70mvzn7qfd6k1d4kw7n-pretix-2026.9.3-dist \
  /nix/store/szz6ijbxmgs472ii8f6dqsipmxqxixkm-python3.13-css-inline-0.25.0-dist \
  /nix/store/m7nqriasw5dbvnjhrc4r03nwnwkdnlj7-python3.13-great-tables-0.21.0-dist \
  /nix/store/0zyy103sn5ksh1i4rb7ridr20yx747mm-python3.14-css-inline-0.25.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9znjmwjrbwrhx3fzx3cwbn4kwyf42zii-python3.13-css-inline-0.25.0 \
  /nix/store/mzk5ck03zxfpdmwxd2f9i3dy9cj2g77a-python3.14-css-inline-0.25.0-dist \
  /nix/store/nrk984daxlr0hkrrpcxywp1prm7d9szr-python3.14-great-tables-0.21.0 \
  /nix/store/68wkrvyczyvj2q2pk4nc8pk0azdd7s61-python3.14-great-tables-0.21.0-dist \
  /nix/store/zcvj3lbqbs8caap2q3ckpgnncmj3a79n-python3.13-great-tables-0.21.0 \
  /nix/store/hxvmgllqlyxg9m2cbjnk2y7xhy8y6d09-python3.14-css-inline-0.25.0 \
  /nix/store/6qyvniij1pk4cd2kfz70f47rprapyffc-python3.13-css-inline-0.25.0-dist \
  /nix/store/b98qapdpc89zajwqxg8wa4bphrs7ffdm-python3.13-great-tables-0.21.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.css-inline
- pretix
- python314Packages.css-inline
- pretalx
- python314Packages.great-tables
- python313Packages.great-tables

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.css-inline
- pretix
- python314Packages.css-inline
- pretalx
- python313Packages.great-tables
- python314Packages.great-tables

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.css-inline
- python313Packages.great-tables
- python314Packages.css-inline
- python314Packages.great-tables
