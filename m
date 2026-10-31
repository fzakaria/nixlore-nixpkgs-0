From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.17.3 -> 2.19.1
Date: Sat, 31 Oct 2026 02:32:31 +0000
Message-ID: <536863.c6537837404@nixpkgs.nixlore.dev>
In-Reply-To: <536863@nixpkgs.nixlore.dev>
References: <536863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536863#issuecomment-6537837404
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 536863 --eval local`
Commit: [`b54d4dc32f0b24e521e36af653a57a675885e631`](https://github.com/NixOS/nixpkgs/commit/b54d4dc32f0b24e521e36af653a57a675885e631) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b54d4dc32f0b24e521e36af653a57a675885e631..pull/536863/head))
Merge: [`1d0328e977e2bf8130cac8cb2f51196f9ae04752`](https://github.com/NixOS/nixpkgs/commit/1d0328e977e2bf8130cac8cb2f51196f9ae04752)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41143305490/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4z7ans0ay5897rcd1gi5f9a9x5naa8pa-giac-with-xcas-2.0.0-19 \
  /nix/store/b1a8vhd8x3m0b2bskq0m972qdrlxzlhn-gp2c-0.0.15 \
  /nix/store/lr86lrdnjk164mw8mj3ndpcpq0q9gmz2-python3.14-cypari2-2.2.4 \
  /nix/store/c0krxidsr0jim619jyjjfkq4vyfc92z9-python3.14-fpylll-0.6.4 \
  /nix/store/2kql63cym14pkjv4imm7nxm48lr8hrwx-sympow-2.023.7 \
  /nix/store/q1pq18cf5fm7i6simnrpf9bd62hma5jm-python3.13-cypari2-2.2.4 \
  /nix/store/sm77cqs8kqdf9jxz0dhy2grqw5x7c9fv-giac-2.0.0-19 \
  /nix/store/mlsxl2y78dfv51j5bxv8rgq1m6fpcqv3-gap-4.15.1 \
  /nix/store/gpsjqbqagzkrfrmgx2hczwpkhlykgq14-python3.14-fpylll-0.6.4-dist \
  /nix/store/6qcl48adnhsl3n6mbnpwa1478nvacrr9-pari-2.17.4 \
  /nix/store/5r655p45pxqr98lrhidfjbiy7h1sxfdc-gap-4.15.1 \
  /nix/store/cpx4p2l8qnm0j2ynvf809wj7vl099vm4-eclib-20250627 \
  /nix/store/3hpsc2ngi0i6a6g3i2icz0shwc41vk6i-sage-10.9 \
  /nix/store/sfk3dpbwiw0gchyg7pdksij8h8zi7giy-gap-4.15.1 \
  /nix/store/4c0v91v8vriwd06lqh0jsix60nnd1f3i-python3.14-cypari2-2.2.4-dist \
  /nix/store/mz7w3p7ci2x5smsb9f0g9jv6hkw73xi1-python3.13-fpylll-0.6.4-dist \
  /nix/store/paq8bz1clh2ngjlp5hmmbkk6b88ggiw0-sage-10.9 \
  /nix/store/693ild13kv9rysiy0gbb8jzbd3pblc13-lcalc-2.2.1 \
  /nix/store/zk4kakcd4zmsfs0p71wk4i8a06505jvi-python3.13-fpylll-0.6.4 \
  /nix/store/dvs2a6wh6f208rdj3s6nz66pk6jb0gs7-giac-2.0.0-19-doc \
  /nix/store/z74c77jn1g0zg4xw42slppd0jfjs795x-python3.13-cypari2-2.2.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lh29p5icgm71n37yaacd95dkrzgm5w18-python3.14-fpylll-0.6.4-dist \
  /nix/store/f044cpv11kv24amyak0fw0vfgaw8ds3y-lcalc-2.2.1 \
  /nix/store/isicc1a9hw21y2mjad9d175vv3vzqqf4-gap-4.15.1 \
  /nix/store/alcckk5kyk4hddbk5i05z6f5673nck2b-python3.13-fpylll-0.6.4 \
  /nix/store/7hnrr1wqdsc8477bccibrwidrskk8y3k-giac-2.0.0-19 \
  /nix/store/nvglcab2vcrc2hz1126sfijgwlxxbi91-giac-2.0.0-19-doc \
  /nix/store/amdkm4rlcdn273bw9lxp1gc4g1sq3b31-python3.14-cypari2-2.2.4-dist \
  /nix/store/7b72c90sqlwm3naywpckm5lnf0rin5rh-python3.14-fpylll-0.6.4 \
  /nix/store/zgjka9wbnllqw227isyp0q489i5d9ixz-sympow-2.023.7 \
  /nix/store/dqapia8r5knwlhivl191ss7qjkwn6pss-gp2c-0.0.15 \
  /nix/store/2g2n5p6q142cj5ji0y5qd69p7p37nb71-python3.13-cypari2-2.2.4-dist \
  /nix/store/y4c02sj1aawjxxidfj8rccbmah14xr2k-gap-4.15.1 \
  /nix/store/isb67l7m97vbcsynp7sl07jmc4nqwbjh-python3.13-fpylll-0.6.4-dist \
  /nix/store/5zkavgf9k1042qwkrpv5rncdvhn6kg9a-eclib-20250627 \
  /nix/store/fqq3zcppca4i4n63kg26a93wm039kmk7-python3.13-cypari2-2.2.4 \
  /nix/store/4g5v10n2qb21qijnivqm2l7jpm46ih3y-pari-2.17.4 \
  /nix/store/pvbmpbql08sf2i7jziqf4ppai6dx2yyx-python3.14-cypari2-2.2.4 \
  /nix/store/9xrcmkqaq4ns8qx1ai53gb6n2divh8y7-giac-with-xcas-2.0.0-19
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6qx4cmsp0b0dhfqxp1li3hffjvi5q6dd-python3.14-fpylll-0.6.4 \
  /nix/store/0fqg5gd1146y2rzpzr84ybz03jgwd3rd-giac-2.0.0-19-doc \
  /nix/store/gm34qjdjpcchfv9zmawlq84sznx66h6p-giac-2.0.0-19 \
  /nix/store/dkw3ng0ngkjwpcs8kcwcfq3gvj9d7999-gap-4.15.1 \
  /nix/store/58ms5crgkxywx1h83p7fw2wq2rv3w88v-python3.13-fpylll-0.6.4 \
  /nix/store/i6vr0wc0mrk1rbfrc22zaw9iixilsk27-python3.13-fpylll-0.6.4-dist \
  /nix/store/ykvrz0a613k76kmsbkp2x2mv82pq222i-pari-2.17.4 \
  /nix/store/4ki3wq53lfh3n4giss9zqih7cpvl609d-python3.14-fpylll-0.6.4-dist \
  /nix/store/6gz674zc78mf01cxlycm6pyfnwx2frxf-python3.13-cypari2-2.2.4-dist \
  /nix/store/wsmq8sbqb23bl2rhkapi5gq4lwz0qp9n-lcalc-2.2.1 \
  /nix/store/p6lc21459266b5jsxcm1kabsff6mmgkf-python3.14-cypari2-2.2.4-dist \
  /nix/store/4kbdx69nfds3mgh9fb1xkdbgvvwddk8b-gap-4.15.1 \
  /nix/store/09cmvk8jgzn5gmczgz81cd1xxlb1hdjv-python3.13-cypari2-2.2.4 \
  /nix/store/mz3nc6hxj54s7sbjizyjicaxbdkrf50h-eclib-20250627 \
  /nix/store/j38nc340p7p184fz42cms3a7sifh2il9-sympow-2.023.7 \
  /nix/store/l7z036p4y1cl9z4442ad70inamwspx8k-gap-4.15.1 \
  /nix/store/r6cg13dmm322lc1dnzrfh0slxk9m20i6-python3.14-cypari2-2.2.4 \
  /nix/store/kjx4mn64c0am5zcaa3l5jhsclsccp8ry-gp2c-0.0.15
```
---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- gap
- gap-minimal
- gap-full
- eclib
- gp2c
- lcalc
- pari
- python313Packages.cypari2
- python313Packages.fpylll
- python314Packages.cypari2
- python314Packages.fpylll
- giac-with-xcas
- giac
- sympow
- sage
- sageWithDoc

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- gap
- sage
- sageWithDoc

  :white_check_mark: 13 packages built:

- gap-minimal
- gap-full
- eclib
- gp2c
- lcalc
- pari
- python313Packages.cypari2
- python313Packages.fpylll
- python314Packages.cypari2
- python314Packages.fpylll
- giac-with-xcas
- giac
- sympow

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- sage
- sageWithDoc

  :white_check_mark: 13 packages built:

- eclib
- gap
- gap-full
- gap-minimal
- giac
- gp2c
- lcalc
- pari
- python313Packages.cypari2
- python313Packages.fpylll
- python314Packages.cypari2
- python314Packages.fpylll
- sympow
