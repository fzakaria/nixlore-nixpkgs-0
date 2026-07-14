From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3packages/django-rest-knox: init at 5.1.0
Date: Tue, 14 Jul 2026 10:32:30 +0000
Message-ID: <541733.c4968196215@nixpkgs.nixlore.dev>
In-Reply-To: <541733@nixpkgs.nixlore.dev>
References: <541733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541733#issuecomment-4968196215
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 541733`
Commit: [`576d2f83a5995959988834723d07f761757c615a`](https://github.com/NixOS/nixpkgs/commit/576d2f83a5995959988834723d07f761757c615a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/576d2f83a5995959988834723d07f761757c615a..pull/541733/head))
Merge: [`8d262faa658795055a0f1306fc1dba2a7ef4b290`](https://github.com/NixOS/nixpkgs/commit/8d262faa658795055a0f1306fc1dba2a7ef4b290)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29325511863/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fqwprgw2j4j083fppbk5pnbbk1fgb8zj-python3.13-django-rest-knox-5.1.0 \
  /nix/store/r6c1crj18rbqzj42xc6vdsranycw29pr-python3.14-django-rest-knox-5.1.0-dist \
  /nix/store/ykfq4s8fxpr77qz6rs05wy3cdgmr3hz9-python3.13-django-rest-knox-5.1.0-dist \
  /nix/store/banfdhcbnnhw9walay5nl248bqn6bsgb-python3.14-django-rest-knox-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bvsbs13y72xrs1acjhbwgcdn9x61s232-python3.14-django-rest-knox-5.1.0 \
  /nix/store/8d1zi5nl8fg7wpca47rkvhapbd12j7zl-python3.13-django-rest-knox-5.1.0-dist \
  /nix/store/hwl2z1j7bf86qk946nq4amp9dbvfkn1w-python3.14-django-rest-knox-5.1.0-dist \
  /nix/store/yqrs2x1ns6d16jkz1f5algfcxrbg6yc1-python3.13-django-rest-knox-5.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bgb06aqxyglzcar4fcryfm8a3jd4mcbi-python3.13-django-rest-knox-5.1.0 \
  /nix/store/kpc02xfpy07qxw1k187lg1igaglvy29x-python3.13-django-rest-knox-5.1.0-dist \
  /nix/store/2nvnkb0y9rbzimcb1vdq2x68dys169vz-python3.14-django-rest-knox-5.1.0-dist \
  /nix/store/42qrivlg1vakyh1j48165lsix9nrk3cq-python3.14-django-rest-knox-5.1.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.django-rest-knox
- python314Packages.django-rest-knox

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.django-rest-knox
- python314Packages.django-rest-knox

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.django-rest-knox
- python314Packages.django-rest-knox
