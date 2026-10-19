From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfpgaloader: 1.1.1 -> 1.2.0
Date: Mon, 19 Oct 2026 07:09:28 +0000
Message-ID: <575607.c6261727499@nixpkgs.nixlore.dev>
In-Reply-To: <575607@nixpkgs.nixlore.dev>
References: <575607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575607#issuecomment-6261727499
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575607`
Commit: [`d2d584e8529ba10249d4d99b48a62a4c0ddc85f6`](https://github.com/NixOS/nixpkgs/commit/d2d584e8529ba10249d4d99b48a62a4c0ddc85f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2d584e8529ba10249d4d99b48a62a4c0ddc85f6..pull/575607/head))
Merge: [`53d351e55fa73bc23bf8737e209b2c1dbe8d2ca6`](https://github.com/NixOS/nixpkgs/commit/53d351e55fa73bc23bf8737e209b2c1dbe8d2ca6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39213529177/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4b2ggd0qj61795d6xm1d778mc7hi7jlf-openfpgaloader-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/da9sprnqri5shn2796qalr7mk4qzzkc0-openfpgaloader-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ah4r8a2mvl82b9s5835kb1xm3fjlljag-openfpgaloader-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openfpgaloader

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openfpgaloader

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- openfpgaloader
