From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elastix: 5.2.0 -> 5.3.1
Date: Fri, 15 May 2026 21:49:19 +0000
Message-ID: <520598.c4463950987@nixpkgs.nixlore.dev>
In-Reply-To: <520598@nixpkgs.nixlore.dev>
References: <520598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520598#issuecomment-4463950987
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520598`
Commit: [`6940470d12ff6140f25beabae54e5be4fbdbc6b2`](https://github.com/NixOS/nixpkgs/commit/6940470d12ff6140f25beabae54e5be4fbdbc6b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6940470d12ff6140f25beabae54e5be4fbdbc6b2..pull/520598/head))
Merge: [`e93e9b4edd020712013e1c879203363dfec617bd`](https://github.com/NixOS/nixpkgs/commit/e93e9b4edd020712013e1c879203363dfec617bd)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25936583881

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520598-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/w8nyrbxj18bxaw7x2rql0k3aqla2zyrf-elastix-5.3.1 \
  /nix/store/simwhrqw88a5219rx19r8r95nhhayrlp-python3.13-medpy-0.5.2 \
  /nix/store/zfqngd5pmkbn263hilwnhzlq4d78fr4r-python3.13-medpy-0.5.2-dist \
  /nix/store/0sjxvxpm7nz5z1d4021xbm4i1am0m9s8-python3.13-medvol-0.0.20 \
  /nix/store/gkbrn2w5xv51wzqrxiyh4w8i5m1g6ziw-python3.13-medvol-0.0.20-dist \
  /nix/store/xb77gygz44lrgxay5lyf0i5b0s7qm0vx-python3.13-napari-nifti-0.0.17 \
  /nix/store/9l50vfpj7l81xk4kqnr4skyx5ymppf59-python3.13-napari-nifti-0.0.17-dist \
  /nix/store/7n2z8i760jnp8zsqf81bdbg83xfnrfmy-python3.13-pymedio-0.2.14 \
  /nix/store/pjf52qiygqwbwj1kz91gqh6iywhcydp9-python3.13-pymedio-0.2.14-dist \
  /nix/store/nf60r6s940cwp5g02dwlp2ycxsiihi0w-python3.13-pyradiomics-3.1.0 \
  /nix/store/j5wp1vykmqhiasj06alh1vm6d2ldi7kz-python3.13-pyradiomics-3.1.0-dist \
  /nix/store/m64dbvjvjkdw802plzd0a2anj6912446-python3.13-simpleitk-2.5.4 \
  /nix/store/r934jawzpy7lcma1bnkypfwn3a2zmg6y-python3.13-simpleitk-2.5.4-dist \
  /nix/store/mbnpn3z9cnswr3sifq9dkyqsn7zg62z1-python3.13-torchio-1.0.1 \
  /nix/store/gpirz3yyk4wilb6splhn1pyrjnbhlymg-python3.13-torchio-1.0.1-dist \
  /nix/store/27m0jz0r8k3i8krm9hf8n5859ws541i6-python3.14-medpy-0.5.2 \
  /nix/store/asi4pz9mdbxab9x79xnmhl6f52phxlha-python3.14-medpy-0.5.2-dist \
  /nix/store/w2q0a1a3iwbh1rydn8psr95mf2d5f3ck-python3.14-medvol-0.0.20 \
  /nix/store/40dagbqr49li59n7jwd6wzgb6l545zf4-python3.14-medvol-0.0.20-dist \
  /nix/store/c92f8p0nfx8fcmr4wnyqqz0y7px1rac3-python3.14-napari-nifti-0.0.17 \
  /nix/store/cxqr7ymsvxnfzv84nc0xzacl3l3ydxpn-python3.14-napari-nifti-0.0.17-dist \
  /nix/store/4y5wg25y09jli7rmpq7ybsq6yxx5p6z6-python3.14-pymedio-0.2.14 \
  /nix/store/a8b2gnfy5q9v61zp1wkb0l1wgwpwinhv-python3.14-pymedio-0.2.14-dist \
  /nix/store/gp96a20kx4cv3hin2kh4igihl38362aa-python3.14-pyradiomics-3.1.0 \
  /nix/store/pqjn6b4ipq8dv5mc5qrb0db460h0gfvr-python3.14-pyradiomics-3.1.0-dist \
  /nix/store/lycwb8dp5837fjc8hibgin8piniyy6b0-python3.14-simpleitk-2.5.4 \
  /nix/store/wr4j8aigli61x0yhzx2ap08dsi3gb2h3-python3.14-simpleitk-2.5.4-dist \
  /nix/store/mirdi9fqgh6m5cv21qzk0m8riclk5z8q-python3.14-torchio-1.0.1 \
  /nix/store/06mm2yl8kd4xjgc5dx8xqia5vhzvxpzh-python3.14-torchio-1.0.1-dist \
  /nix/store/xyash35lfma3qs26ll039lv7vg2abfwq-simpleitk-2.5.4
```
---
### `x86_64-linux`

  :white_check_mark: 30 packages built:

- elastix
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python314Packages.medpy
- python314Packages.medpy.dist
- python314Packages.medvol
- python314Packages.medvol.dist
- python314Packages.napari-nifti
- python314Packages.napari-nifti.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.pyradiomics
- python314Packages.pyradiomics.dist
- python314Packages.simpleitk
- python314Packages.simpleitk.dist
- python314Packages.torchio
- python314Packages.torchio.dist
- simpleitk

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- elastix

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
