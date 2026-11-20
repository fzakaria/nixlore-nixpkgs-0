From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-dbbackup: 5.4.0 -> 5.4.1
Date: Fri, 20 Nov 2026 20:58:16 +0000
Message-ID: <590907.c7050456673@nixpkgs.nixlore.dev>
In-Reply-To: <590907@nixpkgs.nixlore.dev>
References: <590907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590907#issuecomment-7050456673
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590907`
Commit: [`6877e3d99ebe464c85ce58c64564a6496425a7a5`](https://github.com/NixOS/nixpkgs/commit/6877e3d99ebe464c85ce58c64564a6496425a7a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6877e3d99ebe464c85ce58c64564a6496425a7a5..pull/590907/head))
Merge: [`347b1e43f09c74af7eed2a3128c9a46ebb764311`](https://github.com/NixOS/nixpkgs/commit/347b1e43f09c74af7eed2a3128c9a46ebb764311)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44811586805/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bw51sppgvny0z7xgi3kxn0zs75k83l13-python3.13-django-dbbackup-5.4.1-dist \
  /nix/store/nzivh0bn8qls5ag9kcmhfsj9zi1lyc3y-inventree-1.7.2-dist \
  /nix/store/0b3mz2x0adxk56vl0di960r9ic51692p-python3.14-django-dbbackup-5.4.1 \
  /nix/store/lc0fdxnq1cp6978mzz6ixp05wg67l4si-python3.13-django-dbbackup-5.4.1 \
  /nix/store/hz8g64sv9kfbc2c427sxhpjvd8ik975k-inventree-1.7.2 \
  /nix/store/bkgqrsan3w6s2p66z8vycl2zvxfl7mb0-python3.14-django-dbbackup-5.4.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7djviza0y8nl3w9nx0p8w00vngm1nd2h-python3.14-django-dbbackup-5.4.1-dist \
  /nix/store/sr31k8fx5wy20j7rybqi12x056ywv561-python3.14-django-dbbackup-5.4.1 \
  /nix/store/avah2yzp7wdwfym3arh1w5gynl1k9j2x-inventree-1.7.2-dist \
  /nix/store/0gdhwx4ii2y6l15ap5aj2xvhhp33z5lv-inventree-1.7.2 \
  /nix/store/srnllrw5k4ngc9cvn34i8zrnnwkqp3jw-python3.13-django-dbbackup-5.4.1 \
  /nix/store/pijq0amfsbs3a8vjd4ziz7r21d2frlc9-python3.13-django-dbbackup-5.4.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6l2v4c05xhfvp4gsbqzg1d295pagwmbp-python3.13-django-dbbackup-5.4.1-dist \
  /nix/store/d0nbl2dvh7lp3kmc7qhj3j5bpya9i6ja-python3.14-django-dbbackup-5.4.1 \
  /nix/store/lz7h14d31hkj9yaij2f4bd76y6ykd57a-python3.13-django-dbbackup-5.4.1 \
  /nix/store/x9id2a17phkn0xayq9dzwv7ycz3g7qmf-python3.14-django-dbbackup-5.4.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.django-dbbackup
- python313Packages.django-dbbackup
- inventree

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.django-dbbackup
- python313Packages.django-dbbackup
- inventree

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-dbbackup
- python314Packages.django-dbbackup
