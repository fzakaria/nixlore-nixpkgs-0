From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake: 2.15.1 -> 2.15.2
Date: Sun, 25 Oct 2026 00:33:36 +0000
Message-ID: <576846.c6391465674@nixpkgs.nixlore.dev>
In-Reply-To: <576846@nixpkgs.nixlore.dev>
References: <576846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576846#issuecomment-6391465674
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576846`
Commit: [`7c43c1ac193dcc32faa15759ef29b0fdc1d2f00a`](https://github.com/NixOS/nixpkgs/commit/7c43c1ac193dcc32faa15759ef29b0fdc1d2f00a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c43c1ac193dcc32faa15759ef29b0fdc1d2f00a..pull/576846/head))
Merge: [`9a103c25947bfce409fb685e32ece24a01fd6a30`](https://github.com/NixOS/nixpkgs/commit/9a103c25947bfce409fb685e32ece24a01fd6a30)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40146554253/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rjfnc9x9gngciznrr4qjdd2d541rf5zb-onionshare-2.6.5-dist \
  /nix/store/niyv02zvz1g2iqrgdnz2pghzv4hm4z9y-snowflake-2.15.2 \
  /nix/store/xpf0m2mx0fy7ixp68v33ig1l0fw47697-tractor-5.1.0-dist \
  /nix/store/08dr7dawfs0nllcazyv4drwsjfvh91d1-onionshare-cli-2.6.5-dist \
  /nix/store/dd534y962c9yycxalg1lir9hi5ddwjrp-onionshare-2.6.5 \
  /nix/store/0q3nax9lzzz5pn7m1m520b8hy782awb0-carburetor-5.1.1 \
  /nix/store/51dylnyf3470gc9al0j2avjsx8aja2fi-onionshare-cli-2.6.5 \
  /nix/store/j7xdbmvk8izilmxqlys4xdq4w53xqqpz-tractor-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2wd4bgsx25qb1hmpj5rikm1prmzyw0r0-onionshare-2.6.5-dist \
  /nix/store/wgr7jbafnssajgh5nzvqgy06z2f380bl-onionshare-cli-2.6.5-dist \
  /nix/store/b2qcqdgpd81njiffcbic5x084v77a23p-onionshare-2.6.5 \
  /nix/store/xxd5rcz8x5pi8d1hlpzyzzzjf58dndmf-tractor-5.1.0 \
  /nix/store/lhnnm2k1j8gwsi4gp9pbds6yzlk9ha66-carburetor-5.1.1 \
  /nix/store/6jb5gcqrfalh2kyjz9hwknq286yxdy00-onionshare-cli-2.6.5 \
  /nix/store/xy5fcsr85zg182n28b9nvhivchgaiil4-tractor-5.1.0-dist \
  /nix/store/nqkgs9a6wgv2myf42nnahfz4bpkd80kj-snowflake-2.15.2
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- onionshare
- snowflake
- tractor
- carburetor
- onionshare-gui

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- onionshare
- snowflake
- tractor
- carburetor
- onionshare-gui

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- onionshare
- snowflake
