From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] yarn-berry: 4.13.0 -> 4.14.1
Date: Wed, 29 Apr 2026 23:22:11 +0000
Message-ID: <513745.c4348216114@nixpkgs.nixlore.dev>
In-Reply-To: <513745@nixpkgs.nixlore.dev>
References: <513745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513745#issuecomment-4348216114
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513745 -p yarn-berry_4 -p yarn-berry_4.tests -p yarn-berry_3 -p yarn-berry_3.tests`
Commit: [`ac13b13b73c8b324f5dc1034e19aca04c348ca10`](https://github.com/NixOS/nixpkgs/commit/ac13b13b73c8b324f5dc1034e19aca04c348ca10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac13b13b73c8b324f5dc1034e19aca04c348ca10..pull/513745/head))
Merge: [`b7d91cc1a55038dad9e4671f52a4fa3cac430399`](https://github.com/NixOS/nixpkgs/commit/b7d91cc1a55038dad9e4671f52a4fa3cac430399)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25132794135

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513745-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/l5p26kwdm8adr05c2q37p237m5llqv5m-yarn-berry-3.8.7 \
  /nix/store/aaphpg4kdyrkjyif8kysbgjqx4h2xmqx-svgo-4.0.1 \
  /nix/store/fvfrxmv83hz3vc9zsav9n4lc3z3bgffi-yarn-berry-3.8.7-test-version \
  /nix/store/3ia7x4hdlmvh691153a8rji7mj8b4di3-yarn-lock-converter-0.0.2 \
  /nix/store/z223p16jprq54wk0kb6cmnmbwnm7ffwr-yarn-berry-4.14.1 \
  /nix/store/534ikx2bpmwigcnib77c3d9hi3z9hvsd-corepack-0.34.7 \
  /nix/store/g0s3a7fgkvzz13psv1pz2lac72627hra-katex-0.16.28 \
  /nix/store/dyhx0gc483sn1apbzl3rvqj0ykf13wlp-prettier-3.6.2 \
  /nix/store/v8rwmlmmn4wh15a1z2lfmsd8jq6vx9nl-yarn-berry-4.14.1-test-version
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513745-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/1wqysmwmf5cvywl3ay057s58z5icrd48-yarn-berry-3.8.7 \
  /nix/store/lx38k7bfdza2vvzjzcmsdhd1hxw78kvr-svgo-4.0.1 \
  /nix/store/rxv14gyy7v8v01v59b94d80fbwxgk035-yarn-berry-3.8.7-test-version \
  /nix/store/cghrx2gdj0ixigmjdzh9wzbczbyyhmn2-yarn-lock-converter-0.0.2 \
  /nix/store/caaiqgvibrpy1sv3lf6ln09n44xqkbn3-yarn-berry-4.14.1 \
  /nix/store/f5kak7bwn3l7k19h6dgvjmis8l2wivw0-corepack-0.34.7 \
  /nix/store/smg90738zqhs8cpmsq6ifmxrcjfrlqg7-katex-0.16.28 \
  /nix/store/wdc71x3ym2hbpdsvxmyzvnilirdil5c8-prettier-3.6.2 \
  /nix/store/hdmjr81d4a955rka3gi3bwn0ydxzf3j3-yarn-berry-4.14.1-test-version
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513745-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/h6adda1rlgwmnvxpqk2lp65iw7ybs9mj-yarn-berry-3.8.7 \
  /nix/store/12hhv67mv7qlx0nwjjfp0bgfjff6g9a8-svgo-4.0.1 \
  /nix/store/xqb2fdgcq774yyv42npprn25qnqim9cn-yarn-berry-3.8.7-test-version \
  /nix/store/7kzhq2v3hjr2wgvkara3hjl2qb2pa6q1-yarn-lock-converter-0.0.2 \
  /nix/store/zaapzwawpx811l5ryaxi7n9ml7jmq23p-yarn-berry-4.14.1 \
  /nix/store/p1m4zl4d1k537sm1qmj5jk8f2jbrqbly-corepack-0.34.7 \
  /nix/store/7mk0nbky6pa803zgnx1hg7m08ja1m2mn-katex-0.16.28 \
  /nix/store/jbzsiyl8z0kl51fj0nwyfpipjwgana1z-prettier-3.6.2 \
  /nix/store/jjijvvm3cm7a0idvap6pws9yv5im1jxa-yarn-berry-4.14.1-test-version
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513745-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/8c9qdvk986a3jafv422k5kqjzhr13j4l-yarn-berry-3.8.7 \
  /nix/store/pmr1pxky417d6w3qby1bvyx6mqr2xv6a-svgo-4.0.1 \
  /nix/store/rbn7smfp3r13dvhcljihyvsyagz3d3z7-yarn-berry-3.8.7-test-version \
  /nix/store/yyf3wzl0zgnym374qfcvafn8irn43qa5-yarn-lock-converter-0.0.2 \
  /nix/store/fg45v22ljsg3f69pd1a8z95z7lfc07vz-yarn-berry-4.14.1 \
  /nix/store/7q4q7xbpxmkqncnmp6s6v0zgaxaglp5h-corepack-0.34.7 \
  /nix/store/lf4rm5kg8ijvkr2n98vklfbrywx8ammf-katex-0.16.28 \
  /nix/store/szq79p69f1ks5a55sdwsgh11gwvpyqcr-prettier-3.6.2 \
  /nix/store/aziv7scy1jgsbfjvs483gd9yjypq1mip-yarn-berry-4.14.1-test-version
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- yarn-berry_3
- yarn-berry_3.tests.svgo
- yarn-berry_3.tests.version
- yarn-berry_3.tests.yarn-lock-converter
- yarn-berry_4
- yarn-berry_4.tests.corepack
- yarn-berry_4.tests.katex
- yarn-berry_4.tests.prettier
- yarn-berry_4.tests.version

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- yarn-berry_3
- yarn-berry_3.tests.svgo
- yarn-berry_3.tests.version
- yarn-berry_3.tests.yarn-lock-converter
- yarn-berry_4
- yarn-berry_4.tests.corepack
- yarn-berry_4.tests.katex
- yarn-berry_4.tests.prettier
- yarn-berry_4.tests.version

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 9 packages built:

- yarn-berry_3
- yarn-berry_3.tests.svgo
- yarn-berry_3.tests.version
- yarn-berry_3.tests.yarn-lock-converter
- yarn-berry_4
- yarn-berry_4.tests.corepack
- yarn-berry_4.tests.katex
- yarn-berry_4.tests.prettier
- yarn-berry_4.tests.version

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 9 packages built:

- yarn-berry_3
- yarn-berry_3.tests.svgo
- yarn-berry_3.tests.version
- yarn-berry_3.tests.yarn-lock-converter
- yarn-berry_4
- yarn-berry_4.tests.corepack
- yarn-berry_4.tests.katex
- yarn-berry_4.tests.prettier
- yarn-berry_4.tests.version
