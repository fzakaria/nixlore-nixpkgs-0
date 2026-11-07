From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.generic: 1.1.7 -> 1.1.8
Date: Sat, 07 Nov 2026 07:35:15 +0000
Message-ID: <584213.c6703980408@nixpkgs.nixlore.dev>
In-Reply-To: <584213@nixpkgs.nixlore.dev>
References: <584213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584213#issuecomment-6703980408
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584213`
Commit: [`efba0e7197a836014b0e3623f4be42a9d8b3a1ee`](https://github.com/NixOS/nixpkgs/commit/efba0e7197a836014b0e3623f4be42a9d8b3a1ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/efba0e7197a836014b0e3623f4be42a9d8b3a1ee..pull/584213/head))
Merge: [`b35855f9fb02544c1c68f85ffb688771cd9b7807`](https://github.com/NixOS/nixpkgs/commit/b35855f9fb02544c1c68f85ffb688771cd9b7807)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42351659472/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0g2h3v8yq99zpsh5wcdnfp5bif18qcg8-python3.14-generic-1.1.8 \
  /nix/store/gp9kmzl4z7izj5riwcrczkqx3hjxcmbl-python3.13-generic-1.1.8-dist \
  /nix/store/811kr14nfaiagbfwmc2nwpklzqz09ma8-gaphor-3.3.2-dist \
  /nix/store/7k57g21c5b8s1hb08k9rvxz5xsfgr5bz-python3.13-generic-1.1.8 \
  /nix/store/p3c71q8z8v4vw22ghx52q64ils8893z4-gaphor-3.3.2 \
  /nix/store/sjvfjrqa8dds7732g6jg5sak1ckwl59n-python3.14-generic-1.1.8-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1b7ggaakdby17270w036rx023i1kyrjz-python3.14-generic-1.1.8 \
  /nix/store/993225g0pvbkxj6639zzp439wj93g0nd-gaphor-3.3.2 \
  /nix/store/lg2f8csyqkzxjkqz53wfmln8xiyhyr0g-gaphor-3.3.2-dist \
  /nix/store/s4xddabfdb6licmqqm8fhb6wgxrvfrqa-python3.13-generic-1.1.8 \
  /nix/store/7xjx42df17z22zs24cw8lrs2dwxjwarm-python3.13-generic-1.1.8-dist \
  /nix/store/qz38zw2s2hj73hhd0wi708krzggy6721-python3.14-generic-1.1.8-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m7a8sibhpr6mv9dsglxj9ksfpc72g5ix-python3.13-generic-1.1.8-dist \
  /nix/store/inkyzg13x672bqcm7jxg2adqbd9rdb3p-python3.13-generic-1.1.8 \
  /nix/store/9c9kbhh3z9zgx0xcgp9n16zlv90w17a0-python3.14-generic-1.1.8-dist \
  /nix/store/jcfkzi74dy68kx68pmscgrkrndl3rq38-python3.14-generic-1.1.8
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.generic
- python313Packages.generic
- gaphor

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.generic
- python313Packages.generic
- gaphor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.generic
- python314Packages.generic
