From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.multi-key-dict: 2.0.3 -> 2.0.4
Date: Sat, 07 Nov 2026 09:33:26 +0000
Message-ID: <583578.c6705106184@nixpkgs.nixlore.dev>
In-Reply-To: <583578@nixpkgs.nixlore.dev>
References: <583578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583578#issuecomment-6705106184
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583578`
Commit: [`2ac97780125c3bda282f3d52bd74ef7b3457c8d1`](https://github.com/NixOS/nixpkgs/commit/2ac97780125c3bda282f3d52bd74ef7b3457c8d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ac97780125c3bda282f3d52bd74ef7b3457c8d1..pull/583578/head))
Merge: [`0c66866002c686e26354183a049e57975f855a69`](https://github.com/NixOS/nixpkgs/commit/0c66866002c686e26354183a049e57975f855a69)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42359001639/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5fl2lfkpr40jdi7qdpjbz89cl0p5bnr7-python3.14-multi-key-dict-2.0.4 \
  /nix/store/w2fg3hazp20ljfigg2czpgpjrziz7fv2-python3.14-multi-key-dict-2.0.4-dist \
  /nix/store/hdx84an88vbdv67mp5jxhcsbaqxi665q-python3.14-python-jenkins-1.8.3-dist \
  /nix/store/wk9gy5ipi4w82i3ai8bki5q46n88mc5n-python3.14-jenkins-job-builder-6.5.0 \
  /nix/store/7iqw2z0clq6c93s81xp03iyqh8cdrbn4-python3.14-jenkins-job-builder-6.5.0 \
  /nix/store/4xsb914l9f4hy0lny4l8fx7pzfqljrnz-python3.14-jenkins-job-builder-6.5.0-dist \
  /nix/store/m3095zmv083f3k17cf81ldgvngjkjg7m-python3.13-jenkins-job-builder-6.5.0-dist \
  /nix/store/1zk0hgzbzgad0s8blg7mx7sqk2gsd6mj-python3.13-multi-key-dict-2.0.4 \
  /nix/store/vsvshl18k7r6hnis973x4m99pn962yqn-python3.13-python-jenkins-1.8.3-dist \
  /nix/store/16sxm65i936z50qlqn35dw9cl816v8a1-python3.13-python-jenkins-1.8.3 \
  /nix/store/d0svp4d09j3i5yfmj83a8bylcib5v1rh-python3.14-python-jenkins-1.8.3 \
  /nix/store/ns420a5yp1x1gq17zmaagjpb6502fxf8-python3.13-jenkins-job-builder-6.5.0 \
  /nix/store/sdfhg2aiyyhyp9k26ig48yvrryk3fcpj-python3.14-jenkins-job-builder-6.5.0-dist \
  /nix/store/4dyb3016xxyhlbsh3zyf9xbf35aimywq-python3.13-multi-key-dict-2.0.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0c1jfsbwhlj85k2f2vvxkb83v12ywhf7-python3.13-multi-key-dict-2.0.4-dist \
  /nix/store/1ybkk1zx2adk2nangzqraddk3a0jd7hd-python3.14-multi-key-dict-2.0.4-dist \
  /nix/store/kfv7vgm40nd1li3m3xzrrnfhzad4q3ab-python3.14-jenkins-job-builder-6.5.0-dist \
  /nix/store/4iplv5ssvc6n5r27lyyf5mdhyf4n4ynm-python3.14-jenkins-job-builder-6.5.0-dist \
  /nix/store/mf6bqcafd6sxi4gz2i06chaqgc9y117v-python3.14-python-jenkins-1.8.3-dist \
  /nix/store/arznd05dis5qwlwqf8wgkg57285nhqpi-python3.14-multi-key-dict-2.0.4 \
  /nix/store/ym4jg81rv2i3b76j81lb388na3pg626s-python3.14-python-jenkins-1.8.3 \
  /nix/store/g0n8q871mhmv97014kvqmzi4nypjq1jf-python3.13-multi-key-dict-2.0.4 \
  /nix/store/arrdlbcmm2ywiadyx6lsjnkk4fzjrnvg-python3.13-python-jenkins-1.8.3 \
  /nix/store/svl7m7cffiwz889givsh1bqmypp5im6y-python3.14-jenkins-job-builder-6.5.0 \
  /nix/store/x6p82ilmf04w2himyxb06gn2lgswf16m-python3.13-jenkins-job-builder-6.5.0 \
  /nix/store/k4qj0ci1kmv545w8fz8dn0y3akzxdwkp-python3.14-jenkins-job-builder-6.5.0 \
  /nix/store/mdlkagh61wzn3hr8774f12m1rgyg1sb6-python3.13-jenkins-job-builder-6.5.0-dist \
  /nix/store/i1fd24vaw3n0sfs4f7dgzdlz7fypfrjb-python3.13-python-jenkins-1.8.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kfdnbzzc31z0rjlc0nf53ia0abnmib8r-python3.14-multi-key-dict-2.0.4-dist \
  /nix/store/l55sp2q69qswp09fhclwwzmkjp46jlsc-python3.13-jenkins-job-builder-6.5.0-dist \
  /nix/store/8zlimajzbsr3bzrl10qfp242qm8a647i-python3.14-python-jenkins-1.8.3 \
  /nix/store/67v6f170qahpxg0glpsb7ddnl35ivyb2-python3.13-jenkins-job-builder-6.5.0 \
  /nix/store/sw6sxfh6xzwzaqsr1j577np0inm67rm6-python3.13-python-jenkins-1.8.3 \
  /nix/store/2jpw4m21mdcm5dzwz394cf1vwp3hny5b-python3.13-python-jenkins-1.8.3-dist \
  /nix/store/hvidl3fyvrnmzghc2zp1di7jcgxlxv2y-python3.14-jenkins-job-builder-6.5.0-dist \
  /nix/store/d5sigpvyw5kcjswl12pra3hrx0hm3p5l-python3.14-jenkins-job-builder-6.5.0-dist \
  /nix/store/yfyzvx4cygqzyq3rp7jafm41k4m3yqd0-python3.13-multi-key-dict-2.0.4-dist \
  /nix/store/88g46b8cbkrwh631i0mhzr496lsw8jcp-python3.14-jenkins-job-builder-6.5.0 \
  /nix/store/fz8nwk182kmlp8v8d8n0k0kib41wdx2i-python3.14-jenkins-job-builder-6.5.0 \
  /nix/store/g26rb9x6f1mjbi9abznccnzjx17pf6gq-python3.13-multi-key-dict-2.0.4 \
  /nix/store/01yxyij9rr8ny71iwksddrz159mivy09-python3.14-python-jenkins-1.8.3-dist \
  /nix/store/nvgf2v8rgrc3lkd7g4wsg6v55cnyar6a-python3.14-multi-key-dict-2.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.multi-key-dict
- python313Packages.python-jenkins
- python313Packages.jenkins-job-builder
- python314Packages.multi-key-dict
- python314Packages.jenkins-job-builder
- jenkins-job-builder
- python314Packages.python-jenkins

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.multi-key-dict
- python313Packages.python-jenkins
- python314Packages.jenkins-job-builder
- python314Packages.multi-key-dict
- python314Packages.python-jenkins
- jenkins-job-builder
- python313Packages.jenkins-job-builder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- jenkins-job-builder
- python313Packages.jenkins-job-builder
- python313Packages.multi-key-dict
- python313Packages.python-jenkins
- python314Packages.jenkins-job-builder
- python314Packages.multi-key-dict
- python314Packages.python-jenkins
