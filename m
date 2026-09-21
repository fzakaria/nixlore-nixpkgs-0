From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmdstan: 2.39.0 -> 2.40.0
Date: Mon, 21 Sep 2026 10:29:48 +0000
Message-ID: <564038.c5759029509@nixpkgs.nixlore.dev>
In-Reply-To: <564038@nixpkgs.nixlore.dev>
References: <564038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564038#issuecomment-5759029509
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 564038`
Commit: [`20ab77427704dc393713b2073b1dc884c05b1fcb`](https://github.com/NixOS/nixpkgs/commit/20ab77427704dc393713b2073b1dc884c05b1fcb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20ab77427704dc393713b2073b1dc884c05b1fcb..pull/564038/head))
Merge: [`e68019cfbe8a193f3e522456960ea5e00cc30e92`](https://github.com/NixOS/nixpkgs/commit/e68019cfbe8a193f3e522456960ea5e00cc30e92)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/35587886649/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/xjxpmnixbvc5w8iq2bqwqwq6b8q4rkxa-python3.13-cmdstanpy-1.3.0 \
  /nix/store/fvjwddps93m0s0dlvzyrl0pmw6wzl162-python3.14-prophet-1.3.0-dist \
  /nix/store/bqkgij00zqjbavb14x44a3nm8526cd2j-ocaml5.5.0-ppx_expect_nobase-0.17.3.2 \
  /nix/store/dljp5r5i90l07fbqlm7kc71j73065lz6-python3.13-prophet-1.3.0-dist \
  /nix/store/m29d05kajm91m5jjg7vgfxfklzpqns2s-python3.14-cmdstanpy-1.3.0 \
  /nix/store/9q3r9b3zgy7kijgwg79sbg6rw0709w86-python3.14-prophet-1.3.0 \
  /nix/store/28nxhnnp5pbvq9ligl8kh96zkij5yl4v-cmdstan-2.40.0 \
  /nix/store/lnng4vrp9ljidyfnr74l51scmj924wk2-python3.13-cmdstanpy-1.3.0-dist \
  /nix/store/i9b52fjpgp8bdrc38xgnp1bqmxcxd49k-ocaml5.5.0-stanc-2.40.0 \
  /nix/store/ld67cg9gfkzvh6a2s0ibjmr8cc3n8p3a-python3.14-cmdstanpy-1.3.0-dist \
  /nix/store/3lsyk415kgpgd92qy2wf97slbn3fh0hk-ocaml5.5.0-ppx_inline_test_nobase-0.17.0.3 \
  /nix/store/p9hc5ixam7ap146rhbykv414k703sjmg-python3.13-prophet-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/m4wn2y2npfnb3cnk2vjbapwvgkaxy01y-python3.13-cmdstanpy-1.3.0-dist \
  /nix/store/d39p293cwg1hfj9aldls3lnqgzl5vh0x-python3.14-cmdstanpy-1.3.0 \
  /nix/store/x9kicgrmxykczbf52dia377xqmhrmmxr-python3.14-cmdstanpy-1.3.0-dist \
  /nix/store/xc4yavxvm03v2zqkzbb5j6hhbmlz93vl-python3.13-cmdstanpy-1.3.0 \
  /nix/store/qvjyym8mm873skpq03w24567wgq6hl8q-python3.14-prophet-1.3.0-dist \
  /nix/store/4aaqiwf8zdsnwq1rmfckj72nnbg9s2bh-ocaml5.5.0-stanc-2.40.0 \
  /nix/store/a6hwcp9lnf9067lnidjks99r5v2ix01r-cmdstan-2.40.0 \
  /nix/store/4lvdnwfma1jwlp6rv8m1g7aklsvw8pnp-python3.13-prophet-1.3.0-dist \
  /nix/store/44kkljk6bim8a0qcx86v1k3i10mb47vc-ocaml5.5.0-ppx_expect_nobase-0.17.3.2 \
  /nix/store/vh2vs1kp2ynh3dpp1bwylndcq94zbhsl-python3.14-prophet-1.3.0 \
  /nix/store/rkm3j9gsrhx7hd9jlyknqmhmpy6zkfym-ocaml5.5.0-ppx_inline_test_nobase-0.17.0.3 \
  /nix/store/i5a32fi6q77na8pbxh8g8chlw50n59lf-python3.13-prophet-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/ca91bivry7pp83h572jisw3dhglszp7m-ocaml5.5.0-ppx_inline_test_nobase-0.17.0.3 \
  /nix/store/ymvizj4qhl6h7pqdgrr38c6csxk20cc8-python3.14-prophet-1.3.0 \
  /nix/store/8fc55sfpryggcw3i7j2y7dlf9i7gpmbn-python3.13-prophet-1.3.0-dist \
  /nix/store/71i6ph4r0lsg9xik1yp989lry0d8ysz6-ocaml5.5.0-stanc-2.40.0 \
  /nix/store/6ncqmmcyxasdvyn9bm89kpf49fdnyjr4-python3.13-cmdstanpy-1.3.0-dist \
  /nix/store/jy632xz4hbgls8wqwhd3d22x03ghw950-python3.14-cmdstanpy-1.3.0-dist \
  /nix/store/kipym0fky3y35zfbddhjwbiy132msinx-python3.13-prophet-1.3.0 \
  /nix/store/majsvqmgchbqgcpagikh03gjcpny1gfa-cmdstan-2.40.0 \
  /nix/store/kdqz7wkygkxzvpwbq4wkripp4vwzjr8y-python3.13-cmdstanpy-1.3.0 \
  /nix/store/1af49r60ggwmp3mpackr11szfvmygcph-ocaml5.5.0-ppx_expect_nobase-0.17.3.2 \
  /nix/store/nx8zdfkil9pk5pjfc08yby4pw4daq9pn-python3.14-prophet-1.3.0-dist \
  /nix/store/rm0qdskgfi8bkh8rb8wz7fvydfnhfq7r-python3.14-cmdstanpy-1.3.0
```
---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- ocamlPackages.ppx_inline_test_nobase (ocamlPackages_latest.ppx_inline_test_nobase)
- ocamlPackages.ppx_expect_nobase (ocamlPackages_latest.ppx_expect_nobase)
- cmdstan
- python313Packages.cmdstanpy
- python313Packages.prophet
- stanc
- python314Packages.cmdstanpy
- python314Packages.prophet

---
### `aarch64-linux`
:white_check_mark: 8 packages built:

- ocamlPackages.ppx_inline_test_nobase (ocamlPackages_latest.ppx_inline_test_nobase)
- ocamlPackages.ppx_expect_nobase (ocamlPackages_latest.ppx_expect_nobase)
- cmdstan
- python313Packages.cmdstanpy
- python314Packages.cmdstanpy
- stanc
- python313Packages.prophet
- python314Packages.prophet

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 8 packages built:

- cmdstan
- ocamlPackages.ppx_expect_nobase (ocamlPackages_latest.ppx_expect_nobase)
- ocamlPackages.ppx_inline_test_nobase (ocamlPackages_latest.ppx_inline_test_nobase)
- python313Packages.cmdstanpy
- python313Packages.prophet
- python314Packages.cmdstanpy
- python314Packages.prophet
- stanc
