From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.agate-excel: 0.4.2 -> 0.4.3
Date: Thu, 12 Nov 2026 18:28:06 +0000
Message-ID: <586960.c6832336244@nixpkgs.nixlore.dev>
In-Reply-To: <586960@nixpkgs.nixlore.dev>
References: <586960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586960#issuecomment-6832336244
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586960`
Commit: [`f20b6111281d7c7d1173411fc05f4204b46fdf60`](https://github.com/NixOS/nixpkgs/commit/f20b6111281d7c7d1173411fc05f4204b46fdf60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f20b6111281d7c7d1173411fc05f4204b46fdf60..pull/586960/head))
Merge: [`8856b4d2a8e9e7fe44fae40b678738913e242a66`](https://github.com/NixOS/nixpkgs/commit/8856b4d2a8e9e7fe44fae40b678738913e242a66)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43270997877/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r0q3w49dz8qjnly4fqvy1bl6l48054la-python3.14-agate-excel-0.4.3 \
  /nix/store/gvwn4ga3w6hkg48y4jl6rmfd1w0mlqa7-csvkit-2.2.0 \
  /nix/store/1k0nwxl6a0agx5wlifvny9pgg8sidng3-python3.13-agate-excel-0.4.3-dist \
  /nix/store/a5sa70ramy6nzbh5nnf9lvbbsl3ij3hp-csvkit-2.2.0-dist \
  /nix/store/xvrgyhpzh9cbyl9ckh3nbb6shv3g5pvq-python3.14-agate-excel-0.4.3-dist \
  /nix/store/6is8jbw5a4n89bxgmkxcznyfxphcnyhp-python3.13-agate-excel-0.4.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q0zzxzsvhi70mf7gmpz15dfk25ny63ay-csvkit-2.2.0-dist \
  /nix/store/zva2lngka7l05ai4nywx02vi0m39p46r-python3.14-agate-excel-0.4.3 \
  /nix/store/dn62xfsjsd89v0grvx1gal2w6i5is802-python3.14-agate-excel-0.4.3-dist \
  /nix/store/z67cv7hz4pyqw6jxa7qs0wgjzzmyxdjf-csvkit-2.2.0 \
  /nix/store/31158lpnawn4m7x86f2hvpkvbbcr1nkk-python3.13-agate-excel-0.4.3 \
  /nix/store/nddi6qz0488j721vk2il6p5lrv93370r-python3.13-agate-excel-0.4.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/52wbzv9a8rwbmngvfhr49yf37vl56ygb-python3.14-agate-excel-0.4.3 \
  /nix/store/0iziqh93ix84q8r9rs07xcmynx0914f9-python3.13-agate-excel-0.4.3-dist \
  /nix/store/3apwzh3z623qdlf3rav5m5mzix3sm01a-python3.13-agate-excel-0.4.3 \
  /nix/store/xzpc5z8ixkczbxv99w83syzcmx8ybmrd-csvkit-2.2.0 \
  /nix/store/4q41h91z4nmy75lscy76pdy5zd4kmlny-python3.14-agate-excel-0.4.3-dist \
  /nix/store/f971i50fv9li8b376d47jddpw2s31y83-csvkit-2.2.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.agate-excel
- csvkit
- python313Packages.agate-excel

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.agate-excel
- csvkit
- python313Packages.agate-excel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- csvkit
- python313Packages.agate-excel
- python314Packages.agate-excel
