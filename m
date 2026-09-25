From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] copr-cli: init at 2.5
Date: Fri, 25 Sep 2026 08:43:49 +0000
Message-ID: <521630.c5829542833@nixpkgs.nixlore.dev>
In-Reply-To: <521630@nixpkgs.nixlore.dev>
References: <521630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521630#issuecomment-5829542833
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521630`
Commit: [`5938f53d05dfd1d1e7c511e26375185c5153c58c`](https://github.com/NixOS/nixpkgs/commit/5938f53d05dfd1d1e7c511e26375185c5153c58c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5938f53d05dfd1d1e7c511e26375185c5153c58c..pull/521630/head))
Merge: [`c526167a5e180cb7ebada1d10643b3f4e7c25622`](https://github.com/NixOS/nixpkgs/commit/c526167a5e180cb7ebada1d10643b3f4e7c25622)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36113627896

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521630-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/jz05qc6lpyqdwvj9qmllq0ys8kvf1vps-copr-cli-2.5 \
  /nix/store/0nipsgsszhl0pyk39rcw1qjqyipmcj3b-copr-cli-2.5-dist \
  /nix/store/5lfah18862qp8msxn2lhfdgihkiws17j-python3.13-copr-2.6 \
  /nix/store/zr2ichjihcm06cqckymi4ia2wxd4186f-python3.13-copr-2.6-dist \
  /nix/store/la4pyy3k7gmnj4gqc7prhimjxbrnax4c-python3.13-koji-1.36.0 \
  /nix/store/286bbq1z3j46jkjd8mn4gwjbvg5dxriy-python3.13-koji-1.36.0-dist \
  /nix/store/q8wyhpjai05vk1pw4cwagl7zcgaqqfz6-python3.14-copr-2.6 \
  /nix/store/vyf68x2i0q03acnl9barsd0zynh04f3s-python3.14-copr-2.6-dist \
  /nix/store/hj7ds4v28g0zsxsd0xvr1221lrfm5qai-python3.14-koji-1.36.0 \
  /nix/store/llqsxaivf1c3crrihxpl7fy9nm262wrg-python3.14-koji-1.36.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521630-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/qj2y97fa7rmr76zsl3q6v84fycyd1aj8-copr-cli-2.5 \
  /nix/store/8sq1wa12h8za0z45z1gf03zp37bs05y4-copr-cli-2.5-dist \
  /nix/store/3xixzcnhb21kbd2vpk7ihan3ix7m894r-python3.13-copr-2.6 \
  /nix/store/pxjid3r0ddz3j7y4768hd2zvkyi2vnv8-python3.13-copr-2.6-dist \
  /nix/store/151vxhik3jf5s534xw6laxqcjbm0zph4-python3.13-koji-1.36.0 \
  /nix/store/9ajfgixbgafzp6r5q4da26l9x1m246ji-python3.13-koji-1.36.0-dist \
  /nix/store/kpn2vz890mmzzpvf8m39ayg9rfva5y08-python3.14-copr-2.6 \
  /nix/store/s7w6sr39m73yhsgvy2c029v8fgcs0ndh-python3.14-copr-2.6-dist \
  /nix/store/7l0spdaqihy4p4vxabfqxsb4ml29wn66-python3.14-koji-1.36.0 \
  /nix/store/53zg0mj8wjd53k4cp04n1fki3jdcxkhg-python3.14-koji-1.36.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521630-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/rkqiqvx9k8hg29r2fb9zmxdskrrx64zz-copr-cli-2.5 \
  /nix/store/y84fx5bbj08ykg5ppydd7rq7i3cncxsg-copr-cli-2.5-dist \
  /nix/store/5g5v7yr5lmj0ggyxg6m2riji7bc4x77j-python3.13-copr-2.6 \
  /nix/store/kw3jqycxncqbzf777gq40w00rh7v2pdl-python3.13-copr-2.6-dist \
  /nix/store/v0g7dky31ap59y6aw4468gykh9hi4lg3-python3.13-koji-1.36.0 \
  /nix/store/pf6vn5l9nqq7vsqqkjxwaihgnn4s77d0-python3.13-koji-1.36.0-dist \
  /nix/store/0nb1a74lz3yjmwjjglk5wbnzzi63amlc-python3.14-copr-2.6 \
  /nix/store/allqgylkvwmyj0856d29h71ib8p20gmz-python3.14-copr-2.6-dist \
  /nix/store/qvsyymjrr75xc330zxmy5r5p0zmdikcr-python3.14-koji-1.36.0 \
  /nix/store/dwpxgavqz5hshbqsxhxhrap7asfz166k-python3.14-koji-1.36.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- copr-cli
- copr-cli.dist
- python313Packages.copr
- python313Packages.copr.dist
- python313Packages.koji
- python313Packages.koji.dist
- python314Packages.copr
- python314Packages.copr.dist
- python314Packages.koji
- python314Packages.koji.dist

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- copr-cli
- copr-cli.dist
- python313Packages.copr
- python313Packages.copr.dist
- python313Packages.koji
- python313Packages.koji.dist
- python314Packages.copr
- python314Packages.copr.dist
- python314Packages.koji
- python314Packages.koji.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- copr-cli
- copr-cli.dist
- python313Packages.copr
- python313Packages.copr.dist
- python313Packages.koji
- python313Packages.koji.dist
- python314Packages.copr
- python314Packages.copr.dist
- python314Packages.koji
- python314Packages.koji.dist
