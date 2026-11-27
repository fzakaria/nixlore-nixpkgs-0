From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-toolbox: 4.3.1 -> 4.4.0
Date: Fri, 27 Nov 2026 05:21:26 +0000
Message-ID: <593576.c7210566245@nixpkgs.nixlore.dev>
In-Reply-To: <593576@nixpkgs.nixlore.dev>
References: <593576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593576#issuecomment-7210566245
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593576`
Commit: [`d4d764f5adc8ecec7bac9f26d1a736b63e465a39`](https://github.com/NixOS/nixpkgs/commit/d4d764f5adc8ecec7bac9f26d1a736b63e465a39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4d764f5adc8ecec7bac9f26d1a736b63e465a39..pull/593576/head))
Merge: [`6a0ab59c93d60c4d6ddfe039ff35fd13d9a6889d`](https://github.com/NixOS/nixpkgs/commit/6a0ab59c93d60c4d6ddfe039ff35fd13d9a6889d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45944583520/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y4a422v3vh9mn52fnsi37myw96ihkp00-python3.14-sphinx-toolbox-4.4.0-dist \
  /nix/store/p7pil5394whiamz84gq732qpbnn0924k-python3.13-sphinx-toolbox-4.4.0 \
  /nix/store/mg5f4ywkyz6ryn9px834yg9g47agz8ay-python3.13-sphinx-toolbox-4.4.0-dist \
  /nix/store/ciwjis299bz8abx7mph9x6j0bxqc2pxx-python3.14-sphinx-toolbox-4.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5vfgkni265y4jlhcl8l198bl8swnjlw3-python3.13-sphinx-toolbox-4.4.0 \
  /nix/store/kxan9z53x2lnn1ha1spg5zn0l8wf57rv-python3.13-sphinx-toolbox-4.4.0-dist \
  /nix/store/vmin0wx49f9r6xc4ki90rdv2p5cc42x1-python3.14-sphinx-toolbox-4.4.0 \
  /nix/store/cxd9s2qqdwqb7w0iba14nwccmiyz8imn-python3.14-sphinx-toolbox-4.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jrsjk143pgrv00n6dr0g4halb85rvcgn-python3.14-sphinx-toolbox-4.4.0-dist \
  /nix/store/s5a6c23d2pldf26lrsrhrdzry5h76mi3-python3.13-sphinx-toolbox-4.4.0-dist \
  /nix/store/gpb9z816pdim6bvi3h51fw5nv1wvx6b0-python3.13-sphinx-toolbox-4.4.0 \
  /nix/store/ypyvs6idhiy4i2mq7q5csfg9mjysj3nx-python3.14-sphinx-toolbox-4.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox
