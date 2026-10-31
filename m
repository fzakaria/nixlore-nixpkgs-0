From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.archspec: 0.2.5 -> 0.2.9
Date: Sat, 31 Oct 2026 03:17:43 +0000
Message-ID: <523082.c6538307194@nixpkgs.nixlore.dev>
In-Reply-To: <523082@nixpkgs.nixlore.dev>
References: <523082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523082#issuecomment-6538307194
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 523082 --eval local`
Commit: [`9289cb510baffe6bd8bb955b44472b8501a1abae`](https://github.com/NixOS/nixpkgs/commit/9289cb510baffe6bd8bb955b44472b8501a1abae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9289cb510baffe6bd8bb955b44472b8501a1abae..pull/523082/head))
Merge: [`e1592f772979709ed9bedc8b0c47f4738d17d21f`](https://github.com/NixOS/nixpkgs/commit/e1592f772979709ed9bedc8b0c47f4738d17d21f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41160386796/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dz3fj2jav5b1bbmc09lifa2g4qz7v037-python3.14-archspec-0.2.6-dist \
  /nix/store/0g821dba6aa5al9p5izqp4piyz0cd5h4-python3.14-hpccm-26.1.0-dist \
  /nix/store/z4zdxmljlc1raazb4z4ia7f3iia6qhvn-python3.13-archspec-0.2.6 \
  /nix/store/2rqjc0xawn8q1jba3yc3claz1qa7s03y-python3.13-hpccm-26.1.0-dist \
  /nix/store/hx84hg2gy71d78qjhrj2i09bs6c5njlp-python3.13-archspec-0.2.6-dist \
  /nix/store/djyy5xd1yzydw3pi6k6014jf6x4r6j9w-python3.14-hpccm-26.1.0 \
  /nix/store/kvbc54f47cwfbkbw72an8fczb58vxmpi-python3.13-conda-26.9.4-dist \
  /nix/store/rhg45lkx0ky2v28kwvik777jizk82ybp-python3.14-conda-26.9.4 \
  /nix/store/mh89pg491ijyzyl1ibbc9r29jyrps6yb-python3.14-hpccm-26.1.0-dist \
  /nix/store/a5lbpycbvl84a0c2pkvg6sq6nynk3zbj-python3.14-hpccm-26.1.0 \
  /nix/store/37lnb25v3ymg1hfilip5l6a7ha99yznv-python3.14-archspec-0.2.6 \
  /nix/store/038y92xaysgsnszg2m3lz2jqv60rra70-python3.13-hpccm-26.1.0 \
  /nix/store/k2wll0y3j9dbv4xb5dkwg4fgqyh57yyx-python3.14-conda-26.9.4-dist \
  /nix/store/0nh95gdcy0i33qv2sl9ccg6bkkrjk3jw-python3.13-conda-26.9.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rkq9arlgb19rly4da63s4bc25c9agc5i-python3.13-conda-26.9.4-dist \
  /nix/store/vawl21iqbfhy5i1zmbj9gq20mj0khlsv-python3.14-archspec-0.2.6-dist \
  /nix/store/3hfss0sypgvwccf8v5d94jdkv7383ng2-python3.13-conda-26.9.4 \
  /nix/store/y3h1iqmn5j3jfvrqsv2d9ms7gddzgkrm-python3.14-conda-26.9.4 \
  /nix/store/m3080axd6rflcaw8zi42zdf5h27wpb3z-python3.14-conda-26.9.4-dist \
  /nix/store/ykb4swr2wi1fcxj6wf8icl1vnlnr5fay-python3.13-archspec-0.2.6-dist \
  /nix/store/camyl7iwqnbqwsf9k23hdwg0c3kjc1fw-python3.14-archspec-0.2.6 \
  /nix/store/bn17342xcs69r4gbnp2d2nz3ygh1k98q-python3.13-archspec-0.2.6
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- hpccm
- python313Packages.hpccm
- python314Packages.archspec
- python313Packages.archspec
- python314Packages.hpccm
- python314Packages.conda
- python313Packages.conda

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.archspec
- python313Packages.archspec
- python313Packages.conda
- python314Packages.conda

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.archspec
- python313Packages.conda
- python314Packages.archspec
- python314Packages.conda
