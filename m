From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.conjure-python-client: 3.3.0 -> 3.4.0
Date: Sun, 25 Oct 2026 00:23:46 +0000
Message-ID: <577105.c6391377554@nixpkgs.nixlore.dev>
In-Reply-To: <577105@nixpkgs.nixlore.dev>
References: <577105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577105#issuecomment-6391377554
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577105`
Commit: [`7ae85cb590fdca0ae8b092cb787a7d0c0dfb5e57`](https://github.com/NixOS/nixpkgs/commit/7ae85cb590fdca0ae8b092cb787a7d0c0dfb5e57) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ae85cb590fdca0ae8b092cb787a7d0c0dfb5e57..pull/577105/head))
Merge: [`d7fca52561ebfe6844a1fbe9146f17614cc61c6f`](https://github.com/NixOS/nixpkgs/commit/d7fca52561ebfe6844a1fbe9146f17614cc61c6f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40146155098/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wxf24dp1qhxnrpsy990kvxl87y8glifh-python3.14-conjure-python-client-3.4.0-dist \
  /nix/store/4rbh8njnvhzwmbccpy0wdks689jjfdav-python3.13-conjure-python-client-3.4.0 \
  /nix/store/48fb0ph7g1dnw2ijks70m1c87vq9rxsz-python3.13-nominal-api-0.1073.0-dist \
  /nix/store/jpbdi11h2n3w3l7yifvy48g42ykqpx56-python3.14-nominal-api-0.1073.0 \
  /nix/store/d1drvwf7zv123rqac6br2c36wrf6nq5r-python3.14-conjure-python-client-3.4.0 \
  /nix/store/zkxgry5g3v3kllplrwxh3fiz371s4gfm-python3.13-nominal-api-0.1073.0 \
  /nix/store/2i24s0352i6rimfzxh9z9fach0bfi8js-python3.14-nominal-api-0.1073.0-dist \
  /nix/store/nqgkqcq1b0fd362m6ymrsx0p3xlbh4ww-python3.13-conjure-python-client-3.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ryrrd8s0q6c6br017gfsfj0vhamg3yra-python3.13-nominal-api-0.1073.0-dist \
  /nix/store/nn5wbgxz8byq58g4yy3ac8d6g2qzw4ns-python3.13-nominal-api-0.1073.0 \
  /nix/store/0mdkpcd6f6l0skl0is3a31h12p88simf-python3.14-conjure-python-client-3.4.0 \
  /nix/store/xsrhr2mh1mhk4055vg9nsc0zh4a8d3jr-python3.13-conjure-python-client-3.4.0-dist \
  /nix/store/jkqydcx51wb3c1rxf3xchvxc3dlr2ian-python3.14-conjure-python-client-3.4.0-dist \
  /nix/store/1cgjhsx6xjjfzjm2bpip45dflzxarbwc-python3.13-conjure-python-client-3.4.0 \
  /nix/store/6wwm872ffblr1l059m6kq2ncir0vjf3k-python3.14-nominal-api-0.1073.0 \
  /nix/store/7dkhyli2ifdccvhnm10acrgw3wl7c69q-python3.14-nominal-api-0.1073.0-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.nominal
- python314Packages.nominal

  :white_check_mark: 4 packages built:

- python313Packages.conjure-python-client
- python313Packages.nominal-api
- python314Packages.conjure-python-client
- python314Packages.nominal-api

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.nominal
- python314Packages.nominal

  :white_check_mark: 4 packages built:

- python313Packages.conjure-python-client
- python314Packages.conjure-python-client
- python313Packages.nominal-api
- python314Packages.nominal-api

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- python313Packages.conjure-python-client
- python313Packages.nominal
- python313Packages.nominal-api
- python314Packages.conjure-python-client
- python314Packages.nominal
- python314Packages.nominal-api
