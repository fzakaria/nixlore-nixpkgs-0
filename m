From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nsz: 4.6.1 -> 5.0.0
Date: Fri, 23 Oct 2026 14:36:33 +0000
Message-ID: <548627.c6367405159@nixpkgs.nixlore.dev>
In-Reply-To: <548627@nixpkgs.nixlore.dev>
References: <548627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548627#issuecomment-6367405159
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 548627`
Commit: [`858ed4563bd27571b53ee5464d47300153f814d1`](https://github.com/NixOS/nixpkgs/commit/858ed4563bd27571b53ee5464d47300153f814d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/858ed4563bd27571b53ee5464d47300153f814d1..pull/548627/head))
Merge: [`59bdd5cfcee024239694d6ffd187600da4adcbf3`](https://github.com/NixOS/nixpkgs/commit/59bdd5cfcee024239694d6ffd187600da4adcbf3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39967540682/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yzh4qvgkniwrha4qbsvj2jpwrldc1z54-python3.14-nsz-5.0.0 \
  /nix/store/brh4pkah1dkc4dxpfp3jzlcx9r7acim4-python3.13-nsz-5.0.0 \
  /nix/store/3rlxqn2ycmmq78c49jy9qx86y6pg8c3g-python3.13-nsz-5.0.0-dist \
  /nix/store/468k0jdk99qv51j9wvwi96911pzigrss-python3.14-nsz-5.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v5a01iy15ikrg94ry639xf3py91smdq7-python3.14-nsz-5.0.0-dist \
  /nix/store/al93jzs28kyvni9ijs6pszzbjp2dw6c4-python3.13-nsz-5.0.0 \
  /nix/store/iw60ganq24iiiwn73nk81y213lcsx6pi-python3.14-nsz-5.0.0 \
  /nix/store/qhwj66ckcziq33a42f7hr6cnrzbr5mbn-python3.13-nsz-5.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xw8l9bcawfnvn2nnmq0hv63ny7zkgfab-python3.14-nsz-5.0.0-dist \
  /nix/store/avdkl1sjc6xd69x05ykilcav1f2ybswg-python3.13-nsz-5.0.0-dist \
  /nix/store/aix0h7dax2p705c4gqc61mqn3jbgwni1-python3.13-nsz-5.0.0 \
  /nix/store/qjawkm69v6rp0jqcynigz5dzmbvs4vgj-python3.14-nsz-5.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nsz (python314Packages.nsz)
- python313Packages.nsz

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.nsz
- nsz (python314Packages.nsz)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- nsz (python314Packages.nsz)
- python313Packages.nsz
