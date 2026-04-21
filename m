From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qlever: init at 0.5.46
Date: Tue, 21 Apr 2026 21:55:42 +0000
Message-ID: <512128.c4292089000@nixpkgs.nixlore.dev>
In-Reply-To: <512128@nixpkgs.nixlore.dev>
References: <512128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512128#issuecomment-4292089000
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#512128](https://github.com/NixOS/nixpkgs/pull/512128)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512128`
Commit: [`3d97836835f2fb5ff517d4b1c6a16ac28ce173f3`](https://github.com/NixOS/nixpkgs/commit/3d97836835f2fb5ff517d4b1c6a16ac28ce173f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d97836835f2fb5ff517d4b1c6a16ac28ce173f3..pull/512128/head))
Merge: [`087e4ee5eb0ae2aeced780de7c5af85f202f6f19`](https://github.com/NixOS/nixpkgs/commit/087e4ee5eb0ae2aeced780de7c5af85f202f6f19)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/24744661280

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512128-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://eljamm-untrusted.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  eljamm-untrusted.cachix.org-1:SwaioIF3bHK/3aboi29Xe7hAIVuJZsLEd5AGEXSqbLM=
  ' \
  /nix/store/ny0k3r6vqazd7vgc4hmhxghk4lqvbf9b-python3.13-requests-sse-0.5.3 \
  /nix/store/l75hvfrq0yqsqrqh52gjsb5ipkqh5m1j-python3.13-requests-sse-0.5.3-dist \
  /nix/store/6nsq5czc15jjpibq0w0k1996cg1v0h7k-python3.14-requests-sse-0.5.3 \
  /nix/store/lv68h9c0k4l5i92ds5xip59c9rvw33av-python3.14-requests-sse-0.5.3-dist \
  /nix/store/vgbckqgw03d9adqgaq28892zg7cfgszi-qlever-control-0.5.46 \
  /nix/store/h75la4bn99jcp34gkhlvidrgw0cvz1ll-qlever-control-0.5.46-dist \
  /nix/store/z7bsvrqwqcjqs2mr7l35k827baagl6xf-qlever-0.5.46
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512128-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://eljamm-untrusted.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  eljamm-untrusted.cachix.org-1:SwaioIF3bHK/3aboi29Xe7hAIVuJZsLEd5AGEXSqbLM=
  ' \
  /nix/store/c6xsi77v8975pjhps5dsa8z004sp73ak-python3.13-requests-sse-0.5.3 \
  /nix/store/v7vmvrpggjzaxc2fwxxhnglxm2qbsjz1-python3.13-requests-sse-0.5.3-dist \
  /nix/store/zw2vg67j2wszg1dka4zjcgs3jr41q7gc-python3.14-requests-sse-0.5.3 \
  /nix/store/cpbrddpq96bm138ijzaagzs4d1rcllq1-python3.14-requests-sse-0.5.3-dist \
  /nix/store/y490kqj2r0hy7pvpzlpf3yjysg98pv11-qlever-0.5.46 \
  /nix/store/80cb598g3m7kwlzl2wv4yrzdklrpkc0h-qlever-control-0.5.46 \
  /nix/store/pxz66c68hf2gvnn8yvcqvjsh965cxpgl-qlever-control-0.5.46-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512128-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://eljamm-untrusted.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  eljamm-untrusted.cachix.org-1:SwaioIF3bHK/3aboi29Xe7hAIVuJZsLEd5AGEXSqbLM=
  ' \
  /nix/store/gki1jzf0p4xqcb758m9y7mzm58znq4vw-python3.13-requests-sse-0.5.3 \
  /nix/store/m157p69y2vwsh31qaj1j2j8npx52ba4a-python3.13-requests-sse-0.5.3-dist \
  /nix/store/0iyv48chcaw24hlk8hnc96r43r35h99c-python3.14-requests-sse-0.5.3 \
  /nix/store/pyfgkw22mwff543i39sf0b5rlii8nqin-python3.14-requests-sse-0.5.3-dist \
  /nix/store/ji8qxyfqm4g18h4kdl0rsaajm1cmwpam-qlever-control-0.5.46 \
  /nix/store/a30f9n8iz41fcjkn978m495wc0r552n5-qlever-control-0.5.46-dist \
  /nix/store/brr2i05h20g64w3j4f2nsmiyd58l2959-qlever-0.5.46
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512128-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://eljamm-untrusted.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  eljamm-untrusted.cachix.org-1:SwaioIF3bHK/3aboi29Xe7hAIVuJZsLEd5AGEXSqbLM=
  ' \
  /nix/store/9ccpxialvyxia290ggc60wwy922zqjz9-python3.13-requests-sse-0.5.3 \
  /nix/store/5jrz50xwjmfd73h3ldcxrrn80pkd0hnf-python3.13-requests-sse-0.5.3-dist \
  /nix/store/crn10ihmykzi0a4ydvjqcqqsx2s5vjhx-python3.14-requests-sse-0.5.3 \
  /nix/store/n0zm0ky7sk3annc9rpz7q6r48vvpnqcf-python3.14-requests-sse-0.5.3-dist \
  /nix/store/l2whhjcifm5bq1cl7sxagf6pcdi62in8-qlever-0.5.46 \
  /nix/store/610byiymd453xrkaxrsdv3yhxncqy4xm-qlever-control-0.5.46 \
  /nix/store/bscab34qcxwch2m2d01hq3q1nsv90yaj-qlever-control-0.5.46-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.requests-sse
- python313Packages.requests-sse.dist
- python314Packages.requests-sse
- python314Packages.requests-sse.dist
- qlever
- qlever-control
- qlever-control.dist

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.requests-sse
- python313Packages.requests-sse.dist
- python314Packages.requests-sse
- python314Packages.requests-sse.dist
- qlever
- qlever-control
- qlever-control.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- python313Packages.requests-sse
- python313Packages.requests-sse.dist
- python314Packages.requests-sse
- python314Packages.requests-sse.dist
- qlever
- qlever-control
- qlever-control.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- python313Packages.requests-sse
- python313Packages.requests-sse.dist
- python314Packages.requests-sse
- python314Packages.requests-sse.dist
- qlever
- qlever-control
- qlever-control.dist
