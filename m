From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartoMinimal: 1.10.18 -> 1.11.9
Date: Fri, 30 Oct 2026 18:01:00 +0000
Message-ID: <570879.c6529874675@nixpkgs.nixlore.dev>
In-Reply-To: <570879@nixpkgs.nixlore.dev>
References: <570879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570879#issuecomment-6529874675
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 570879`
Commit: [`9600bcdbd55c83719976ebfaf799fc60033e032d`](https://github.com/NixOS/nixpkgs/commit/9600bcdbd55c83719976ebfaf799fc60033e032d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9600bcdbd55c83719976ebfaf799fc60033e032d..pull/570879/head))
Merge: [`b550d26092092860f4b49980e6308bf8a016a331`](https://github.com/NixOS/nixpkgs/commit/b550d26092092860f4b49980e6308bf8a016a331)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41093267106/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gfgvk48drzdyhaaxgv48m79mh6aysa7k-python3.13-otter-grader-7.0.0 \
  /nix/store/c2r17iql6mzmfc4irkj63i8h34np1w09-python3.14-otter-grader-7.0.0-dist \
  /nix/store/g367x7fw5y4vyvdwj2vdjar5wp26sjwc-python3.14-otter-grader-7.0.0 \
  /nix/store/61nl1sj8klnpnlc00w9jzgvgk8cpqvig-quarto-1.10.19 \
  /nix/store/7qyx7a140snvn5ih8rg1h49qlqixx9gk-quarto-1.10.19 \
  /nix/store/fg3fr8xy24lllsk0hhnjs2z2q0sq6hxz-python3.13-otter-grader-7.0.0-dist \
  /nix/store/fv2ljixiqqk5mg8i1widj0nf7bmq7mm4-rstudio-2026.09.0+174 \
  /nix/store/h97cp8gdbnb3s9c93vb6zrlb865cdnvy-rstudio-2026.09.0+174 \
  /nix/store/7i4ls5xm7jsqdk7074awv3335rmqndj8-rstudio-2026.09.0+174-wrapper \
  /nix/store/pssy18njz5by0ql8adznwp52ksq5hy7f-rstudio-2026.09.0+174-wrapper
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pz4wvjiq6xhsyz3r6ymnrj3v01dy7jfk-rstudio-2026.09.0+174-wrapper \
  /nix/store/55gc8c1njb5yy34y9dqs4p2d97902f1q-python3.13-otter-grader-7.0.0-dist \
  /nix/store/6zj8q2y4i7cy8f5aq0369qqp1ciwl6s8-quarto-1.10.19 \
  /nix/store/mj95flyd7w6xlb3qvwcjgzil5vv5893q-rstudio-2026.09.0+174-wrapper \
  /nix/store/481pds7s13c7r2bl38isxcq35blpa4ar-rstudio-2026.09.0+174 \
  /nix/store/k45d8l43a5g2n87iw845h39rzx41cnbf-python3.14-otter-grader-7.0.0 \
  /nix/store/84i8gvf8larrjhvrsyj18hw4w57v2gvl-python3.13-otter-grader-7.0.0 \
  /nix/store/gs1dgi5y0rgsnmzcnjr59pl7wvmwdak7-rstudio-2026.09.0+174 \
  /nix/store/2frr8jdiq3fq313mas04apmdzir84r5k-python3.14-otter-grader-7.0.0-dist \
  /nix/store/jzph6cnfmflljfmy9r7mxdy5fs5hvi21-quarto-1.10.19
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c2lq6ki0xcgayvw0gbszzrgxdm2jiw7q-python3.13-otter-grader-7.0.0 \
  /nix/store/19d6ph4g05h50d9bn19p1x2h641kanh9-python3.14-otter-grader-7.0.0-dist \
  /nix/store/fhiij5pcvh6f9llwivbw87hqyb6wpi5i-python3.13-otter-grader-7.0.0-dist \
  /nix/store/gxwy80vd348fnrnai18y6awbflkkpcji-quarto-1.10.19 \
  /nix/store/dgyxif23k52xf73rnpiqknpmyiff6h7d-quarto-1.10.19 \
  /nix/store/n2pqxy54lysjj0s5bka4rgac28r9bvh1-python3.14-otter-grader-7.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- quarto
- quartoMinimal
- python314Packages.otter-grader
- rstudio-server
- rstudioServerWrapper
- python313Packages.otter-grader
- rstudioWrapper
- rstudio

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- quarto
- quartoMinimal
- python314Packages.otter-grader
- rstudio-server
- rstudioServerWrapper
- python313Packages.otter-grader
- rstudioWrapper
- rstudio

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- rstudio
- rstudioWrapper

  :white_check_mark: 4 packages built:

- python313Packages.otter-grader
- python314Packages.otter-grader
- quarto
- quartoMinimal
