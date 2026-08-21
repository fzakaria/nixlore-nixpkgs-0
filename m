From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: 31.1.8 -> 31.3.1
Date: Fri, 21 Aug 2026 13:39:21 +0000
Message-ID: <555036.c5370499479@nixpkgs.nixlore.dev>
In-Reply-To: <555036@nixpkgs.nixlore.dev>
References: <555036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555036#issuecomment-5370499479
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 555036`
Commit: [`a3abf3062a2b904415c2ccba1bf361e3f4a919c1`](https://github.com/NixOS/nixpkgs/commit/a3abf3062a2b904415c2ccba1bf361e3f4a919c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3abf3062a2b904415c2ccba1bf361e3f4a919c1..pull/555036/head))
Merge: [`9b0f976cb7cd98d3f83c2e55ae809b76041a7912`](https://github.com/NixOS/nixpkgs/commit/9b0f976cb7cd98d3f83c2e55ae809b76041a7912)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/32487474868/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/xpr99mhypkm1cqh9q8y4ddcz6fxfnayx-drawio-31.3.1 \
  /nix/store/nqq27h2ply7mqmndbgcy4gz3d7vva2mx-python3.13-mkdocs-drawio-exporter-0.10.2-dist \
  /nix/store/q5zp4yk4c2am8sk76g8xgr55c023r7ck-pandoc-drawio-filter-1.1 \
  /nix/store/fccrrprsw5cq249g91l7bzjbg62bgjhs-drawio-headless-31.3.1 \
  /nix/store/d192i4glri8ld9imhfr2gdnvqbjayj1s-pandoc-drawio-filter-1.1-dist \
  /nix/store/hv7ch16yjbmsn6rn9zivjk083c5dq8sd-python3.14-mkdocs-drawio-exporter-0.10.2 \
  /nix/store/59wb596cnin2w2rblimhkwnzz3kyk6r0-python3.13-mkdocs-drawio-exporter-0.10.2 \
  /nix/store/ijl9g0fdzir2a7hm59lqp80ll9cvfrna-python3.14-mkdocs-drawio-exporter-0.10.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/wjkjzsfrscw2g7k0wkn6bwsn10nvv66x-python3.14-mkdocs-drawio-exporter-0.10.2 \
  /nix/store/kkqx9vjg7v34pfqgqqs18sp0qa5s3hg7-pandoc-drawio-filter-1.1-dist \
  /nix/store/ls1603p2s62c975057wwd44004qkap5y-python3.13-mkdocs-drawio-exporter-0.10.2 \
  /nix/store/vj4ff94kjciix6ggvsacijjvbsffppdf-python3.14-mkdocs-drawio-exporter-0.10.2-dist \
  /nix/store/qfh28nsqpj3c4irxgqn1q3bbr181jh5y-drawio-31.3.1 \
  /nix/store/1mccvxs2wwl4l7scjkz5lv9nif80cl3p-pandoc-drawio-filter-1.1 \
  /nix/store/9m7gi9ssqpw8ahf8rnyihchrpii6wxma-python3.13-mkdocs-drawio-exporter-0.10.2-dist \
  /nix/store/3x99yk7hgfqda0k2qaylwml9k7ch7vfv-drawio-headless-31.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/7lwb4sncvrnm1vrjkiyp2gx1dmcx3a46-drawio-headless-31.3.1 \
  /nix/store/f1lydi147ybsfw6a6kjxfiffkij5248s-python3.13-mkdocs-drawio-exporter-0.10.2-dist \
  /nix/store/1aamdj2n5mjny4pnrh2wgqqp4d81q1y9-python3.14-mkdocs-drawio-exporter-0.10.2-dist \
  /nix/store/sicx9kzd94ah8fhbshwvikqymns1s5ai-python3.13-mkdocs-drawio-exporter-0.10.2 \
  /nix/store/z3h5dsymq6abqz2mpwdvxs840rb18mww-drawio-31.3.1 \
  /nix/store/343nv8k2ddzfwbdb3vcap5wqxy75xijl-python3.14-mkdocs-drawio-exporter-0.10.2 \
  /nix/store/bzd5glcmfrcq6lcvnzsnv5m9pid8yy5r-pandoc-drawio-filter-1.1-dist \
  /nix/store/7bfrlp56m850bhb5cl8jywj26fq7986j-pandoc-drawio-filter-1.1
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- drawio
- drawio-headless
- pandoc-drawio-filter
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- drawio
- drawio-headless
- pandoc-drawio-filter
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 5 packages built:

- drawio
- drawio-headless
- pandoc-drawio-filter
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter
