From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozjpeg: fix static builds
Date: Tue, 17 Nov 2026 13:40:26 +0000
Message-ID: <589349.c6949708881@nixpkgs.nixlore.dev>
In-Reply-To: <589349@nixpkgs.nixlore.dev>
References: <589349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589349#issuecomment-6949708881
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 589349`
Commit: [`0311454170932dd4e249a643f0592d0c926816ed`](https://github.com/NixOS/nixpkgs/commit/0311454170932dd4e249a643f0592d0c926816ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0311454170932dd4e249a643f0592d0c926816ed..pull/589349/head))
Merge: [`5448e43c883ed7cdd168c5df74a47c34d66018f1`](https://github.com/NixOS/nixpkgs/commit/5448e43c883ed7cdd168c5df74a47c34d66018f1)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44092673613/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/jdjh8a42v2cw3dh1wg5jivl8mbw13ji6-python3.13-mozjpeg_lossless_optimization-1.3.3 \
  /nix/store/0h4kj7mmx01y0p9g90nyc8qhrrdrvk4n-python3.14-mozjpeg_lossless_optimization-1.3.3 \
  /nix/store/jzhl2xjfb4sigzqmgj1y5sclm64mkb2p-python3.14-mozjpeg_lossless_optimization-1.3.3-dist \
  /nix/store/62by5cmdfnlfam3z5z2fshaxd1rj6cb5-kcc-9.6.2-dist \
  /nix/store/zz94pjg6x62rpd11p5a23xw1v6c9vac3-python3.13-mozjpeg_lossless_optimization-1.3.3-dist \
  /nix/store/jqicywg3gf7qbri00qg15jyb9jjx4ax5-mozjpeg-4.1.5 \
  /nix/store/08xjrw3412cjdbv84qp9ghwgscvdm5id-kcc-9.6.2 \
  /nix/store/lb16b0wq5www3d9h6q4h1j9rbc73lj8b-jpeg-archive-2.2.0 \
  /nix/store/h5qw6mn5sfkhvbsa3mns4mq4bcawvfwa-image_optim-0.31.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/iih2r1rxjmb3jg0ijhp1z9p7aw1lgp82-python3.13-mozjpeg_lossless_optimization-1.3.3 \
  /nix/store/n66m2x5xd4i86d6c13g7z4z3b2fy322v-python3.14-mozjpeg_lossless_optimization-1.3.3 \
  /nix/store/clabqc7c6xdh02j2ncawnx1y6lnc0847-image_optim-0.31.4 \
  /nix/store/3093s5pmhdhg6d57ycg0qwd831ps7qi6-python3.14-mozjpeg_lossless_optimization-1.3.3-dist \
  /nix/store/lfp5ppziy8nbq4gyp92rscfq3zixsmgc-kcc-9.6.2-dist \
  /nix/store/p2q663w85r168dk7k3lwai5mawwm6f9s-python3.13-mozjpeg_lossless_optimization-1.3.3-dist \
  /nix/store/1p3yhf9ykpj5fyjx3v37i0ys5bhschb3-kcc-9.6.2 \
  /nix/store/bzw5p7sbybpxvx0d2b4733gfvpy9lwsp-jpeg-archive-2.2.0 \
  /nix/store/v5hppb5wi1dchi39w90cknb4xp5d7da5-mozjpeg-4.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- jpeg-archive
- mozjpeg
- python313Packages.mozjpeg_lossless_optimization
- python314Packages.mozjpeg_lossless_optimization
- image_optim
- kcc

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- jpeg-archive
- mozjpeg
- python313Packages.mozjpeg_lossless_optimization
- python314Packages.mozjpeg_lossless_optimization
- image_optim
- kcc
