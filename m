From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.r2pipe: 1.9.8 -> 2.1.0
Date: Sat, 31 Oct 2026 10:53:38 +0000
Message-ID: <498398.c6542463094@nixpkgs.nixlore.dev>
In-Reply-To: <498398@nixpkgs.nixlore.dev>
References: <498398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498398#issuecomment-6542463094
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 498398`
Commit: [`fcade1c4b992e2d4b8d8a72ba577e23d7f1ad6a5`](https://github.com/NixOS/nixpkgs/commit/fcade1c4b992e2d4b8d8a72ba577e23d7f1ad6a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fcade1c4b992e2d4b8d8a72ba577e23d7f1ad6a5..pull/498398/head))
Merge: [`1d1e4a8920471254b9bb2c6b6803e966ffbd0139`](https://github.com/NixOS/nixpkgs/commit/1d1e4a8920471254b9bb2c6b6803e966ffbd0139)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41190601038/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xy08pz9wyi160d4pd6k96w8y7hgylygk-python3.14-r2pipe-2.1.0 \
  /nix/store/v8dph4wd4imaifvsnzl558gvaf5k7i57-python3.13-r2pipe-2.1.0-dist \
  /nix/store/1gx0pzcyh49pqn4xk85v9iipy9jk7sa1-apkleaks-2.6.3 \
  /nix/store/imwbdppanm26mfc91bfhzwvxascymq62-python3.13-r2pipe-2.1.0 \
  /nix/store/sp7haz7y76j7j6zhfj05amvvzzz3i1sr-jadx-1.5.6 \
  /nix/store/ib6xsnzqabl6isvhmi8xxz5jx30a93q6-quark-engine-25.6.1 \
  /nix/store/bh3vaj13nvrv1s976wplfdm2a276i4gw-python3.14-r2pipe-2.1.0-dist \
  /nix/store/zlp4wrfsjmixgx29mx7imrfgdl5cwya2-apkleaks-2.6.3-dist \
  /nix/store/aprh65skvdx09smf2pkdb5k9kj0ib3al-quark-engine-25.6.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/walf7nzn8bx34bm0sd16g5365q4zv8hk-jadx-1.5.6 \
  /nix/store/07c2llhj4zdbphwfkvadjjhpzl2qhvxk-python3.14-r2pipe-2.1.0 \
  /nix/store/51xpvpcsfp0prsm9mm70p46df1783vbx-apkleaks-2.6.3 \
  /nix/store/hjv8z4927nvp9985vrhi3c3qqayi0zk9-apkleaks-2.6.3-dist \
  /nix/store/253667rv5ms5sz875qz0v8rldfg0m8di-quark-engine-25.6.1 \
  /nix/store/mym41dcysib1yxhrwcac6i3q2jirym7y-python3.13-r2pipe-2.1.0 \
  /nix/store/f5xwkn46pd7rbnd8f07j5par1mib5iz3-python3.14-r2pipe-2.1.0-dist \
  /nix/store/jkk3j80mzzf34n4hdimd63kf1gwjbm3y-quark-engine-25.6.1-dist \
  /nix/store/h3q8saw43z3vzgk3by9sw5aljdm6hdq1-python3.13-r2pipe-2.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y86c2063d0mrmdql69jqxfrrvxp8zwwv-python3.14-r2pipe-2.1.0 \
  /nix/store/cck5gxip48lpbs55c9kdgvy2a8d87x5r-quark-engine-25.6.1 \
  /nix/store/0hksbxixzivjvlc5mw77a0082vj0yjj7-python3.13-r2pipe-2.1.0-dist \
  /nix/store/akkacfx85yn27sb2cj0r0kk44qlyx54c-python3.13-r2pipe-2.1.0 \
  /nix/store/a6dhly7z0rnjwiqikdb49imihknxgmx9-python3.14-r2pipe-2.1.0-dist \
  /nix/store/8654xapv1lfrhhsnxvxmyn4yg5qxqrgx-quark-engine-25.6.1-dist
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- diffoscope

  :x: 1 package failed to build:

- mobsf

  :white_check_mark: 5 packages built:

- jadx
- apkleaks
- python314Packages.r2pipe
- quark-engine
- python313Packages.r2pipe

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- diffoscope

  :x: 1 package failed to build:

- mobsf

  :white_check_mark: 5 packages built:

- jadx
- python313Packages.r2pipe
- python314Packages.r2pipe
- quark-engine
- apkleaks

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- apkleaks
- diffoscope
- jadx

  :white_check_mark: 3 packages built:

- python313Packages.r2pipe
- python314Packages.r2pipe
- quark-engine
