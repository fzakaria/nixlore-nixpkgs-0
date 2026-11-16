From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-simple-captcha: 0.7.0 -> 0.8.0
Date: Mon, 16 Nov 2026 23:21:29 +0000
Message-ID: <588806.c6932384968@nixpkgs.nixlore.dev>
In-Reply-To: <588806@nixpkgs.nixlore.dev>
References: <588806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588806#issuecomment-6932384968
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588806`
Commit: [`5f42ee91ba58107a101dafd49e4d7eacd80a47f2`](https://github.com/NixOS/nixpkgs/commit/5f42ee91ba58107a101dafd49e4d7eacd80a47f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f42ee91ba58107a101dafd49e4d7eacd80a47f2..pull/588806/head))
Merge: [`fa8d7068e2f919eb31d9bfae3f5166232470c3d2`](https://github.com/NixOS/nixpkgs/commit/fa8d7068e2f919eb31d9bfae3f5166232470c3d2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43977415772/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n43mnicn0rxvi15l183lb11q0hka2wxa-python3.14-django-simple-captcha-0.8.0 \
  /nix/store/xmn33czyq9n2cqsa9kqglmyhflw7nsyy-python3.14-django-simple-captcha-0.8.0-dist \
  /nix/store/g84j0g4s5v5vg6pac6118kya9a9zqc9i-python3.13-django-simple-captcha-0.8.0 \
  /nix/store/6hs168ybczk1cwsl1r7fnfqcbpq4ii2d-python3.13-django-simple-captcha-0.8.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/47jh37j28lpbpj6ldc6alhnrslvy6ibs-python3.13-django-simple-captcha-0.8.0 \
  /nix/store/hrpaq6jmna0mwmxk221j65g79cy05zgk-python3.14-django-simple-captcha-0.8.0-dist \
  /nix/store/4mxjndvq9ysz9icqq0cfy60vc4cvavic-python3.14-django-simple-captcha-0.8.0 \
  /nix/store/qnkvlnbn43qg4hnr0ifj9gyh7h19y8m5-python3.13-django-simple-captcha-0.8.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8vh66c7n4pwm16s3kjwxjq6079v6jv3-python3.14-django-simple-captcha-0.8.0-dist \
  /nix/store/8cr785m7x4c7hpjmb4jkkgzl2y880wgn-python3.14-django-simple-captcha-0.8.0 \
  /nix/store/br0v8756sfnmhw7jl3mcy2r0c1lczhw8-python3.13-django-simple-captcha-0.8.0 \
  /nix/store/nnhhdrxxa9y9g78mz3hkdl769s29ma59-python3.13-django-simple-captcha-0.8.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.django-simple-captcha
- python313Packages.django-simple-captcha

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.django-simple-captcha
- python314Packages.django-simple-captcha

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-simple-captcha
- python314Packages.django-simple-captcha
