From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] durdraw: 0.30.1 -> 0.31.0
Date: Mon, 19 Oct 2026 09:25:21 +0000
Message-ID: <575876.c6263993885@nixpkgs.nixlore.dev>
In-Reply-To: <575876@nixpkgs.nixlore.dev>
References: <575876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575876#issuecomment-6263993885
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575876`
Commit: [`d2e50b4956f20fce876787fa301915c9df51d553`](https://github.com/NixOS/nixpkgs/commit/d2e50b4956f20fce876787fa301915c9df51d553) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2e50b4956f20fce876787fa301915c9df51d553..pull/575876/head))
Merge: [`e363a7c043e42316f6236709e4356a797b6042b5`](https://github.com/NixOS/nixpkgs/commit/e363a7c043e42316f6236709e4356a797b6042b5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39229400147/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mjk9jfy8bfb8s5f6sra6ygm6vr00n36g-durdraw-0.31.0 \
  /nix/store/l6yrwrhlmkqb3s5l8kspihhp5zq3mlby-durdraw-0.31.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/21rmaw48wy893m5ss1kgnnjj30pjfhzp-durdraw-0.31.0 \
  /nix/store/2va1ikbrvrjaf2c7wpfml1zwp66r70dw-durdraw-0.31.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9p868araxxqwkjd495mrag32x0kka2l5-durdraw-0.31.0-dist \
  /nix/store/qndxr7k76328glx77mrlzvgsg7cg34b8-durdraw-0.31.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- durdraw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- durdraw

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- durdraw
