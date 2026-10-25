From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mapbox-earcut: 2.0.0 -> 2.1.0
Date: Sun, 25 Oct 2026 07:47:22 +0000
Message-ID: <564450.c6395043761@nixpkgs.nixlore.dev>
In-Reply-To: <564450@nixpkgs.nixlore.dev>
References: <564450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564450#issuecomment-6395043761
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564450 --eval local`
Commit: [`18f43bc2e0390fb2c74e301d3bfc66b840f345bf`](https://github.com/NixOS/nixpkgs/commit/18f43bc2e0390fb2c74e301d3bfc66b840f345bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/18f43bc2e0390fb2c74e301d3bfc66b840f345bf..pull/564450/head))
Merge: [`2f2d3ccd827820e8f25ec8b9284fa1aa23c97157`](https://github.com/NixOS/nixpkgs/commit/2f2d3ccd827820e8f25ec8b9284fa1aa23c97157)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40167135485/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w524zrkgz4qps3qh0dczkvh6pcpn5dnm-python3.14-manimgl-1.7.2 \
  /nix/store/59ssnjaqxar3mdw8vb960n2qmjlzsm4c-python3.13-gdsfactory-9.45.0-dist \
  /nix/store/g2qbx7g2bb65cawf5vwgjfp0hs1vigil-python3.14-manimgl-1.7.2-dist \
  /nix/store/6l2n9khk5pb0k0gkfh6wznngvlp59br5-python3.13-mapbox-earcut-2.1.0-dist \
  /nix/store/6iilc04vrv2pz000wjvjkmqz77hhhipc-python3.13-gdsfactory-9.45.0 \
  /nix/store/27w7hdzdv43p834634fncg8p7rwcb0yv-python3.14-mapbox-earcut-2.1.0 \
  /nix/store/09cg3v9yy79a7nkxbax5x94irm219nph-python3.13-manimgl-1.7.2 \
  /nix/store/64nibh0asj39m90snxphywsfhic9izsy-python3.13-manimgl-1.7.2-dist \
  /nix/store/mi4m736q1gj54g5aw5pkdc9bckagw0j4-python3.13-mapbox-earcut-2.1.0 \
  /nix/store/srrz5nshv3a77czgz07qnccc3svcsbyr-python3.14-mapbox-earcut-2.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3gpvrivni3mr5cih0i73s4fslswr41gb-python3.14-manimgl-1.7.2 \
  /nix/store/c5lkp3dfc1aw3r2sdk38rvbp60v7ih6j-python3.13-mapbox-earcut-2.1.0 \
  /nix/store/li9f9lk5ia5ka5y00j30k958vcxvxr7n-python3.13-manimgl-1.7.2 \
  /nix/store/n22rflrm4wrmzqmk5rv0rrlgbgnxwn4k-python3.14-manimgl-1.7.2-dist \
  /nix/store/ap5sd3b93a72rbamnyjvgiixb734cyjp-python3.13-mapbox-earcut-2.1.0-dist \
  /nix/store/cwaxqb2zsyvp8zq6mkf8mzshbbvaza9j-python3.14-mapbox-earcut-2.1.0 \
  /nix/store/8zxb0b7jn818xigm0vvlv1wmsdkkdapx-python3.13-manimgl-1.7.2-dist \
  /nix/store/1riabi4ybflzv7h5xk09v5bjnbn7b7pg-python3.14-mapbox-earcut-2.1.0-dist \
  /nix/store/lhkmahqbf325qwjqzp4pqsnyn3j06nbj-python3.13-gdsfactory-9.45.0 \
  /nix/store/mmxhvijb9pi2njlhpwcaf22nzxw4vjfr-python3.13-gdsfactory-9.45.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/14m4dw17c7aknx2n5y8wrwiq7c0sdxd3-python3.13-manimgl-1.7.2 \
  /nix/store/77xvwaz838c4cpyzcjqza5k5sdvxl9mv-python3.14-mapbox-earcut-2.1.0-dist \
  /nix/store/i5mb9qki2q5fk1kmv9xapg46wzdnlyls-python3.13-mapbox-earcut-2.1.0 \
  /nix/store/ywnc2rl4xna2cxacc319xhr8hlq1h3sw-python3.14-mapbox-earcut-2.1.0 \
  /nix/store/hpplm71c8pqsd95yk2h55rw27jdvm86k-python3.13-mapbox-earcut-2.1.0-dist \
  /nix/store/kn79jks6396hjwyi0p58gz5r5wwxf68n-python3.13-manimgl-1.7.2-dist \
  /nix/store/p1bvdhkjmarvx7qcl4kb97ga20b6y8p6-python3.14-manimgl-1.7.2 \
  /nix/store/w4cwnxxl8by341yd9ycx3mkw37swliyf-python3.14-manimgl-1.7.2-dist
```
---
### `x86_64-linux`

  :x: 8 packages failed to build:

- manim
- git-sim
- manim-slides
- python313Packages.manim
- py3dtiles
- python314Packages.manim
- python314Packages.py3dtiles
- python313Packages.py3dtiles

  :white_check_mark: 5 packages built:

- python313Packages.manimgl
- python313Packages.mapbox-earcut
- python314Packages.manimgl
- python314Packages.mapbox-earcut
- python313Packages.gdsfactory

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- git-sim
- manim
- manim-slides
- python313Packages.manim
- py3dtiles
- python314Packages.manim
- python314Packages.py3dtiles
- python313Packages.py3dtiles

  :white_check_mark: 5 packages built:

- python313Packages.manimgl
- python313Packages.mapbox-earcut
- python314Packages.manimgl
- python314Packages.mapbox-earcut
- python313Packages.gdsfactory

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 3 packages marked as broken and skipped:

- py3dtiles
- python313Packages.py3dtiles
- python314Packages.py3dtiles

  :x: 6 packages failed to build:

- git-sim
- manim
- manim-slides
- python313Packages.gdsfactory
- python313Packages.manim
- python314Packages.manim

  :white_check_mark: 4 packages built:

- python313Packages.manimgl
- python313Packages.mapbox-earcut
- python314Packages.manimgl
- python314Packages.mapbox-earcut
