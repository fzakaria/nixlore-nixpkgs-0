From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.iniparse: 0.5.2 -> 0.5.3
Date: Sat, 14 Nov 2026 09:29:07 +0000
Message-ID: <587763.c6875222760@nixpkgs.nixlore.dev>
In-Reply-To: <587763@nixpkgs.nixlore.dev>
References: <587763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587763#issuecomment-6875222760
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587763`
Commit: [`617b7e7e5e894111a23d2014c27b66e356984945`](https://github.com/NixOS/nixpkgs/commit/617b7e7e5e894111a23d2014c27b66e356984945) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/617b7e7e5e894111a23d2014c27b66e356984945..pull/587763/head))
Merge: [`6fe9ba8c7bbb8738e0c475417103a8a20e6edbbd`](https://github.com/NixOS/nixpkgs/commit/6fe9ba8c7bbb8738e0c475417103a8a20e6edbbd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43577140249/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cpi06l1ry3pa3ixyqb942525h1fj1grw-python3.14-translation-finder-3.4.0 \
  /nix/store/wq0d0lwg5az1bpx5kjnip5180mzapsbj-python3.14-translation-finder-3.4.0-dist \
  /nix/store/dknkd921bsjsnmc9nlww075433qcn692-python3.14-weblate-language-data-2026.10-dist \
  /nix/store/ix3xnr8pagxmbhljg7dhmsjv2j733jla-python3.13-translate-toolkit-3.19.19 \
  /nix/store/wd4r81m57cpy328gv6dckjriqxxrhdbf-python3.13-translation-finder-3.4.0-dist \
  /nix/store/j0lzxfcay5k2k01n1242xz4s6hwkwl6f-python3.13-weblate-language-data-2026.10 \
  /nix/store/jviy8b7i41y88b8n6yvmzfbnma9fpr72-python3.13-translation-finder-3.4.0 \
  /nix/store/ak7vlylhhvr8dw0x6dw1ahh9af6i15l1-tortoisehg-7.2.2-dist \
  /nix/store/lmwkmn46ih3ly7gxjnwx06d8wkqw8wbb-weblate-2026.9.1-static \
  /nix/store/6qmhp8agxffwz0zswx23fski0y2a2sfk-python3.14-iniparse-0.5.3-dist \
  /nix/store/rbmbqhknm1hnwd91gwd0w4vim1wisl41-python3.13-weblate-language-data-2026.10-dist \
  /nix/store/2ql27bv7la9k7zvfwryc8ipmx0z4l7jm-weblate-2026.9.1-dist \
  /nix/store/4sw82wh9ipbmmkcwf28bhkwvvfmadrjx-python3.14-iniparse-0.5.3 \
  /nix/store/a4z64cr7v2h0id0ncp71bmblvbvrkfww-weblate-2026.9.1 \
  /nix/store/ja8xddij4qgwdl12snmf91jshbvaj63f-python3.14-translate-toolkit-3.19.19 \
  /nix/store/s7v545p0npfhb48rjw1qz9mmkh1gmxdi-python3.13-iniparse-0.5.3 \
  /nix/store/5lz3p9aj5wmavkhvsn6hwsgr537brkvv-python3.14-weblate-language-data-2026.10 \
  /nix/store/rxj1axr3khy6h81ccyqbwl8pifd6a8r2-python3.13-translate-toolkit-3.19.19-dist \
  /nix/store/iy1d8fcd5k20bi1gcd1pq50pf82n7py0-python3.14-translate-toolkit-3.19.19-dist \
  /nix/store/h9q2ddcb0f2v08sh6papnc4nal3pwxwv-crudini-0.9.6 \
  /nix/store/2pm5hy8q5ha92c11zpzjlggjixsp02xk-python3.13-iniparse-0.5.3-dist \
  /nix/store/shksw60n2pbqsqipqbcbkci350si4fmd-crudini-0.9.6-dist \
  /nix/store/awb569m1m8sjmkbxb1gwy5br70vsyiy4-tortoisehg-7.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8karp2ljgdpn9qzimia3qfxv7j4j0f8m-tortoisehg-7.2.2-dist \
  /nix/store/k6w066m6clqzm47cnil9yfhk3l9csyvg-python3.13-weblate-language-data-2026.10 \
  /nix/store/gndv2dj25l56a2cc0pjhsd30hacm1rsg-python3.14-weblate-language-data-2026.10 \
  /nix/store/h2raykby64jyfk6532czcp7p3zc215h3-weblate-2026.9.1 \
  /nix/store/is09ircv0yxil36wpym4l2zq0phqn1b0-python3.13-translation-finder-3.4.0 \
  /nix/store/jhsrhgj7ywvfzwqxnxj16s6nj33jgj1z-python3.13-iniparse-0.5.3 \
  /nix/store/ygy74d3z0y0baz0ca0rc7x21zsznm6lz-python3.13-translate-toolkit-3.19.19 \
  /nix/store/pgzhxkg155x2426xxxiq6ilzsd3ns6b4-python3.14-weblate-language-data-2026.10-dist \
  /nix/store/yvlzi2v6ihxcmd8dcksfj3vzi9sgp7lw-python3.14-iniparse-0.5.3 \
  /nix/store/8sfnr7lj84mvkcia1nv0b7q2c1mi95d0-weblate-2026.9.1-static \
  /nix/store/x4y3vsacj6dx3gdc6gwvk15pkpzdaibh-crudini-0.9.6-dist \
  /nix/store/1spa68dhwmn3kqn8rf7p2r14qw51znpc-weblate-2026.9.1-dist \
  /nix/store/d64y6hm9prk12wfxhrnz180ai76czs7p-python3.13-translate-toolkit-3.19.19-dist \
  /nix/store/3xab7z03lk5z515ckz2p7qpb32dvpb0w-crudini-0.9.6 \
  /nix/store/ynb511baxv8zdb1c824hi5xgvj08h81g-python3.14-iniparse-0.5.3-dist \
  /nix/store/0rmcc270vbpn9wcsj85xvv7qwbp6zwpk-tortoisehg-7.2.2 \
  /nix/store/zz2qx503vn4di6mn5ps0z2bf0xda8s59-python3.13-weblate-language-data-2026.10-dist \
  /nix/store/8asx2bdhcdky5a9qzfxsvjzs9ngwj99l-python3.14-translation-finder-3.4.0-dist \
  /nix/store/6qqlvazscjmmx84pw0spnlyhls7i8sq2-python3.14-translate-toolkit-3.19.19-dist \
  /nix/store/7ph4km9l7bb6jly7khz4nv0jqmhki3kn-python3.14-translate-toolkit-3.19.19 \
  /nix/store/qyzalq4cwnbqp275zmmdhskgx85sz8cb-python3.14-translation-finder-3.4.0 \
  /nix/store/5zc4f9aas8bzsf39sf77d54awi21w35d-python3.13-iniparse-0.5.3-dist \
  /nix/store/vw04lrbnl2gnwkz222z4pv7pynnvmm48-python3.13-translation-finder-3.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8rwsggcksc9qxms7laga4dzqibdyipfn-crudini-0.9.6 \
  /nix/store/idzvhx6xiqz57j93z1akvvidm03ylpg1-crudini-0.9.6-dist \
  /nix/store/2fjk3jl4gfr8ppskwppfy8k5jpncsa53-python3.14-weblate-language-data-2026.10 \
  /nix/store/c49qpp7nrj8jqxkasj4d0hxz2xqlg9q8-python3.13-iniparse-0.5.3 \
  /nix/store/aig9i8jq6194s950x02f1k36s431i50c-python3.13-translate-toolkit-3.19.19-dist \
  /nix/store/mrgdczjsj4v1khf708kpxxa53qj5n23n-python3.13-translation-finder-3.4.0-dist \
  /nix/store/prlabdnkzm7ajynim3mc2c4c33asyxdk-python3.13-translate-toolkit-3.19.19 \
  /nix/store/2lkpq98cx07ac0kvcknc528xm4ybshgd-python3.14-translate-toolkit-3.19.19 \
  /nix/store/bf8w0g34rsixdh2m42yqcbdw05fk87vc-python3.13-weblate-language-data-2026.10 \
  /nix/store/09fr47a6jbvwmnmwbaw4fskxklnqamqm-python3.13-weblate-language-data-2026.10-dist \
  /nix/store/jxm2axrjbrwgqxsvlcym4n22xcdhh6cx-python3.14-translation-finder-3.4.0-dist \
  /nix/store/z4kdhl7wic3hjx82gdpandl8rvgw5csd-python3.13-iniparse-0.5.3-dist \
  /nix/store/9qvckp8mw3lbn2n7gx7r0ic02lqhyx87-python3.14-weblate-language-data-2026.10-dist \
  /nix/store/81w9zmhv64ifx524i6v0qrhjcjwljd47-python3.14-iniparse-0.5.3-dist \
  /nix/store/75x4hx1r1pq6ad1nmmghx3dn1yk3fzmq-python3.14-iniparse-0.5.3 \
  /nix/store/7vcr0sn54y9iky3rf4lhkb2c033l2r2x-python3.14-translation-finder-3.4.0 \
  /nix/store/h5q86i4z5xxq0x0zri18gdga7gwf7fbv-python3.14-translate-toolkit-3.19.19-dist \
  /nix/store/ga0i8qg0iwhwrgfbc43c5h63zlci6p89-python3.13-translation-finder-3.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- python313Packages.iniparse
- crudini
- python313Packages.translation-finder
- python314Packages.iniparse
- python313Packages.translate-toolkit
- python313Packages.weblate-language-data
- python314Packages.translate-toolkit
- python314Packages.weblate-language-data
- python314Packages.translation-finder
- tortoisehg
- weblate

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- python313Packages.iniparse
- crudini
- python313Packages.translate-toolkit
- python314Packages.iniparse
- python313Packages.translation-finder
- python313Packages.weblate-language-data
- python314Packages.translation-finder
- python314Packages.translate-toolkit
- python314Packages.weblate-language-data
- tortoisehg
- weblate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- crudini
- python313Packages.iniparse
- python313Packages.translate-toolkit
- python313Packages.translation-finder
- python313Packages.weblate-language-data
- python314Packages.iniparse
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.weblate-language-data
