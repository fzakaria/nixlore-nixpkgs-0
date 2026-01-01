From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Thu, 01 Jan 2026 07:21:17 +0000
Message-ID: <432872.c3703362027@nixpkgs.nixlore.dev>
In-Reply-To: <432872@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#issuecomment-3703362027
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432872`
Commit: [`62ce14815bcf2f2955ca2d8c196beb055e5ed5c6`](https://github.com/NixOS/nixpkgs/commit/62ce14815bcf2f2955ca2d8c196beb055e5ed5c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62ce14815bcf2f2955ca2d8c196beb055e5ed5c6..pull/432872/head))
Merge: [`720e2c750dc292a1d1ca33be1dca8ec2ab86bea2`](https://github.com/NixOS/nixpkgs/commit/720e2c750dc292a1d1ca33be1dca8ec2ab86bea2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20634215616

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-432872-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nhmv8v1fkwwya60dlrbh8higfwvh2icy-gamdl-2.8 \
  /nix/store/9v7vrbxm9ff8yrdxa0jrkhpf7da2cxqm-gamdl-2.8-dist \
  /nix/store/7qpsyg9hfzlwgq10lw9xdbzr8r77b16h-python3.12-pymp4-1.4.0-unstable-2023-08-07 \
  /nix/store/99gw1v14x6xkay6mksanxzvgm0nm0nyk-python3.12-pymp4-1.4.0-unstable-2023-08-07-dist \
  /nix/store/r09jn7kcmnzigz90x27hzn84bjhrayaw-python3.12-pywidevine-1.8.0 \
  /nix/store/9p18hsp9d4sx2rjz8wqm04md7sc96xr2-python3.12-pywidevine-1.8.0-dist \
  /nix/store/1ip1lpg7amjz7d2iwv1699d678l4mba6-python3.13-pymp4-1.4.0-unstable-2023-08-07 \
  /nix/store/xxr424vx12h3k2lgki4f8kjqnm65ax3x-python3.13-pymp4-1.4.0-unstable-2023-08-07-dist \
  /nix/store/2asism5rkifwyq9kp2db3xfmmk66r80d-python3.13-pywidevine-1.8.0 \
  /nix/store/wvkx13x20d710a9h6wv6izvl727lxji0-python3.13-pywidevine-1.8.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-432872-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3pqi08q7ffiykvpkhdrbhaxkqjlmi6i9-gamdl-2.8 \
  /nix/store/hx012zd6ibhf37zkfmddlhs8m8hd0hih-gamdl-2.8-dist \
  /nix/store/j4q4pch4l65kmzg8rlcy4rbxdjbz87lk-python3.12-pymp4-1.4.0-unstable-2023-08-07 \
  /nix/store/hv5cjsxaf1d6fskrfnfkbc60iiyzzbld-python3.12-pymp4-1.4.0-unstable-2023-08-07-dist \
  /nix/store/mh3r072h7rjy8lrrmqvpcg567w88b8va-python3.12-pywidevine-1.8.0 \
  /nix/store/zwpwlbfm44x7gljr3ymjw4m6znf86n7r-python3.12-pywidevine-1.8.0-dist \
  /nix/store/rjp613z1f9sk3ggkz3n6p1mw0nd2852l-python3.13-pymp4-1.4.0-unstable-2023-08-07 \
  /nix/store/r307sshs5hln1pwcbpnhssjml54j52yy-python3.13-pymp4-1.4.0-unstable-2023-08-07-dist \
  /nix/store/gqrpgwal6gz6bcm5j8h5kqxrwxw0k0j7-python3.13-pywidevine-1.8.0 \
  /nix/store/nzpz2ialvgiflyiwqcx0796ffl4v9xa8-python3.13-pywidevine-1.8.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-432872-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2av9ccfca264li9fwid7x6bihnff1qq9-gamdl-2.8 \
  /nix/store/lg4jwjxrn6si3l8d8v3a1gvcqzc1hpxk-gamdl-2.8-dist \
  /nix/store/wy7bfvfpc55qgq5gfqqsnsnai6lhp0k2-python3.12-pymp4-1.4.0-unstable-2023-08-07 \
  /nix/store/fwik8impm79js890dj1n9qd3px3nfhc8-python3.12-pymp4-1.4.0-unstable-2023-08-07-dist \
  /nix/store/jlsj6qs4yk3fb5qqvmrns657kcrb403p-python3.12-pywidevine-1.8.0 \
  /nix/store/rm3rwn097mr2xp1z2nrh69qz770ddmsv-python3.12-pywidevine-1.8.0-dist \
  /nix/store/g16zl6vwmi9ml99f5hsm31bgxy8xzdix-python3.13-pymp4-1.4.0-unstable-2023-08-07 \
  /nix/store/v5vf3r8ng6mmfry6v17qz1937q714337-python3.13-pymp4-1.4.0-unstable-2023-08-07-dist \
  /nix/store/x5gmd4c948wh6byagbm89xd8nrm07lwm-python3.13-pywidevine-1.8.0 \
  /nix/store/408x09kgkdghvrc0rnlxqkvs387l2nhm-python3.13-pywidevine-1.8.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-432872-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qxp34l0m8qq48z5vcm422jjqkfxa8mhj-gamdl-2.8 \
  /nix/store/i4giasr1b85afbaxa54z9vxd4pl07yp7-gamdl-2.8-dist \
  /nix/store/lnv4nv5i4bdp231c5c3lvkgvv20v89m2-python3.12-pymp4-1.4.0-unstable-2023-08-07 \
  /nix/store/19cc0xgggxrsk24s3g46pg1zyf124wj4-python3.12-pymp4-1.4.0-unstable-2023-08-07-dist \
  /nix/store/gc9zn7g7045y592ni9zldkal142yq8wg-python3.12-pywidevine-1.8.0 \
  /nix/store/z117crw75danxj4p17bdddpv8hlcvn6b-python3.12-pywidevine-1.8.0-dist \
  /nix/store/6n9gaijm78vyds1cgf6l22h8mp8l8l5f-python3.13-pymp4-1.4.0-unstable-2023-08-07 \
  /nix/store/l090hnizdykn9pkpqidhv87blszfil5i-python3.13-pymp4-1.4.0-unstable-2023-08-07-dist \
  /nix/store/n9iwgjpilmgh8wfpzrgnb4iwdpqkijmk-python3.13-pywidevine-1.8.0 \
  /nix/store/cc3pfbkjvblbqm3pxc36r6ryd5xka000-python3.13-pywidevine-1.8.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- gamdl
- gamdl.dist
- python312Packages.pymp4
- python312Packages.pymp4.dist
- python312Packages.pywidevine
- python312Packages.pywidevine.dist
- python313Packages.pymp4
- python313Packages.pymp4.dist
- python313Packages.pywidevine
- python313Packages.pywidevine.dist

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- gamdl
- gamdl.dist
- python312Packages.pymp4
- python312Packages.pymp4.dist
- python312Packages.pywidevine
- python312Packages.pywidevine.dist
- python313Packages.pymp4
- python313Packages.pymp4.dist
- python313Packages.pywidevine
- python313Packages.pywidevine.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- gamdl
- gamdl.dist
- python312Packages.pymp4
- python312Packages.pymp4.dist
- python312Packages.pywidevine
- python312Packages.pywidevine.dist
- python313Packages.pymp4
- python313Packages.pymp4.dist
- python313Packages.pywidevine
- python313Packages.pywidevine.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- gamdl
- gamdl.dist
- python312Packages.pymp4
- python312Packages.pymp4.dist
- python312Packages.pywidevine
- python312Packages.pywidevine.dist
- python313Packages.pymp4
- python313Packages.pymp4.dist
- python313Packages.pywidevine
- python313Packages.pywidevine.dist
