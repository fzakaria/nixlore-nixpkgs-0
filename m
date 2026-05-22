From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.23.5 -> 0.23.7
Date: Fri, 22 May 2026 17:28:32 +0000
Message-ID: <521232.c4521180260@nixpkgs.nixlore.dev>
In-Reply-To: <521232@nixpkgs.nixlore.dev>
References: <521232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521232#issuecomment-4521180260
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521232`
Commit: [`b3b4645f0cf7c11755bacb7698ad283db7dd3210`](https://github.com/NixOS/nixpkgs/commit/b3b4645f0cf7c11755bacb7698ad283db7dd3210) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3b4645f0cf7c11755bacb7698ad283db7dd3210..pull/521232/head))
Merge: [`b22e1cc1f240121a567b9add1e66b88e44dbf512`](https://github.com/NixOS/nixpkgs/commit/b22e1cc1f240121a567b9add1e66b88e44dbf512)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26301840269

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521232-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9jsq98iz231bzgjklk8l19lbbj8v9mqr-python3.13-xonsh-0.23.7 \
  /nix/store/47kjgv299y0k0lhghy6anmapgc774sfb-python3.13-xonsh-0.23.7-dist \
  /nix/store/7dssbga07kkfcysnj0rny5wl1c98z4iy-python3.14-xonsh-0.23.7 \
  /nix/store/9370mg8wj1kgp8wanzmcvz4kiv2617db-python3.14-xonsh-0.23.7-dist \
  /nix/store/0dnhgpmqy39brwjb92sfmwdsnb1ggw79-xonsh-0.23.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521232-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6pwhvflp9ci2k1h2lf9y9chg5m70wrvz-python3.13-xonsh-0.23.7 \
  /nix/store/k02kzanpn57721xp0rfdz2lbf4cx4fgp-python3.13-xonsh-0.23.7-dist \
  /nix/store/56bdf927js4alwwiwzw5spd5m3828fww-python3.14-xonsh-0.23.7 \
  /nix/store/1g54im851hhqza77fvdd09ml2c4nnakp-python3.14-xonsh-0.23.7-dist \
  /nix/store/1kl3gxpdnyl587i9imv4rfqr7rs1axmh-xonsh-0.23.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521232-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/affhg9351vyz2la9jm5hrn1hx80kj6hi-python3.13-xonsh-0.23.7 \
  /nix/store/vkyzppin3fnzzi5567j3h7082mdk5kzj-python3.13-xonsh-0.23.7-dist \
  /nix/store/d6pk8pm6dpljzhh4xyjh6smg7f3fjrhw-python3.14-xonsh-0.23.7 \
  /nix/store/rjlfjh9avanl9pw2b76r1sv1xy0q0whw-python3.14-xonsh-0.23.7-dist \
  /nix/store/hacqnnyc5j941013avx6bpv97aqkvdzs-xonsh-0.23.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521232-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zgmy31gmw7f0gl3305qsxi62wlg6n8vp-python3.13-xonsh-0.23.7 \
  /nix/store/zbii6jrfbgri27axw8iymbx7pz6i4whi-python3.13-xonsh-0.23.7-dist \
  /nix/store/wykp943ij1qwxgi8zy2byc7rvvz0rn9b-python3.14-xonsh-0.23.7 \
  /nix/store/a9l07lm9n2ryz2qashpcv7yiw7s0nyqv-python3.14-xonsh-0.23.7-dist \
  /nix/store/yh7p2lazlgnlngjhgd0psfkb6s6dma5c-xonsh-0.23.7
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh
