From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nethsm: 2.1.1 -> 3.0.0, add panicgh as maintainer
Date: Mon, 07 Sep 2026 14:29:42 +0000
Message-ID: <559476.c5572107595@nixpkgs.nixlore.dev>
In-Reply-To: <559476@nixpkgs.nixlore.dev>
References: <559476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559476#issuecomment-5572107595
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 559476`
Commit: [`6abeeda53beffc052ed71672bf2b4b9251bafda9`](https://github.com/NixOS/nixpkgs/commit/6abeeda53beffc052ed71672bf2b4b9251bafda9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6abeeda53beffc052ed71672bf2b4b9251bafda9..pull/559476/head))
Merge: [`24c74b406f51ee19dfa35c8be8a5c554cfd848b6`](https://github.com/NixOS/nixpkgs/commit/24c74b406f51ee19dfa35c8be8a5c554cfd848b6)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/34132511585/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/b9d8hnrs1kmqhwipvrxbhkxg6zglyfjx-python3.14-pynitrokey-0.12.3-dist \
  /nix/store/9ykifm9m5sh35y5s1vc07xj8qbxkjf6y-python3.13-nethsm-3.0.0 \
  /nix/store/apkimi31b51igkxlh0b8qhqaaj5jwl05-python3.13-pynitrokey-0.12.3 \
  /nix/store/ssgzx77gf48n1mb1l7mj2bh00p01drhs-python3.13-nethsm-3.0.0-dist \
  /nix/store/87hl5df116g1p5pgw8bz7drm46ksfnch-python3.13-pynitrokey-0.12.3-dist \
  /nix/store/zrv0agyc9jim34wf5cikn58s7bn8g1as-python3.14-pynitrokey-0.12.3 \
  /nix/store/i4nqz35z886xkjh1357g1kqnmv0hw573-python3.14-nethsm-3.0.0 \
  /nix/store/klfsa8ag21xw51y7g4vw9h6rw4pyx5mh-python3.14-nethsm-3.0.0-dist \
  /nix/store/xc6c19pw81mklpdy45xyhcl1jsym14lf-python3.14-pynitrokey-0.12.3 \
  /nix/store/d0yq3p70jli8zrr7d1385g0v4by5l61z-python3.14-pynitrokey-0.12.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/f09c02pmrqr9xx3vqlz1gmxwjq7ql8hj-python3.13-pynitrokey-0.12.3-dist \
  /nix/store/brnzzrl1rdj3la2xbiyvim2wcxbc5z00-python3.14-pynitrokey-0.12.3 \
  /nix/store/jilv3mcrl8gcfck5vc5rijxkd3v3j9r0-python3.14-pynitrokey-0.12.3 \
  /nix/store/394y1m68972gc82w3sgb0yias59z5vh9-python3.14-pynitrokey-0.12.3-dist \
  /nix/store/g0xv25yfp39134gxvdq5d36ma5j14ln8-python3.14-nethsm-3.0.0-dist \
  /nix/store/00zvfqn3h3aikjbpbvadbkbfbwg2qlsh-python3.13-nethsm-3.0.0 \
  /nix/store/1v8zq5hglvw579fgvyf36ygqj8pvkpbx-python3.14-nethsm-3.0.0 \
  /nix/store/pcpfdi0z47wkv82ngyczlpri3bzci4ky-python3.13-pynitrokey-0.12.3 \
  /nix/store/dbp22rda65yzsc0qwrkxc0vymkxfasxq-python3.14-pynitrokey-0.12.3-dist \
  /nix/store/flabvzmfi37xsg4l0sgaz8bpbasr4cf3-python3.13-nethsm-3.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/kyjs6w8n32psb3b70xxdkq6i84yz5wg9-python3.14-pynitrokey-0.12.3-dist \
  /nix/store/xgn6w82yvgn71z7pn0yccl43nz6n4zms-python3.13-pynitrokey-0.12.3 \
  /nix/store/bng0y3gy6fsi3a5bjfajr3hvfqd5v2yf-python3.13-nethsm-3.0.0-dist \
  /nix/store/64nf5j8jmrpy17gzm3imbpvi58i82dsq-python3.14-nethsm-3.0.0-dist \
  /nix/store/jcd0mzglxbybgnmy0dz6lprr55rd6fhr-python3.13-pynitrokey-0.12.3-dist \
  /nix/store/6fs3sijyhx9n5g7nmb93znwr8i88hf28-python3.14-pynitrokey-0.12.3 \
  /nix/store/ms9va9r4qiyaldfvg5641jl6bpj29mas-python3.13-nethsm-3.0.0 \
  /nix/store/6g0xz4yz1fw7rvgvbmnw7x8l3lcxqx1z-python3.14-pynitrokey-0.12.3-dist \
  /nix/store/isbpbk7bbylapr0g8fk9jpraclscmf5s-python3.14-nethsm-3.0.0 \
  /nix/store/4sd3rskklnj67ybl5zxn9jz4j0n79jg3-python3.14-pynitrokey-0.12.3
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- pynitrokey
- python313Packages.nethsm
- python313Packages.pynitrokey
- python314Packages.nethsm
- python314Packages.pynitrokey

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- pynitrokey
- python313Packages.nethsm
- python313Packages.pynitrokey
- python314Packages.nethsm
- python314Packages.pynitrokey

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 5 packages built:

- pynitrokey
- python313Packages.nethsm
- python313Packages.pynitrokey
- python314Packages.nethsm
- python314Packages.pynitrokey
