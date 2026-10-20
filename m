From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repeater: init at 0.1.10
Date: Tue, 20 Oct 2026 22:32:16 +0000
Message-ID: <475831.c6303253418@nixpkgs.nixlore.dev>
In-Reply-To: <475831@nixpkgs.nixlore.dev>
References: <475831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475831#issuecomment-6303253418
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 475831`
Commit: [`0307bcdf3ec67c972417a472b95dbfac70092e65`](https://github.com/NixOS/nixpkgs/commit/0307bcdf3ec67c972417a472b95dbfac70092e65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0307bcdf3ec67c972417a472b95dbfac70092e65..pull/475831/head))
Merge: [`2d499360747b4629e647f3066d7a319c43cf2e1d`](https://github.com/NixOS/nixpkgs/commit/2d499360747b4629e647f3066d7a319c43cf2e1d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39506117859/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y9cjcw2h7v2b1g3djcd1y23v506kn4mc-repeater-0.1.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ilpdwrz9mifrj27r9l2q3m3nzayaan1d-repeater-0.1.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- repeater

---
### `aarch64-linux`

  :x: 1 package failed to build:

- repeater

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- repeater
