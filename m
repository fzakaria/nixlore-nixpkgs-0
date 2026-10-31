From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sasmodels: 1.0.12 -> 1.1.0b1
Date: Sat, 31 Oct 2026 04:23:48 +0000
Message-ID: <521950.c6538959886@nixpkgs.nixlore.dev>
In-Reply-To: <521950@nixpkgs.nixlore.dev>
References: <521950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521950#issuecomment-6538959886
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 521950 --eval local`
Commit: [`b4b63013929ffe997bca3dd719fc5ab83a64352c`](https://github.com/NixOS/nixpkgs/commit/b4b63013929ffe997bca3dd719fc5ab83a64352c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4b63013929ffe997bca3dd719fc5ab83a64352c..pull/521950/head))
Merge: [`c3c95f99182b3edbfa524edb067b225658f8083f`](https://github.com/NixOS/nixpkgs/commit/c3c95f99182b3edbfa524edb067b225658f8083f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41162588653/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kfjqg7kqjjvhzc0jnybgwnqiw4qndc3h-sasview-6.1.1 \
  /nix/store/hgp9yn33sfg1jz5jiwfd13743k1kcd0v-sasview-6.1.1-dist \
  /nix/store/j8zijwjbv0nfg3dmgak7q339bz5gm380-python3.13-sasmodels-1.1.0b1 \
  /nix/store/x347l8ddiw7d67zcr5rgy7773vky01fj-python3.14-sasmodels-1.1.0b1 \
  /nix/store/kdgv534dab1ybdq6ih54h5vb1zk1dv6m-python3.13-sasmodels-1.1.0b1-dist \
  /nix/store/5bj2gv4hvn4rbbkxs6q5n9hr5qym1ka5-python3.14-sasmodels-1.1.0b1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ggq65dg1c37k3396r3zkp1z03wpfrggw-python3.13-sasmodels-1.1.0b1-dist \
  /nix/store/nic0m6yqidx63nd1vpsl2qq1rkg4k2v0-python3.14-sasmodels-1.1.0b1 \
  /nix/store/9mc2xwx78awf2vqhkp6a1ifb53qa54qi-python3.13-sasmodels-1.1.0b1 \
  /nix/store/7jyi3gq4xlma5kzfcp4g0ilw0w4k5qlg-python3.14-sasmodels-1.1.0b1-dist \
  /nix/store/2dkj6z2n6fj1498qs42mx36rkxcyc643-sasview-6.1.1-dist \
  /nix/store/pklbkpnksjvkblf3ki3c63sik68xj5r2-sasview-6.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xc3cxfai4lfgw1vkfn9kzgv2h2hwm9xn-python3.13-sasmodels-1.1.0b1 \
  /nix/store/fs8vhzn74y6r64q4ng56s1pxa3ajn9dj-python3.14-sasmodels-1.1.0b1-dist \
  /nix/store/gmf9bmswb1yj5x3rvqq1222nhv1wrf2z-python3.14-sasmodels-1.1.0b1 \
  /nix/store/ksjzglbqxnrk6bwkygyf79wvbrz7j2gy-python3.13-sasmodels-1.1.0b1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.sasmodels
- sasview
- python313Packages.sasmodels

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.sasmodels
- python313Packages.sasmodels
- sasview

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- sasview

  :white_check_mark: 2 packages built:

- python313Packages.sasmodels
- python314Packages.sasmodels
