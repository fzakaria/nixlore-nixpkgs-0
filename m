From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aio-wattwaechter: 1.1.0 -> 1.2.0
Date: Thu, 22 Oct 2026 05:33:12 +0000
Message-ID: <572960.c6333551066@nixpkgs.nixlore.dev>
In-Reply-To: <572960@nixpkgs.nixlore.dev>
References: <572960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572960#issuecomment-6333551066
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572960`
Commit: [`eff1da467434ae5408a91a0c8764af85d14fbc9e`](https://github.com/NixOS/nixpkgs/commit/eff1da467434ae5408a91a0c8764af85d14fbc9e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eff1da467434ae5408a91a0c8764af85d14fbc9e..pull/572960/head))
Merge: [`9e0005dd013b17eb0ad0d46c35b39a20be48054f`](https://github.com/NixOS/nixpkgs/commit/9e0005dd013b17eb0ad0d46c35b39a20be48054f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39443949311/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bq2mxvysnw3qsshsgak2sd88day8zv0b-python3.13-aio-wattwaechter-1.2.0-dist \
  /nix/store/n4hh144zsv0cnm330xlyjjifi8zarfmz-python3.14-aio-wattwaechter-1.2.0 \
  /nix/store/wiclnjxyd4dp8lgqz35v4jg6s82k11b7-python3.13-aio-wattwaechter-1.2.0 \
  /nix/store/p98mdibclwbxj01mwkcnlj58ziknxyb3-python3.14-aio-wattwaechter-1.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nwm7k4g7bnfrnz1szi5iwvaj8lq4v4sj-python3.13-aio-wattwaechter-1.2.0 \
  /nix/store/pk4yy6a6gnri9gplzi7kqcj33pni1bhv-python3.14-aio-wattwaechter-1.2.0-dist \
  /nix/store/zvfh08ah0pvr1czpvsbg4q9ch0vrmcb7-python3.13-aio-wattwaechter-1.2.0-dist \
  /nix/store/5ba1dax1w4dayy2gr72kb5qgkh6jmn2g-python3.14-aio-wattwaechter-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z71wmz3nwvmg6bg94ww9m14sqk69l3g1-python3.13-aio-wattwaechter-1.2.0-dist \
  /nix/store/q70s8y6hb1ap17j96glf8wyvmpgss9pk-python3.14-aio-wattwaechter-1.2.0-dist \
  /nix/store/nvn47532m19xg9jgdxk3f6hvxv8yma0q-python3.14-aio-wattwaechter-1.2.0 \
  /nix/store/zyy85m2q7z9fyax0pchbq7xw5hpmimwv-python3.13-aio-wattwaechter-1.2.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.wattwaechter

  :white_check_mark: 2 packages built:

- python314Packages.aio-wattwaechter
- python313Packages.aio-wattwaechter

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.wattwaechter

  :white_check_mark: 2 packages built:

- python313Packages.aio-wattwaechter
- python314Packages.aio-wattwaechter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.aio-wattwaechter
- python314Packages.aio-wattwaechter
