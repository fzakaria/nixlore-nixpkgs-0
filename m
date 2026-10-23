From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.molecule-plugins: 25.8.12 -> 26.11.0
Date: Fri, 23 Oct 2026 20:23:17 +0000
Message-ID: <540003.c6373992803@nixpkgs.nixlore.dev>
In-Reply-To: <540003@nixpkgs.nixlore.dev>
References: <540003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540003#issuecomment-6373992803
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 540003`
Commit: [`827f2825241423df91018f57bb22da2f6156bdc3`](https://github.com/NixOS/nixpkgs/commit/827f2825241423df91018f57bb22da2f6156bdc3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/827f2825241423df91018f57bb22da2f6156bdc3..pull/540003/head))
Merge: [`9b6df9dc2d4cde0567dcd62b193c3de241a8ec05`](https://github.com/NixOS/nixpkgs/commit/9b6df9dc2d4cde0567dcd62b193c3de241a8ec05)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40015567238/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q84xarqz1lhn2zl1gfd0k5w2sc4flm38-python3.14-molecule-plugins-26.10.12 \
  /nix/store/dbmh2pplial8s2s3rl7pza4h8pm39ydc-python3.14-molecule-26.8.0-dist \
  /nix/store/d39zr2cn0pnzskixsdvd8y4ab4qlxjm0-python3.13-molecule-plugins-26.10.12-dist \
  /nix/store/4j763i77nhhwafhyn2v60nxp8i3kcgm0-python3.13-molecule-26.8.0-dist \
  /nix/store/c1waqrnid60frjb2hk5nx8rhc11czyvq-python3.14-molecule-26.8.0 \
  /nix/store/gbagr4826vhl4h21b80y2b3asjawygzl-python3.14-molecule-26.8.0 \
  /nix/store/iy45r4xlzqyxs6dca808wpqqn3iychkd-python3.14-molecule-plugins-26.10.12-dist \
  /nix/store/q6d8p6cmrnr7c6954kmqqv3mri5sk159-python3.13-molecule-plugins-26.10.12 \
  /nix/store/2m0rlk9vnwfrimyk376mm45d3hn63zsk-python3.14-molecule-26.8.0-dist \
  /nix/store/3swzipv0sln9gdi6l1v6axc5yy5m28gb-python3.13-molecule-26.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wbiha8r0zxkaylwwq5v7gc824g0sd1b5-python3.13-molecule-plugins-26.10.12-dist \
  /nix/store/60ym20s8jw7nqwxkc7ks0ilh9shhf4vp-python3.14-molecule-plugins-26.10.12 \
  /nix/store/acy1izj1337dwz0dqmyf5ixd1q3yscqm-python3.14-molecule-26.8.0-dist \
  /nix/store/gyizfrsm9bgdp20wd7jaaxl2v9qqwh7s-python3.14-molecule-26.8.0-dist \
  /nix/store/9jwxxbz32rmxnhr9ri1z5fyxg0rk1d8d-python3.14-molecule-26.8.0 \
  /nix/store/7jpg5k75rn9saqb9nkbab0d75kfiykmf-python3.14-molecule-plugins-26.10.12-dist \
  /nix/store/nh5ycn90zkp2v06pi264c3znjlm266cj-python3.13-molecule-26.8.0-dist \
  /nix/store/nhqzj1wp6lw6abakfyld9a0zvqcnn5v1-python3.13-molecule-26.8.0 \
  /nix/store/v65c9f8qxn4cy5gxapbhpfjxzh0d9vax-python3.13-molecule-plugins-26.10.12 \
  /nix/store/na0148vd1h4i1xqr1zvh8r29291g5lic-python3.14-molecule-26.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gz9lsz8l59m9xxwjka0ha3sy77zglb05-python3.14-molecule-26.8.0 \
  /nix/store/4hb19j8sgaab16s6lh1xbxnl1rckv0n5-python3.13-molecule-plugins-26.10.12 \
  /nix/store/n08ldhazbzxbckpjbyk0vpwbmb34if5n-python3.13-molecule-plugins-26.10.12-dist \
  /nix/store/3200brc9pb82h8g7xg2mkqdir7bz2fyj-python3.14-molecule-26.8.0-dist \
  /nix/store/ggg3ya7nhabl8prggk0mf2f6h1yzv8wl-python3.14-molecule-plugins-26.10.12 \
  /nix/store/f574f64cx3sq3mfr0la6gjyvm16fny5a-python3.14-molecule-26.8.0-dist \
  /nix/store/xp18zw4q77alnhqf0wwnahmaxr29rsps-python3.13-molecule-26.8.0-dist \
  /nix/store/5937g62rxjki8j34yf03pyw24p2hvgk7-python3.14-molecule-plugins-26.10.12-dist \
  /nix/store/dl4h13yfvnbvf6dq829zi1p55szbl6r0-python3.14-molecule-26.8.0 \
  /nix/store/zjrph4wf85wcgwdr2j0pksarvs9si3g4-python3.13-molecule-26.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.molecule-plugins
- python314Packages.molecule
- python314Packages.molecule-plugins
- molecule
- python313Packages.molecule

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.molecule-plugins
- python313Packages.molecule
- python314Packages.molecule-plugins
- molecule
- python314Packages.molecule

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- molecule
- python313Packages.molecule
- python313Packages.molecule-plugins
- python314Packages.molecule
- python314Packages.molecule-plugins
