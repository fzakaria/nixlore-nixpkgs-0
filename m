From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jc: 1.26.0 -> 1.26.3
Date: Mon, 19 Oct 2026 10:24:54 +0000
Message-ID: <575810.c6265052819@nixpkgs.nixlore.dev>
In-Reply-To: <575810@nixpkgs.nixlore.dev>
References: <575810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575810#issuecomment-6265052819
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575810`
Commit: [`583f7288019c39f3298e8906b084257f7ae36602`](https://github.com/NixOS/nixpkgs/commit/583f7288019c39f3298e8906b084257f7ae36602) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/583f7288019c39f3298e8906b084257f7ae36602..pull/575810/head))
Merge: [`51d0e2f480aec6caf16af8febffec74ef291942a`](https://github.com/NixOS/nixpkgs/commit/51d0e2f480aec6caf16af8febffec74ef291942a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39235695421/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xvin2mxkdflpp9c8v8cishn0xjn4k259-python3.13-pytest-mh-1.0.30-dist \
  /nix/store/hkgjj0gsc0ki61iccn0iy6ar2vpnfdxf-python3.13-pytest-mh-1.0.30 \
  /nix/store/503awivgxcwwy9qz8qh9cm9m7h5205fi-python3.14-jc-1.26.1-dist \
  /nix/store/z1bj4iiplslja89nps1yzc85cm9j2kcn-python3.14-jc-1.26.1 \
  /nix/store/qrzsl2la302f97irxkpsdvndidz6xhbv-python3.14-pytest-mh-1.0.30-dist \
  /nix/store/5rf64nds9viq14dryzw2zjhk0bb6x5bs-python3.13-jc-1.26.1-dist \
  /nix/store/kayrm8vb5z8qi9f8w8nzscyvy093ljwp-python3.14-pytest-mh-1.0.30 \
  /nix/store/gcrwbh4d6ls6hadshnn95mki2vffaaf4-python3.13-jc-1.26.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/azh9wx1bngyqlhzlf5qpwfccqkfxsq57-python3.13-jc-1.26.1 \
  /nix/store/23irzygds2npafi94x3jkrc0ayladyq9-python3.14-pytest-mh-1.0.30 \
  /nix/store/jmwng2913z5ryvi2cmaasyhvsl7j6v89-python3.13-pytest-mh-1.0.30-dist \
  /nix/store/k8wvlhijarvilphd2yip6yb9dx46j4ml-python3.13-pytest-mh-1.0.30 \
  /nix/store/1253a77dkbl864klrcavmswbs4c1vbrh-python3.14-jc-1.26.1-dist \
  /nix/store/1bhgq17dhq41akqf8djgib3zn6pn4ipx-python3.14-jc-1.26.1 \
  /nix/store/f60bzwyixfx2zkivznv6rsdvfrccz02g-python3.13-jc-1.26.1-dist \
  /nix/store/hy3dgfyr11d1j54qgh5slsrbs52hmwq0-python3.14-pytest-mh-1.0.30-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bbjqqx2k1lm90z0ycvhwaq1a5vasxvzr-python3.13-pytest-mh-1.0.30-dist \
  /nix/store/cdm3jwal40bq17pfa5qwnpy9fc9nqmnp-python3.14-pytest-mh-1.0.30 \
  /nix/store/1i2n415dxlh4pqfc72jh4525zqahadlx-python3.13-jc-1.26.1 \
  /nix/store/9vjv9q0zm1dgz0ah86g8a0w347c9nf6d-python3.14-pytest-mh-1.0.30-dist \
  /nix/store/8i2rksvv0d9qm2wx05cn8lc4cq2y4fs2-python3.14-jc-1.26.1 \
  /nix/store/vzaiab72vh53gbvnxjpz8cvs3n72xrlj-python3.13-pytest-mh-1.0.30 \
  /nix/store/910sr7l6a9krnxh40h5w4p0vvskawp52-python3.13-jc-1.26.1-dist \
  /nix/store/aygc0y88g1iqg7md3kc666ql69njmg0n-python3.14-jc-1.26.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.jc
- python313Packages.pytest-mh
- jc (python314Packages.jc)
- python314Packages.pytest-mh

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- jc (python314Packages.jc)
- python314Packages.pytest-mh
- python313Packages.pytest-mh
- python313Packages.jc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- jc (python314Packages.jc)
- python313Packages.jc
- python313Packages.pytest-mh
- python314Packages.pytest-mh
