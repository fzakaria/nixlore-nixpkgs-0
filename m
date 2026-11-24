From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbt-postgres: 1.11.0 -> 1.17.3
Date: Tue, 24 Nov 2026 04:51:03 +0000
Message-ID: <591885.c7122394989@nixpkgs.nixlore.dev>
In-Reply-To: <591885@nixpkgs.nixlore.dev>
References: <591885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591885#issuecomment-7122394989
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591885`
Commit: [`aedec5b857485022cd0a8d0a85b6341add68e71d`](https://github.com/NixOS/nixpkgs/commit/aedec5b857485022cd0a8d0a85b6341add68e71d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aedec5b857485022cd0a8d0a85b6341add68e71d..pull/591885/head))
Merge: [`edb108fdb4a2c4eedf68a18cf9ee3062c44311cb`](https://github.com/NixOS/nixpkgs/commit/edb108fdb4a2c4eedf68a18cf9ee3062c44311cb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45328549365/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dmpfbq0fv08r3nfhjr85jm26s8f25nl2-python3.13-dbt-postgres-1.17.3 \
  /nix/store/vhd4q4sk4bxdzzyr73748g6pdbq9z8qc-python3.14-dbt-postgres-1.17.3-dist \
  /nix/store/mhsfb564j48s0yk4djwy3zpbq5i0ldi4-python3.14-dbt-redshift-1.11.2 \
  /nix/store/9dllka91gcndhx56mnwnm5xai03sinw2-python3.13-dbt-redshift-1.11.2 \
  /nix/store/g9qjz74q5qi2dv5ydrjh3dj3xx484l5k-python3.13-dbt-postgres-1.17.3-dist \
  /nix/store/8ypf2l39k1zc66nh65y2iksfvys1yfks-python3.14-dbt-postgres-1.17.3 \
  /nix/store/311gi4ygn9ma9pnfd7layy1x33035ng1-python3.14-dbt-redshift-1.11.2-dist \
  /nix/store/7hvr4jsaxnd3z98jxkw6rlvdmwcgmxv3-python3.13-dbt-redshift-1.11.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rncxix99mxg94y0kxcbclxw44rhy930p-python3.13-dbt-postgres-1.17.3-dist \
  /nix/store/g4vy7xkh5mhh5x4m03cmfkgm8pgcc03c-python3.14-dbt-redshift-1.11.2 \
  /nix/store/n9ap4pwi4v0mjl7dkc29r6a4r5q4xj8c-python3.13-dbt-redshift-1.11.2 \
  /nix/store/qi1nklwbgsnb4mbxffq31a90w9f52syq-python3.14-dbt-postgres-1.17.3-dist \
  /nix/store/h5llk8ih7ym4fz0n2i8n5dlvi8l6ckdy-python3.14-dbt-redshift-1.11.2-dist \
  /nix/store/hnck23wxp9y2xh2vr4sj87pw7vw7fa2y-python3.13-dbt-postgres-1.17.3 \
  /nix/store/a7drzr2kh4fcq9bjl507k5vj38b1zv81-python3.14-dbt-postgres-1.17.3 \
  /nix/store/80ad81idy8ayr5j55y1hxnqzs0v3rww3-python3.13-dbt-redshift-1.11.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.dbt-postgres
- python313Packages.dbt-postgres
- python314Packages.dbt-redshift
- python313Packages.dbt-redshift

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.dbt-postgres
- python314Packages.dbt-postgres
- python313Packages.dbt-redshift
- python314Packages.dbt-redshift
