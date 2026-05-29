From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stanc: 2.38.0 -> 2.39.0
Date: Fri, 29 May 2026 17:48:39 +0000
Message-ID: <521990.c4578143328@nixpkgs.nixlore.dev>
In-Reply-To: <521990@nixpkgs.nixlore.dev>
References: <521990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521990#issuecomment-4578143328
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#521990](https://github.com/NixOS/nixpkgs/pull/521990)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521990`
Commit: [`c71c2754ef6b3667968fae930ae72a2f194370c1`](https://github.com/NixOS/nixpkgs/commit/c71c2754ef6b3667968fae930ae72a2f194370c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c71c2754ef6b3667968fae930ae72a2f194370c1..pull/521990/head))
Merge: [`7f458fed8d01dfbf16361c5b6ea975ffa72e9e9c`](https://github.com/NixOS/nixpkgs/commit/7f458fed8d01dfbf16361c5b6ea975ffa72e9e9c)

Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/26650773816

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521990-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/ncjp5916hzzc3yan1648pajpm9jmvyb4-cmdstan-2.39.0 \
  /nix/store/wzs38h8fyha1wnkpj9dysh13953qrdrx-python3.13-cmdstanpy-1.3.0 \
  /nix/store/bmvazx0mh74s7hf8mqhpnff16najjbbq-python3.13-cmdstanpy-1.3.0-dist \
  /nix/store/zsj4nvnzf7735w6f417xyi6ssa7dcwd7-python3.13-prophet-1.3.0 \
  /nix/store/22cxx61zcv2w05bfd8ab8ifaw5bdz3xl-python3.13-prophet-1.3.0-dist \
  /nix/store/5r97ncci6pdn87lin94gn0b7plwb3by5-python3.14-cmdstanpy-1.3.0 \
  /nix/store/zqd75qkpjh5wvgfi7qmnr38g115vx72j-python3.14-cmdstanpy-1.3.0-dist \
  /nix/store/r2mr0m3x8i142hfj2qs8cj7rq77bszxf-python3.14-prophet-1.3.0 \
  /nix/store/fr79rpq4kl5g69gdfj76fbszggackw1z-python3.14-prophet-1.3.0-dist \
  /nix/store/9q3yzqc81jad07lmca8fhb5cfsiicvfv-ocaml5.4.1-stanc-2.39.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521990-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/cbj1fsgqq1bqjila03srdyz78bifm3q5-cmdstan-2.39.0 \
  /nix/store/vrrn8lmgvgqfi2xkg9pp3bn094fr6clc-python3.13-cmdstanpy-1.3.0 \
  /nix/store/s2yvv3dfnj5j4nphgfhy4sxgbbgikgi2-python3.13-cmdstanpy-1.3.0-dist \
  /nix/store/f2ph3zcd9csy3w83cbn943aq3ph5wfv1-python3.13-prophet-1.3.0 \
  /nix/store/52b7nbjhfj2acr5slm78x19fviqr762q-python3.13-prophet-1.3.0-dist \
  /nix/store/01d3yngbis687bffppwnbqjq05wywd2s-python3.14-cmdstanpy-1.3.0 \
  /nix/store/z25lpr5d3fp4gcg8wnv7mfsya1rnkxhc-python3.14-cmdstanpy-1.3.0-dist \
  /nix/store/k1fv071q4ksski5gaqkcp4ya8d1r7cfd-python3.14-prophet-1.3.0 \
  /nix/store/qbbyawzf9xddgk84p1wpx8xa3dc9yk8n-python3.14-prophet-1.3.0-dist \
  /nix/store/h9w7p004q61nsprnjyq6kly3qqirwz5q-ocaml5.4.1-stanc-2.39.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521990-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/hxc4n4wapb62c2jmm8ikm5f5yiswhdh9-cmdstan-2.39.0 \
  /nix/store/z3nbhrwqpqr9j1cdalfkn2dsw89qqy2s-ocaml5.4.1-stanc-2.39.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521990-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/7nvqv4g9z4djq6ihm6n4bp1ha5l8q4ch-cmdstan-2.39.0 \
  /nix/store/55xg3l32zdh3vs4miafgmar7v7fv11b7-python3.13-cmdstanpy-1.3.0 \
  /nix/store/ypfqk1mrjg7g36mcy9qk0gy2wqqzsass-python3.13-cmdstanpy-1.3.0-dist \
  /nix/store/19r8w28dcd0x8ifd3qg76723yvwyh0yy-python3.13-prophet-1.3.0 \
  /nix/store/5h3652iyj4yjkc4hnybiagkmimjwr4fb-python3.13-prophet-1.3.0-dist \
  /nix/store/74ynbi81nbpxb6z0g5z0lwk5n2ahgch5-python3.14-cmdstanpy-1.3.0 \
  /nix/store/36gj4i7gx39xc7wivbf2jk1calyadrzv-python3.14-cmdstanpy-1.3.0-dist \
  /nix/store/m4c7ljidlmmh3zlb4887xjl5rw3hll7z-python3.14-prophet-1.3.0 \
  /nix/store/7rp2zkfpk8sax07nqvz8i9swff5hyhq8-python3.14-prophet-1.3.0-dist \
  /nix/store/d8wbl0gqq3l40xd9pdsznryfix3h9wq3-ocaml5.4.1-stanc-2.39.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- cmdstan
- python313Packages.cmdstanpy
- python313Packages.prophet
- python314Packages.cmdstanpy
- python314Packages.prophet
- stanc

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- cmdstan
- python313Packages.cmdstanpy
- python313Packages.prophet
- python314Packages.cmdstanpy
- python314Packages.prophet
- stanc

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- cmdstan
- stanc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- cmdstan
- python313Packages.cmdstanpy
- python313Packages.prophet
- python314Packages.cmdstanpy
- python314Packages.prophet
- stanc
