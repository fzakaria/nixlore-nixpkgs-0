From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: 1.20.1 -> 1.20.2
Date: Wed, 18 Nov 2026 19:04:46 +0000
Message-ID: <589388.c6988624669@nixpkgs.nixlore.dev>
In-Reply-To: <589388@nixpkgs.nixlore.dev>
References: <589388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589388#issuecomment-6988624669
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589388`
Commit: [`2fc26425bc6511f91ca38aebd229182dec4c7fdf`](https://github.com/NixOS/nixpkgs/commit/2fc26425bc6511f91ca38aebd229182dec4c7fdf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2fc26425bc6511f91ca38aebd229182dec4c7fdf..pull/589388/head))
Merge: [`8236de76f2ccd50a3d2327db8cb3fe39f4035e40`](https://github.com/NixOS/nixpkgs/commit/8236de76f2ccd50a3d2327db8cb3fe39f4035e40)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44372620069/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r0iilbynf5ips1iaa5c8w30dki7rx1hp-nvidia-container-toolkit-1.20.2 \
  /nix/store/1yzgiz21388f6bq1ywj1298fwhqj4xpc-udocker-1.3.17-dist \
  /nix/store/xn2b9iz4hkcqa58ciwc0sjm77n152im2-singularity-ce-4.6.0 \
  /nix/store/8fdxshaw7q8x8yv845aam6903ry6cjm7-apptainer-1.5.5 \
  /nix/store/cp59llv88y69c3arsqfvcy7l3qaband2-apptainer-1.5.5 \
  /nix/store/kmppag7s61b3ypppf5bc00yjsb8z6nwp-nvidia-docker \
  /nix/store/z9hn064z04y65bdh6fnszzj4yhlymg3w-nvidia-container-toolkit-1.20.2-tools \
  /nix/store/s5ppn1kmnxf72v2xprxbx700pj4rb4m0-singularity-ce-4.6.0 \
  /nix/store/1b6z1rdjf59fkqzc1az79b3jxyx8qbn7-udocker-1.3.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/595q05r36q9233inhqds9hac521dfb82-apptainer-1.5.5 \
  /nix/store/l1z7ggnkf9prr7wkp35bzn4v32kyywv0-udocker-1.3.17 \
  /nix/store/4r8mnz42paalb7cjfi04kbvaalxx3rnk-singularity-ce-4.6.0 \
  /nix/store/2qxryfy2hd39fl4hfm7kcjnkpkry1sp2-singularity-ce-4.6.0 \
  /nix/store/g8y9awirxsrfxaq6wns5lf7fs974vn2n-nvidia-container-toolkit-1.20.2 \
  /nix/store/vhs6jd8zjjiyzm02hik9nr612s4wvz75-apptainer-1.5.5 \
  /nix/store/7v08c3f4a6sj756wrr363nar8wn50ipi-nvidia-container-toolkit-1.20.2-tools \
  /nix/store/v78hs8kpv69kx3kdflp9nx244pcz4b99-nvidia-docker \
  /nix/store/g6lrai044wvhqkkasxxclrdx689s3aha-udocker-1.3.17-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- nvidia-container-toolkit (nvidiaCtkPackages.nvidia-container-toolkit-docker)
- nvidia-docker (nvidiaCtkPackages.nvidia-docker)
- singularity
- singularity-overriden-nixos
- apptainer-overriden-nixos
- apptainer
- udocker

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- nvidia-container-toolkit (nvidiaCtkPackages.nvidia-container-toolkit-docker)
- nvidia-docker (nvidiaCtkPackages.nvidia-docker)
- singularity
- singularity-overriden-nixos
- apptainer
- apptainer-overriden-nixos
- udocker
