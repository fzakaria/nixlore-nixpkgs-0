From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjabrain-bot: build with full jdk
Date: Sun, 01 Nov 2026 09:13:34 +0000
Message-ID: <581568.c6555966264@nixpkgs.nixlore.dev>
In-Reply-To: <581568@nixpkgs.nixlore.dev>
References: <581568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581568#issuecomment-6555966264
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 581568`
Commit: [`87e039117f3823a6e1f60c1fe79e87c846a01475`](https://github.com/NixOS/nixpkgs/commit/87e039117f3823a6e1f60c1fe79e87c846a01475) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87e039117f3823a6e1f60c1fe79e87c846a01475..pull/581568/head))
Merge: [`28c2c115fea9bf0ae48e32f306a3e4c7d643dceb`](https://github.com/NixOS/nixpkgs/commit/28c2c115fea9bf0ae48e32f306a3e4c7d643dceb)

Triggered by @nyxar77 (153492661)
Logs: https://github.com/nyxar77/nixpkgs-review-gha/actions/runs/41291818574/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nyxar77-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nyxar77-nixpkgs-review.cachix.org-1:eJ8hKPIuHQYspFwnkczjwlnrF8qSDTR1619Jc5Q6yKI=
  ' \
  /nix/store/ybcnfgrw2002680vh6x2sfwqyc29qsic-ninjabrain-bot-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nyxar77-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nyxar77-nixpkgs-review.cachix.org-1:eJ8hKPIuHQYspFwnkczjwlnrF8qSDTR1619Jc5Q6yKI=
  ' \
  /nix/store/ya8fnzmhiavz9xw2l705rrvwzkw31zxr-ninjabrain-bot-1.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nyxar77-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nyxar77-nixpkgs-review.cachix.org-1:eJ8hKPIuHQYspFwnkczjwlnrF8qSDTR1619Jc5Q6yKI=
  ' \
  /nix/store/i6ghzba03mpywbxj0cs3wmi6zpbdbp3h-ninjabrain-bot-1.5.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ninjabrain-bot

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ninjabrain-bot

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ninjabrain-bot
