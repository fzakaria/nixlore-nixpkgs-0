From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rio-tiler: 8.0.5 -> 9.0.4
Date: Fri, 10 Apr 2026 06:55:19 +0000
Message-ID: <505365.c4221779799@nixpkgs.nixlore.dev>
In-Reply-To: <505365@nixpkgs.nixlore.dev>
References: <505365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505365#issuecomment-4221779799
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505365`
Commit: [`7dd6d4b8d0d51281d09507eb1577f18e41909514`](https://github.com/NixOS/nixpkgs/commit/7dd6d4b8d0d51281d09507eb1577f18e41909514) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7dd6d4b8d0d51281d09507eb1577f18e41909514..pull/505365/head))
Merge: [`56045d2218e7b4d1ba27e39360516321ded40d5d`](https://github.com/NixOS/nixpkgs/commit/56045d2218e7b4d1ba27e39360516321ded40d5d)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/24230225728

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505365-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/zvnq47b545mvx03jjkjkwq9pw3z0fsix-python3.13-async-geotiff-0.4.0 \
  /nix/store/22xpkdb0k8g9j84c23kgsgp9xkg2lnzr-python3.13-async-geotiff-0.4.0-dist \
  /nix/store/awxq514vdmnw3wlrfgj9dyjiml8da3bx-python3.13-async-tiff-0.7.1 \
  /nix/store/d6dzc4nlvmqkwk794rb6xff4w67hwlj7-python3.13-async-tiff-0.7.1-dist \
  /nix/store/ljqsdpm07vz2pb4qjw6va2n7czw2sbmy-python3.13-obspec-0.1.0 \
  /nix/store/4ni4zd3g9vs6jqv15vhrpmdlnsxh69pa-python3.13-obspec-0.1.0-dist \
  /nix/store/m1a7bk5myhrk44c61pc82fsxq97cb8nv-python3.13-rio-tiler-9.0.4 \
  /nix/store/ygf0hns2imzclwa1s05v3v6m7sc2jr4x-python3.13-rio-tiler-9.0.4-dist \
  /nix/store/nwyrgslmrqrd7yny9a4x5pwr7w719cxh-python3.14-async-geotiff-0.4.0 \
  /nix/store/farky54fb70ll4d1hqdc0bn6fp379zc1-python3.14-async-geotiff-0.4.0-dist \
  /nix/store/6vjr1ss8ryvq86zj3b0i6g6fykrp2vb7-python3.14-async-tiff-0.7.1 \
  /nix/store/v4h7vhr0hr6a7hhrq21i4a3ahi11668m-python3.14-async-tiff-0.7.1-dist \
  /nix/store/wc31fd1sn71gfk2r6yx49xmag149ywd2-python3.14-obspec-0.1.0 \
  /nix/store/fqvyw49gyiv6iywngrw0cdkwsy4905kv-python3.14-obspec-0.1.0-dist \
  /nix/store/hzgqi8la0wgaj5c4fmpd1da0xpx2l29w-python3.14-rio-tiler-9.0.4 \
  /nix/store/x9ps7z8w8ggsfdmcn7g56hi3r8qjvfrm-python3.14-rio-tiler-9.0.4-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505365-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/bl10q6imbfpgs7y5ihc3k5izprcs83hs-python3.13-async-geotiff-0.4.0 \
  /nix/store/42s4qrakn83pwzzv99aqb3rnznyp4vva-python3.13-async-geotiff-0.4.0-dist \
  /nix/store/gyqcjkmg2giarq23vf0qb7b8sp1zzpab-python3.13-async-tiff-0.7.1 \
  /nix/store/13b4l0gl5gd0fkbxp79x80mjz1r79dh3-python3.13-async-tiff-0.7.1-dist \
  /nix/store/mrjmjslrffkwghwrha6w7kwk33z7bz9n-python3.13-obspec-0.1.0 \
  /nix/store/y2zq70zk7h021ss2dhg6zca5h1h23hjz-python3.13-obspec-0.1.0-dist \
  /nix/store/zg3qlhrqnqjb3b1048kdpl9b8n2hdi24-python3.13-rio-tiler-9.0.4 \
  /nix/store/ac2yn1c1cz0z74517879v9z3nbj4nm9x-python3.13-rio-tiler-9.0.4-dist \
  /nix/store/iaafgznymwfjcwr74nfrizswgs9kpy0q-python3.14-async-geotiff-0.4.0 \
  /nix/store/hf24ljkxw09803135xmdnl9y77y0vj6n-python3.14-async-geotiff-0.4.0-dist \
  /nix/store/fzxlz92nfz9himbyk4l2c2cw29ms4s2x-python3.14-async-tiff-0.7.1 \
  /nix/store/r64zm6893kr86cs7a01xm2xyaajq5a1j-python3.14-async-tiff-0.7.1-dist \
  /nix/store/cbbkq6c4h4268ycwcvz1hr05g12jl545-python3.14-obspec-0.1.0 \
  /nix/store/al4cq85aarhb87h26mj90zxzmmhs1ldg-python3.14-obspec-0.1.0-dist \
  /nix/store/fkqz02gbf8xj1ygdfnvvyqyidm98y6k1-python3.14-rio-tiler-9.0.4 \
  /nix/store/0p2r5iz7kzlxfxk4drgmg4rirq86iz08-python3.14-rio-tiler-9.0.4-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505365-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/fxshzza5hh79cyklplwp46qf06fy4ak7-python3.13-obspec-0.1.0 \
  /nix/store/ip00x6dy963ykvwb804i2x4l5w2ya58c-python3.13-obspec-0.1.0-dist \
  /nix/store/grdj1g7lyrrr50pf1lg0zpbfzsqkjm0c-python3.14-obspec-0.1.0 \
  /nix/store/w68w4rgdyharyn8sg61snxj33qidi91x-python3.14-obspec-0.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505365-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/p0zccasyqr4qj1l5c9vjqck79vz8i92l-python3.13-async-geotiff-0.4.0 \
  /nix/store/ns709xpnmhrr8hmj39pcacrwpfpkmzlb-python3.13-async-geotiff-0.4.0-dist \
  /nix/store/llxwzkr3wi3cjr8x39y018xjcg119rbg-python3.13-async-tiff-0.7.1 \
  /nix/store/v9fpq18iyranj396zfylyiwr92f517wq-python3.13-async-tiff-0.7.1-dist \
  /nix/store/ffvm8csampj238nhpmql91myhcwqsims-python3.13-obspec-0.1.0 \
  /nix/store/0yd9a2j6yaz2a5bazr01iqj9gvch3jyd-python3.13-obspec-0.1.0-dist \
  /nix/store/dwdf4wszzc9379yqkfww1wvvwily4yhf-python3.13-rio-tiler-9.0.4 \
  /nix/store/biicsafsrx9yxjrynq1yw37r0y3mmx17-python3.13-rio-tiler-9.0.4-dist \
  /nix/store/ibjqxicx2mg8lb1hd061wx3qk8i4lphn-python3.14-async-geotiff-0.4.0 \
  /nix/store/1qjs5i7akvp5bmnsklgr74lcpkj8nvs2-python3.14-async-geotiff-0.4.0-dist \
  /nix/store/gj17g2v6rqwcypgimxf5dl463xy2hk1y-python3.14-async-tiff-0.7.1 \
  /nix/store/irmj689aw7vilg8vlb0cx7qgka71z39r-python3.14-async-tiff-0.7.1-dist \
  /nix/store/wmm9jy80k29pbh97527amkmjlrrc37lq-python3.14-obspec-0.1.0 \
  /nix/store/k0vlc4fc9vnhr5b0hypb450sfrvvd14a-python3.14-obspec-0.1.0-dist \
  /nix/store/1slqyc9n4mpgvff9d4wvrxq6vsz1k6v3-python3.14-rio-tiler-9.0.4 \
  /nix/store/j4lg3r7dhdlkm1m43q8mkzvqjg6r3k21-python3.14-rio-tiler-9.0.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.async-geotiff
- python313Packages.async-geotiff.dist
- python313Packages.async-tiff
- python313Packages.async-tiff.dist
- python313Packages.obspec
- python313Packages.obspec.dist
- python313Packages.rio-tiler
- python313Packages.rio-tiler.dist
- python314Packages.async-geotiff
- python314Packages.async-geotiff.dist
- python314Packages.async-tiff
- python314Packages.async-tiff.dist
- python314Packages.obspec
- python314Packages.obspec.dist
- python314Packages.rio-tiler
- python314Packages.rio-tiler.dist

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.async-geotiff
- python313Packages.async-geotiff.dist
- python313Packages.async-tiff
- python313Packages.async-tiff.dist
- python313Packages.obspec
- python313Packages.obspec.dist
- python313Packages.rio-tiler
- python313Packages.rio-tiler.dist
- python314Packages.async-geotiff
- python314Packages.async-geotiff.dist
- python314Packages.async-tiff
- python314Packages.async-tiff.dist
- python314Packages.obspec
- python314Packages.obspec.dist
- python314Packages.rio-tiler
- python314Packages.rio-tiler.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.obspec
- python313Packages.obspec.dist
- python314Packages.obspec
- python314Packages.obspec.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 16 packages built:

- python313Packages.async-geotiff
- python313Packages.async-geotiff.dist
- python313Packages.async-tiff
- python313Packages.async-tiff.dist
- python313Packages.obspec
- python313Packages.obspec.dist
- python313Packages.rio-tiler
- python313Packages.rio-tiler.dist
- python314Packages.async-geotiff
- python314Packages.async-geotiff.dist
- python314Packages.async-tiff
- python314Packages.async-tiff.dist
- python314Packages.obspec
- python314Packages.obspec.dist
- python314Packages.rio-tiler
- python314Packages.rio-tiler.dist
