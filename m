From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: add package tests
Date: Sat, 25 Apr 2026 15:22:45 +0000
Message-ID: <513391.c4319941079@nixpkgs.nixlore.dev>
In-Reply-To: <513391@nixpkgs.nixlore.dev>
References: <513391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513391#issuecomment-4319941079
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513391 -p yarn-berry_4 -p yarn-berry_4.tests -p yarn-berry_3 -p yarn-berry_3.tests`
Commit: [`e4f8debd53fcf403d39adff7f631f10251cd3aed`](https://github.com/NixOS/nixpkgs/commit/e4f8debd53fcf403d39adff7f631f10251cd3aed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e4f8debd53fcf403d39adff7f631f10251cd3aed..pull/513391/head))
Merge: [`b6580d95d4387cc0a957b35b3acc352b06febdc0`](https://github.com/NixOS/nixpkgs/commit/b6580d95d4387cc0a957b35b3acc352b06febdc0)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/24934023860

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513391-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/l5p26kwdm8adr05c2q37p237m5llqv5m-yarn-berry-3.8.7 \
  /nix/store/aaphpg4kdyrkjyif8kysbgjqx4h2xmqx-svgo-4.0.1 \
  /nix/store/fvfrxmv83hz3vc9zsav9n4lc3z3bgffi-yarn-berry-3.8.7-test-version \
  /nix/store/3ia7x4hdlmvh691153a8rji7mj8b4di3-yarn-lock-converter-0.0.2 \
  /nix/store/1svjsh9nwy9q0arbghi4swcz0b8cmym4-yarn-berry-4.13.0 \
  /nix/store/p6yb2p7nmd8ww5rqqkl35y8c5hzzw7x6-corepack-0.34.7 \
  /nix/store/rhc0m0ps70m5nfjhas6walkp5pk24kz4-katex-0.16.28 \
  /nix/store/981pqf7wq6p2m4g6yvrkb1d06gsh8z32-prettier-3.6.2 \
  /nix/store/zbp1hag6g6dkwr0a67gcdasx8cxwkzd0-yarn-berry-4.13.0-test-version
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513391-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/1wqysmwmf5cvywl3ay057s58z5icrd48-yarn-berry-3.8.7 \
  /nix/store/lx38k7bfdza2vvzjzcmsdhd1hxw78kvr-svgo-4.0.1 \
  /nix/store/rxv14gyy7v8v01v59b94d80fbwxgk035-yarn-berry-3.8.7-test-version \
  /nix/store/cghrx2gdj0ixigmjdzh9wzbczbyyhmn2-yarn-lock-converter-0.0.2 \
  /nix/store/kwn5m8pqab1z7n35689pvzzy1hbs5y6f-yarn-berry-4.13.0 \
  /nix/store/0hink8yws7p1m95vy0k43qq22c6bx7qv-corepack-0.34.7 \
  /nix/store/rwlwiimknvplrxj7y2ml7z7f8dw3a9rh-katex-0.16.28 \
  /nix/store/lgrfjzfzqsf377w1qgw5ppp98jwd7xjj-prettier-3.6.2 \
  /nix/store/8fkb6cd20n51njdg9cpy0xngzni8kjfn-yarn-berry-4.13.0-test-version
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513391-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/h6adda1rlgwmnvxpqk2lp65iw7ybs9mj-yarn-berry-3.8.7 \
  /nix/store/12hhv67mv7qlx0nwjjfp0bgfjff6g9a8-svgo-4.0.1 \
  /nix/store/xqb2fdgcq774yyv42npprn25qnqim9cn-yarn-berry-3.8.7-test-version \
  /nix/store/7kzhq2v3hjr2wgvkara3hjl2qb2pa6q1-yarn-lock-converter-0.0.2 \
  /nix/store/5qdcrz929n4crbmmjbf2m63pjn1rqsrz-yarn-berry-4.13.0 \
  /nix/store/0q93jb6kvrrqxafqk5q6a9a7ny8kw4da-corepack-0.34.7 \
  /nix/store/qdmaysh7gj4fnxmvsf46sh30b7d0704q-katex-0.16.28 \
  /nix/store/2hrxz98f09l2l45l28aimn43475xb5fb-prettier-3.6.2 \
  /nix/store/y7k2rvfnccd8iji2rydb86sk020vm46n-yarn-berry-4.13.0-test-version
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513391-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/8c9qdvk986a3jafv422k5kqjzhr13j4l-yarn-berry-3.8.7 \
  /nix/store/pmr1pxky417d6w3qby1bvyx6mqr2xv6a-svgo-4.0.1 \
  /nix/store/rbn7smfp3r13dvhcljihyvsyagz3d3z7-yarn-berry-3.8.7-test-version \
  /nix/store/yyf3wzl0zgnym374qfcvafn8irn43qa5-yarn-lock-converter-0.0.2 \
  /nix/store/px13xgr16vrqz3z6a4jz39ii26s16gsb-yarn-berry-4.13.0 \
  /nix/store/ygn52rvhbp7pqiyx4j290p6hgd20qxj5-corepack-0.34.7 \
  /nix/store/760bxvhmxyhgsv68qd95w0wrj3bk7gra-katex-0.16.28 \
  /nix/store/knbvzb4pjrnczbqa46qav0qav24a1ik3-prettier-3.6.2 \
  /nix/store/skzhcvbg3q8ywd99zz81baffr246inl7-yarn-berry-4.13.0-test-version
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
### `x86_64-darwin` (sandbox = true)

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
### `aarch64-darwin` (sandbox = true)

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
