From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.serializable: 1.7.0 -> 1.8.3
Date: Fri, 27 Nov 2026 04:56:34 +0000
Message-ID: <593742.c7210219053@nixpkgs.nixlore.dev>
In-Reply-To: <593742@nixpkgs.nixlore.dev>
References: <593742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593742#issuecomment-7210219053
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593742`
Commit: [`aa4a413e0d1f79e02a4fb0ba11398214ac428db4`](https://github.com/NixOS/nixpkgs/commit/aa4a413e0d1f79e02a4fb0ba11398214ac428db4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa4a413e0d1f79e02a4fb0ba11398214ac428db4..pull/593742/head))
Merge: [`0372b225782d50d052a303b21f47a8ac35725f48`](https://github.com/NixOS/nixpkgs/commit/0372b225782d50d052a303b21f47a8ac35725f48)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45941803724/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pw55llprvabbr0r927nkyvzlibhgpxni-python3.13-serializable-1.8.3 \
  /nix/store/li7n1fglb1zp0pjl4xv88ygwq52plw7v-python3.14-serializable-1.8.3-dist \
  /nix/store/902h58ynd002r6vd3lnrzhka7ijksvc5-python3.14-serializable-1.8.3 \
  /nix/store/svvrzw9sf0dp39a66q7ww9vq50x9czii-python3.13-serializable-1.8.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p9nmv9b5mkl9bnaqn3fng538xpi44i5x-python3.13-serializable-1.8.3-dist \
  /nix/store/0kf83wrcb8wa6yz4pyydl0a2scin2faw-python3.13-serializable-1.8.3 \
  /nix/store/rm3gwa9qsffc7q01pzw13d5njg7gs5vy-python3.14-serializable-1.8.3 \
  /nix/store/zqa0420l6a7c5krmspb9dxli3jj2688d-python3.14-serializable-1.8.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/winl3dbabl9972azrqrkxnhxymmjdpap-python3.13-serializable-1.8.3-dist \
  /nix/store/iab0f8j9jh1i81ljfxawkz05ynppn823-python3.14-serializable-1.8.3 \
  /nix/store/icmqkyy24phnfwy2hpm9nanf4wa3523p-python3.14-serializable-1.8.3-dist \
  /nix/store/d2kyg5xpvxvgpfgcr2q2m59s31sqrkh7-python3.13-serializable-1.8.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.serializable
- python313Packages.serializable

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.serializable
- python313Packages.serializable

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.serializable
- python314Packages.serializable
