From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jc: 1.26.0 -> 1.26.3
Date: Sat, 31 Oct 2026 20:17:28 +0000
Message-ID: <575810.c6548619922@nixpkgs.nixlore.dev>
In-Reply-To: <575810@nixpkgs.nixlore.dev>
References: <575810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575810#issuecomment-6548619922
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575810`
Commit: [`5cd66385f986495a1a43df43bb57021fa3648925`](https://github.com/NixOS/nixpkgs/commit/5cd66385f986495a1a43df43bb57021fa3648925) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5cd66385f986495a1a43df43bb57021fa3648925..pull/575810/head))
Merge: [`bce46961c933d32414cd172b46add1fb12a8ffaf`](https://github.com/NixOS/nixpkgs/commit/bce46961c933d32414cd172b46add1fb12a8ffaf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41237841001/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2sh27piyr1hqz9681w8b27l633qscsmb-python3.14-pytest-mh-1.0.30 \
  /nix/store/72agk712kk9ssdrmp72syxkkhfgg2f35-python3.14-jc-1.26.2-dist \
  /nix/store/p7nn3rbg677zpjad366sap78rlx1hf8n-python3.13-pytest-mh-1.0.30 \
  /nix/store/da3825pmi79cllakcxxqpn0mp93gldff-python3.13-pytest-mh-1.0.30-dist \
  /nix/store/krhliwy9inzin22l4lappqch68aam04r-python3.13-jc-1.26.2-dist \
  /nix/store/b0wypkyx8fqjiy9728477gw9cdiwzi01-python3.13-jc-1.26.2 \
  /nix/store/1l4rggwcrwvblskxy4rk4fdmlj1rjfis-python3.14-jc-1.26.2 \
  /nix/store/8q3fx7471x73jmnrqwbl8awxmyh93xm0-python3.14-pytest-mh-1.0.30-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v8s0xmbwb2hvvcyq296x5683agl2yhqh-python3.14-jc-1.26.2-dist \
  /nix/store/gm3jnm9alv18k3k8lyiydgdy2wjv0asl-python3.14-pytest-mh-1.0.30-dist \
  /nix/store/3w828rcp98708yzppxx720i4j01s0qiq-python3.13-pytest-mh-1.0.30 \
  /nix/store/9mhkwfd6cadhc937fqnmnvl70xxvyqhx-python3.14-pytest-mh-1.0.30 \
  /nix/store/y7sqmbv4gq1ywz9isd88zdv7fkgn67ha-python3.14-jc-1.26.2 \
  /nix/store/g7z85fncyhmp91gi73azda1gbz03kfmg-python3.13-pytest-mh-1.0.30-dist \
  /nix/store/vbn3i3igmmvnc249xmfgl8cm6930f9y5-python3.13-jc-1.26.2 \
  /nix/store/gknsxg4pyvvg8gcflb216avsw277q3p6-python3.13-jc-1.26.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2gnvihba7fq274d7scfck2n5iljhmlbg-python3.13-pytest-mh-1.0.30-dist \
  /nix/store/mwxnszcws6cj3kxxxydyspc5wd9sa8xm-python3.14-pytest-mh-1.0.30 \
  /nix/store/rfd2j048znxwlg2gp7wagxxwc47hpflf-python3.13-jc-1.26.2 \
  /nix/store/8n66ifg3644dhzxnxw6v1pgqnycjqcnb-python3.14-pytest-mh-1.0.30-dist \
  /nix/store/5sip0kyi0khqqq1ll39z2bg3s5chhqcb-python3.14-jc-1.26.2 \
  /nix/store/skmfy19hjg3zidi1mml5vdnn00k5hgki-python3.13-pytest-mh-1.0.30 \
  /nix/store/69i7j0iyysmf9a1a198026b30b5r0vp2-python3.13-jc-1.26.2-dist \
  /nix/store/ykmh6g9gr1p751y8wnkllmqkdm6f3d9w-python3.14-jc-1.26.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- jc (python314Packages.jc)
- python314Packages.pytest-mh
- python313Packages.pytest-mh
- python313Packages.jc

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- jc (python314Packages.jc)
- python314Packages.pytest-mh
- python313Packages.pytest-mh
- python313Packages.jc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- jc (python314Packages.jc)
- python313Packages.jc
- python313Packages.pytest-mh
- python314Packages.pytest-mh
