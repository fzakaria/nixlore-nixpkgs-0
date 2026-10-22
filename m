From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.anndata: 0.13.3.post0 -> 0.13.4
Date: Thu, 22 Oct 2026 01:46:36 +0000
Message-ID: <566759.c6330692348@nixpkgs.nixlore.dev>
In-Reply-To: <566759@nixpkgs.nixlore.dev>
References: <566759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566759#issuecomment-6330692348
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566759`
Commit: [`13fa113cbe6db0d963b90644b263861014c7ce2a`](https://github.com/NixOS/nixpkgs/commit/13fa113cbe6db0d963b90644b263861014c7ce2a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13fa113cbe6db0d963b90644b263861014c7ce2a..pull/566759/head))
Merge: [`78c0fa0b9105526e98028083691c57819e857445`](https://github.com/NixOS/nixpkgs/commit/78c0fa0b9105526e98028083691c57819e857445)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39707071547/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3h0zxfby3ggkybybf19w1xs9vgbwxaq3-python3.13-scanpy-1.12.4-dist \
  /nix/store/53ick4zcj18kdhgg91y9czp9nshqajmb-python3.14-anndata-0.13.4-dist \
  /nix/store/mj3rky06d4wr40bq3q7dhzc53acfrqsh-python3.14-scanpy-1.12.4 \
  /nix/store/ildzplb1mkndrxjgqya1r2w156bvlaqq-python3.13-anndata-0.13.4-dist \
  /nix/store/ws9xv35v4g1f9chf3dalcvzdd0r5dr2c-python3.14-anndata-0.13.4 \
  /nix/store/w9z0hcrajck3g23m1107sd9jninafxv5-python3.13-anndata-0.13.4 \
  /nix/store/fx6an6yngmhcrycyzr2bdmfcgsmhc079-python3.14-scanpy-1.12.4-dist \
  /nix/store/dm56f7i3xr6iw2hq9vpagdcgz9kw5n9n-python3.13-scanpy-1.12.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jnxpc2qcapn9dj520bzwg29igm3bkldl-python3.14-anndata-0.13.4 \
  /nix/store/ks4567i7szjpxg2vrdn9b0ywdmq2spjh-python3.14-anndata-0.13.4-dist \
  /nix/store/zbn7zv4j2y3hhgwrb0b9q88ml1fxbaw5-python3.13-anndata-0.13.4 \
  /nix/store/vmwdmcilj72pnxqyqyy7168g6p08z6zz-python3.13-anndata-0.13.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/riqp6p1p7ywcrqivr6xsaci2nrivgky5-python3.14-anndata-0.13.4-dist \
  /nix/store/mq70hmjqxlwdzy5xbhdxwi4smvjizrgz-python3.13-anndata-0.13.4 \
  /nix/store/0xxxa9kdrwzf6bm5p6392wlx81b6x33n-python3.14-anndata-0.13.4 \
  /nix/store/b0i1wqp1nybjlqc978dbh9q6dc0mbjzi-python3.13-anndata-0.13.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.anndata
- python314Packages.anndata
- python313Packages.scanpy
- python314Packages.scanpy

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.anndata
- python314Packages.anndata

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.anndata
- python314Packages.anndata
