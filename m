From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fn-cli: 0.6.70 -> 0.6.74
Date: Tue, 20 Oct 2026 04:01:40 +0000
Message-ID: <574981.c6283071971@nixpkgs.nixlore.dev>
In-Reply-To: <574981@nixpkgs.nixlore.dev>
References: <574981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574981#issuecomment-6283071971
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574981`
Commit: [`ee10a0bf8c17b5bfb636fb11117529124fa5c05d`](https://github.com/NixOS/nixpkgs/commit/ee10a0bf8c17b5bfb636fb11117529124fa5c05d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee10a0bf8c17b5bfb636fb11117529124fa5c05d..pull/574981/head))
Merge: [`e1482934105881cb577506619af0110852082dd6`](https://github.com/NixOS/nixpkgs/commit/e1482934105881cb577506619af0110852082dd6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39366322694/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ikbi8fr328yxbyk0lvqaslflzxx1d9wq-fn-0.6.73
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v56xxrg4l2cykvgg06395sgax1v4y9jl-fn-0.6.73
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qm65gyf9c8zr1qnm0wy1rlvwv65c7yw4-fn-0.6.73
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fn-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fn-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fn-cli
