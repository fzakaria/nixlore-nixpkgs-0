From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybigwig: 0.3.29 -> 0.3.30
Date: Sat, 21 Nov 2026 22:49:05 +0000
Message-ID: <591187.c7070447770@nixpkgs.nixlore.dev>
In-Reply-To: <591187@nixpkgs.nixlore.dev>
References: <591187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591187#issuecomment-7070447770
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591187`
Commit: [`1b6f30b8ba5769413e4006bb11ac93e87431e4c4`](https://github.com/NixOS/nixpkgs/commit/1b6f30b8ba5769413e4006bb11ac93e87431e4c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b6f30b8ba5769413e4006bb11ac93e87431e4c4..pull/591187/head))
Merge: [`3eef18135b8bda77bb37e7edee098102a3fd6383`](https://github.com/NixOS/nixpkgs/commit/3eef18135b8bda77bb37e7edee098102a3fd6383)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44958007235/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7fim4s4gcbp4qi66jzk2k1b4h18ng5j6-python3.14-pybigwig-0.3.30 \
  /nix/store/8zcr3nz78h6bq1knbzah1la9ffzda3hw-python3.13-pybigwig-0.3.30-dist \
  /nix/store/5l2v4kyzpl9mj52gms21dm4bfbvfcapc-python3.13-pybigwig-0.3.30 \
  /nix/store/wrp9g4dm1k1rlghbvnwplwkqx1g71l6j-deeptools-3.5.6 \
  /nix/store/gp15hq3xjazbvj97qkcvcq93hryjqj4c-deeptools-3.5.6-dist \
  /nix/store/prr0jdhcda19k7zblan30zgdk1qyvqr5-python3.14-pybigwig-0.3.30-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vy1fn9zvfvj3g2pjyn26q13r7advc255-python3.13-pybigwig-0.3.30-dist \
  /nix/store/46hvcrvlld2a9x2qfv0glancln79mixv-python3.14-pybigwig-0.3.30 \
  /nix/store/yjz1mkc38smghmpq57ji5gn5gxg7y0gv-deeptools-3.5.6 \
  /nix/store/j98qp1cj93ahdwxi33rb1ivpll26xb27-python3.14-pybigwig-0.3.30-dist \
  /nix/store/70b7z2d75s09h36z12lywhiy5sm6q4fv-deeptools-3.5.6-dist \
  /nix/store/ya4h6k4im0qn3cm8mm6sz4j189kma0v1-python3.13-pybigwig-0.3.30
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v90ygj2vmmwv5ggbx5yz5z86c9r6ldid-deeptools-3.5.6 \
  /nix/store/30px9gbnrr6jzclfh1ljg4gmkm558sli-python3.14-pybigwig-0.3.30 \
  /nix/store/lm58bxsdp4izc5a09m9gjpbvzddsdaxb-deeptools-3.5.6-dist \
  /nix/store/20dfgr4svvrgp4lx9bs77rc722z5zxax-python3.13-pybigwig-0.3.30 \
  /nix/store/f9vpdrrbz90w59aq9mf81y6v8xj8nk0i-python3.14-pybigwig-0.3.30-dist \
  /nix/store/qgslk3yj0v42x2jhl7c6nm8spdcyi5v0-python3.13-pybigwig-0.3.30-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pybigwig
- python313Packages.pybigwig
- deeptools

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pybigwig
- python313Packages.pybigwig
- deeptools

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- deeptools
- python313Packages.pybigwig
- python314Packages.pybigwig
