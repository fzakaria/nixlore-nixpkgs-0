From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.patool: 4.0.5 -> 4.1.0
Date: Fri, 23 Oct 2026 03:20:36 +0000
Message-ID: <559520.c6356577816@nixpkgs.nixlore.dev>
In-Reply-To: <559520@nixpkgs.nixlore.dev>
References: <559520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559520#issuecomment-6356577816
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559520`
Commit: [`ffda5bd969ccc35babac72393c783e2b05591af8`](https://github.com/NixOS/nixpkgs/commit/ffda5bd969ccc35babac72393c783e2b05591af8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffda5bd969ccc35babac72393c783e2b05591af8..pull/559520/head))
Merge: [`f33e7eaa8ce7657d029f868d1ddbf75df981797d`](https://github.com/NixOS/nixpkgs/commit/f33e7eaa8ce7657d029f868d1ddbf75df981797d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39888182381/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wj9jwxmwdczjqdq43mlham9yyzsidc53-python3.13-datalad-1.3.4-dist \
  /nix/store/b5dvyf8jrrlsi4n6b2r1zhmliphl2ygg-python3.13-heudiconv-1.5.1-dist \
  /nix/store/5lbi12bvnfd1366gcd6l8860bgn5xahc-python3.14-datalad-1.3.4 \
  /nix/store/i7yz5kbcdvjv3i5zdhx5998wdma75540-python3.14-heudiconv-1.5.1-dist \
  /nix/store/nfxdn2msbb2iqr2cmr5szqbsnmh5nbnb-python3.14-datalad-1.3.4 \
  /nix/store/xfj3j8r07zqwy4ix9iw7q8xvab122fpn-python3.13-patool-4.1.0-dist \
  /nix/store/s1qy5bw7svrxl8rgi3hzmhasfsa3cna0-crosspatch-1.1.5 \
  /nix/store/ynqnq4j3swbplja12kmf70w3lik0ish4-python3.14-patool-4.1.0-dist \
  /nix/store/lii054042vwz1fcp4hiz6mf3x1hrwwqm-python3.13-pyunpack-0.3 \
  /nix/store/7c8iyr1cyl7s5b2zqs3qvnq7lyr44f0m-python3.14-patool-4.1.0 \
  /nix/store/zljddjjzsxv1qksw50wbbvrskrn2np55-python3.14-pyunpack-0.3-dist \
  /nix/store/jdv7q48ahfly9nsqgjicvmk0axv9ir7y-python3.14-datalad-1.3.4-dist \
  /nix/store/h4bxhrpq0iv38kvjibsk24x4y5kx0ifp-python3.13-pyunpack-0.3-dist \
  /nix/store/nnvb7wrgvdwgk9k2s0a94g62m2mi66zf-python3.13-datalad-1.3.4 \
  /nix/store/b0r1k4ahl1imlcxarzg8fagknrzibxg8-python3.13-patool-4.1.0 \
  /nix/store/5kszdnqr5nvrpmlv4iqaxbby23mqxbaf-python3.13-heudiconv-1.5.1 \
  /nix/store/xr4954lhmdcc7h4l1ha11maripy94gxy-python3.14-pyunpack-0.3 \
  /nix/store/npd4r7rpgrzrf50440v36k25ryrg3pw6-bottles-unwrapped-67.4 \
  /nix/store/ps2fayzfkvfrk5hvxn0dkkb7z1wbrb6n-bottles-67.4 \
  /nix/store/mb23j6ib1m5x3jg3x6nbkrj3zaxk8aby-python3.14-heudiconv-1.5.1 \
  /nix/store/5mfz91aa5mdgkx6df17rln9jl5bg8zkm-python3.14-datalad-1.3.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5cnlv0qiski6ddaj6ilkbms5sw5j8i92-python3.14-patool-4.1.0 \
  /nix/store/vph24s5y6dqyja9yx0d31qk2xqaclaz8-crosspatch-1.1.5 \
  /nix/store/6rbamhs14qgm4nybypqq6phbj7xil8l1-python3.14-pyunpack-0.3 \
  /nix/store/sqcbj632yiq4m82rx4gg96g42pxhw8jq-python3.14-datalad-1.3.4-dist \
  /nix/store/03ki2a781y5l8n4rp42qmnm2m02bj12y-python3.13-patool-4.1.0-dist \
  /nix/store/hlypl02pj7l7vgs6hrypvjhk2fppbdji-python3.14-heudiconv-1.5.1-dist \
  /nix/store/gy77cj4fds4ahn60yrwmfvbzh2jl5ys5-python3.14-pyunpack-0.3-dist \
  /nix/store/ih9gp3cr01mhvjmkk0v3gh80cppms9ka-python3.14-heudiconv-1.5.1 \
  /nix/store/7xm5c215xjlgw1x42qj8wpz2219z6s5v-python3.14-datalad-1.3.4-dist \
  /nix/store/xpbjaqfhj5gb5dkfxxv6jz6gjgnm4vqz-python3.14-patool-4.1.0-dist \
  /nix/store/0rxk538mj0h4if5v5s431l7ix39m4xk9-python3.13-heudiconv-1.5.1 \
  /nix/store/8q0md0bawa2p0iiv2kf9cw7wmvn5yk7c-python3.13-datalad-1.3.4-dist \
  /nix/store/zjhwnafh0w6azjw7zkr32kfdd16myb4z-python3.13-heudiconv-1.5.1-dist \
  /nix/store/7sk2nvzvc2lyb1s44scqmka5vlr7nyal-python3.13-datalad-1.3.4 \
  /nix/store/5lp6wfsm9qldgvfxr3gg6531g3ll74bx-python3.14-datalad-1.3.4 \
  /nix/store/9fss2nplmlcxysjhi8px40ijg5rvlz7s-python3.13-patool-4.1.0 \
  /nix/store/iz6451dhzqvhxfqy3xby100bd730kapb-python3.13-pyunpack-0.3 \
  /nix/store/hfa7zwrwxfbcc9gnfrzigl54153bbpyk-python3.13-pyunpack-0.3-dist \
  /nix/store/qkkjzha9i0c52fnw3zxyg7j61qwidzr3-python3.14-datalad-1.3.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fnc6q6v4jkd6ps2hpch3gi6vld7cipjk-python3.14-datalad-1.3.4-dist \
  /nix/store/4ylc467bl3hgy14ka0ifq6jvr0pygvws-python3.14-pyunpack-0.3-dist \
  /nix/store/5casv1xn1cnpj7iq6p158iiyx866w8br-python3.13-pyunpack-0.3-dist \
  /nix/store/z0cr24c834l41a3clzrp4lvb7gm19l44-python3.14-pyunpack-0.3 \
  /nix/store/hknpsr9zqxr56kapz02897j66q4fmy4d-python3.14-datalad-1.3.4 \
  /nix/store/l0r21jn4wk93322bab9v8vjwjlmgb07x-python3.13-patool-4.1.0-dist \
  /nix/store/xji5nvnnj1gjgl1lm9ipa0s0w0dckl5j-python3.14-heudiconv-1.5.1 \
  /nix/store/ywl2pj1mhvwz8vi138038qb709n8f6w0-python3.14-patool-4.1.0-dist \
  /nix/store/zwqzrmar6mg9408d9b9pbcgycl8f02ql-python3.14-patool-4.1.0 \
  /nix/store/vrypngcd6pprfrk9wn26af9plj171r27-python3.13-pyunpack-0.3 \
  /nix/store/88x2zxnl9x831wf7rldklcz10bpyj0vk-python3.13-patool-4.1.0 \
  /nix/store/pih9c0mybzdizjgkqg818ib0y8x7wm9y-python3.14-heudiconv-1.5.1-dist
```
---
### `x86_64-linux`

  :x: 6 packages failed to build:

- datalad-gooey
- portmod
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python314Packages.datalad-gooey
- python314Packages.datalad-next

  :white_check_mark: 12 packages built:

- crosspatch
- datalad
- patool (python314Packages.patool)
- python313Packages.datalad
- python313Packages.heudiconv
- python313Packages.patool
- python313Packages.pyunpack
- python314Packages.datalad
- python314Packages.heudiconv
- python314Packages.pyunpack
- bottles-unwrapped
- bottles

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- portmod
- datalad-gooey
- python313Packages.datalad-next
- python313Packages.datalad-gooey
- python314Packages.datalad-gooey
- python314Packages.datalad-next

  :white_check_mark: 10 packages built:

- datalad
- patool (python314Packages.patool)
- crosspatch
- python313Packages.datalad
- python313Packages.patool
- python314Packages.datalad
- python313Packages.heudiconv
- python313Packages.pyunpack
- python314Packages.pyunpack
- python314Packages.heudiconv

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- datalad
- datalad-gooey
- python313Packages.datalad
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python313Packages.heudiconv
- python314Packages.datalad-gooey
- python314Packages.datalad-next

  :white_check_mark: 6 packages built:

- patool (python314Packages.patool)
- python313Packages.patool
- python313Packages.pyunpack
- python314Packages.datalad
- python314Packages.heudiconv
- python314Packages.pyunpack
