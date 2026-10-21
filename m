From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbuffer: 20260926 -> 20261024
Date: Wed, 21 Oct 2026 01:28:46 +0000
Message-ID: <571680.c6305744324@nixpkgs.nixlore.dev>
In-Reply-To: <571680@nixpkgs.nixlore.dev>
References: <571680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571680#issuecomment-6305744324
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571680`
Commit: [`d981905e25b02d78b754c2b8606da348fc449a9c`](https://github.com/NixOS/nixpkgs/commit/d981905e25b02d78b754c2b8606da348fc449a9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d981905e25b02d78b754c2b8606da348fc449a9c..pull/571680/head))
Merge: [`9c78081b04db2ef3810a1f92ec5c6f6af191efb6`](https://github.com/NixOS/nixpkgs/commit/9c78081b04db2ef3810a1f92ec5c6f6af191efb6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39525792674/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3zsh08v1r92xngq35bq21a2wkxqhmzra-sanoid-2.3.0 \
  /nix/store/29r0g6877q8cn5mx7cabpgbnfr2055k5-mbuffer-20260929-man \
  /nix/store/jqsrk67y7zfj1bp6w2jy18rh2nnxrpnc-btrbk-0.32.7 \
  /nix/store/wn277cag31lwwppsdl73w92fq00wqipb-mbuffer-20260929 \
  /nix/store/bwcma7hg2w3zgvfbmjn0wanm8fq0fy48-test-mbuffer
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y129fjww0y9vzr779c84q270lx0mvnj8-sanoid-2.3.0 \
  /nix/store/mlr10kz6lfkr8n10czh6li4s8wjf3hfs-mbuffer-20260929-man \
  /nix/store/pkh5ysw3krzg2p37ramnvhx8xwfyh94f-mbuffer-20260929 \
  /nix/store/vhxy4f1y5vk2w9amr0ki91v8zqbhpcp8-btrbk-0.32.7 \
  /nix/store/8hcwng3pc8s0ym9iyszr6pv0qp9n0qh0-test-mbuffer
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- mbuffer
- tests.cross.mbuffer
- btrbk
- sanoid

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- mbuffer
- tests.cross.mbuffer
- sanoid
- btrbk

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mbuffer
