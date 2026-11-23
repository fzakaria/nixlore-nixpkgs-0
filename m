From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhx: 5.5 -> 5.6; pam_mount: 2.22 -> 2.23
Date: Mon, 23 Nov 2026 02:30:12 +0000
Message-ID: <591941.c7089988344@nixpkgs.nixlore.dev>
In-Reply-To: <591941@nixpkgs.nixlore.dev>
References: <591941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591941#issuecomment-7089988344
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 591941`
Commit: [`a721f7df099ce0fdf92ffa459329fc00a5e25e9f`](https://github.com/NixOS/nixpkgs/commit/a721f7df099ce0fdf92ffa459329fc00a5e25e9f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a721f7df099ce0fdf92ffa459329fc00a5e25e9f..pull/591941/head))
Merge: [`5c1cebb1eb4166db0eb8a874c0d7fa223a69b2c2`](https://github.com/NixOS/nixpkgs/commit/5c1cebb1eb4166db0eb8a874c0d7fa223a69b2c2)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/45100373751/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/xwffgs2lwj79pllinnbhbh2k8lfisxwp-libhx-5.6 \
  /nix/store/3c3ca314my0nnxb0rmhhz4rqq1h092xd-pam_mount-2.23 \
  /nix/store/qdyg9n38zzqkjn17clcgyzd8gmgjbngi-hxtools-20251011
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/5nhw0w557kf945sax7v075g1i2kgwnd1-libhx-5.6 \
  /nix/store/f9vharyv7mlxhvmv0dgwkxn92y6rdms8-hxtools-20251011 \
  /nix/store/jz0apszr9r58aw2d5n7pgw66sfyhx889-pam_mount-2.23
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- hxtools
- libhx
- pam_mount

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- hxtools
- libhx
- pam_mount
