From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-automl: 2.20.1 -> 2.21.0
Date: Wed, 21 Oct 2026 08:57:14 +0000
Message-ID: <570339.c6312081161@nixpkgs.nixlore.dev>
In-Reply-To: <570339@nixpkgs.nixlore.dev>
References: <570339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570339#issuecomment-6312081161
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570339`
Commit: [`2f8311f602e55ec886bff5ecb1cb73e22ba13106`](https://github.com/NixOS/nixpkgs/commit/2f8311f602e55ec886bff5ecb1cb73e22ba13106) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f8311f602e55ec886bff5ecb1cb73e22ba13106..pull/570339/head))
Merge: [`9e582b52a21277578d077e3e5857e7b20b1865a4`](https://github.com/NixOS/nixpkgs/commit/9e582b52a21277578d077e3e5857e7b20b1865a4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39572603104/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/67fzsadypffya1958jcfvxwns9d9ml6c-python3.14-google-cloud-automl-2.21.0-dist \
  /nix/store/pzdfmwgkswhhz7cpd1amdackndn6cmh8-python3.13-google-cloud-automl-2.21.0 \
  /nix/store/bj53ajvhd8brni9n4b0p3wn5b0v9x4sg-python3.14-google-cloud-automl-2.21.0 \
  /nix/store/lljnqk2hna8c2l9wigdz4wwm7xksjyni-python3.13-google-cloud-automl-2.21.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qk4q2ss1ksw3hma38r94wxzda9cncr0f-python3.13-google-cloud-automl-2.21.0-dist \
  /nix/store/zdzdm69jpk3a0zz6ngn2qwy1vws0fm05-python3.14-google-cloud-automl-2.21.0-dist \
  /nix/store/4xjbp3wp9fihgj914mza1gd719n8cfp8-python3.13-google-cloud-automl-2.21.0 \
  /nix/store/g6ncl3073vri73qjavv4ahcnqfymma11-python3.14-google-cloud-automl-2.21.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cad0s3fdn64hrz0r6h3halfmki3d3xfp-python3.13-google-cloud-automl-2.21.0 \
  /nix/store/gsrn1a0ig8zxrh5ykmhmf0n74czzcxg6-python3.14-google-cloud-automl-2.21.0-dist \
  /nix/store/wxlcfvfhgn0pyyxqwvlvyvgp38jb7bgr-python3.13-google-cloud-automl-2.21.0-dist \
  /nix/store/fg4xsjxyn2hj6gx6x3cbbx3yq62va0fr-python3.14-google-cloud-automl-2.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.google-cloud-automl
- python313Packages.google-cloud-automl

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.google-cloud-automl
- python314Packages.google-cloud-automl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.google-cloud-automl
- python314Packages.google-cloud-automl
