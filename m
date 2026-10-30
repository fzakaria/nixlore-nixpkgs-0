From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysunspec2: 1.3.6 -> 1.3.7
Date: Fri, 30 Oct 2026 07:42:57 +0000
Message-ID: <580012.c6517587629@nixpkgs.nixlore.dev>
In-Reply-To: <580012@nixpkgs.nixlore.dev>
References: <580012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580012#issuecomment-6517587629
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580012`
Commit: [`7311bedbf43ef8dbcb798ab4e1828e90f5aa3ce1`](https://github.com/NixOS/nixpkgs/commit/7311bedbf43ef8dbcb798ab4e1828e90f5aa3ce1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7311bedbf43ef8dbcb798ab4e1828e90f5aa3ce1..pull/580012/head))
Merge: [`e1767c4b9d4b6a480bc1ffd38bc7c47b90ac9a0f`](https://github.com/NixOS/nixpkgs/commit/e1767c4b9d4b6a480bc1ffd38bc7c47b90ac9a0f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41020613026/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l88s8xd4c7fdsg7ifw73hg10h77srzrp-python3.13-pysunspec2-1.3.7-dist \
  /nix/store/nrlm9jc3l8zp7958jnk508qiz67vv4a7-python3.14-pysunspec2-1.3.7-dist \
  /nix/store/s4dndx6qlk7cmlxz26r7aryrq4f496xk-python3.13-pysunspec2-1.3.7 \
  /nix/store/6gqlw55x045yzk5rbd5j7m01y0kmrnbx-python3.14-pysunspec2-1.3.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z96xm7iqvyhpp6bylngxpqavw8cwyixj-python3.14-pysunspec2-1.3.7-dist \
  /nix/store/c1d86ir8q2n90l3g06bk57hvcap3kv35-python3.13-pysunspec2-1.3.7 \
  /nix/store/i2cldsjkdz3b1a0fbzkj76j2fb1m7zf7-python3.14-pysunspec2-1.3.7 \
  /nix/store/cc4pgfdkx21ysnr1n8nvxvcczkqp6jpq-python3.13-pysunspec2-1.3.7-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k4dnr5l950cr41xkf1w64vilxkcgpvkp-python3.13-pysunspec2-1.3.7 \
  /nix/store/dz2s2mmhb7flvg4jipvdi95s2ws8f822-python3.14-pysunspec2-1.3.7-dist \
  /nix/store/8v3qkgm38759drj5py7426l0zv8w5jrk-python3.13-pysunspec2-1.3.7-dist \
  /nix/store/d5snr6nnywkf32nmjbla3nh4irls246l-python3.14-pysunspec2-1.3.7
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pysunspec2
- python313Packages.pysunspec2

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pysunspec2
- python313Packages.pysunspec2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pysunspec2
- python314Packages.pysunspec2
