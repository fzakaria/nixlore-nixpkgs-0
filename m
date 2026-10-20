From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acr-cli: 0.19 -> 0.21
Date: Tue, 20 Oct 2026 06:27:21 +0000
Message-ID: <574346.c6284858364@nixpkgs.nixlore.dev>
In-Reply-To: <574346@nixpkgs.nixlore.dev>
References: <574346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574346#issuecomment-6284858364
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574346`
Commit: [`5ca3938205d467a585620726bddc8084fc261c61`](https://github.com/NixOS/nixpkgs/commit/5ca3938205d467a585620726bddc8084fc261c61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ca3938205d467a585620726bddc8084fc261c61..pull/574346/head))
Merge: [`733942b7c500f323631688885e6be3b077529002`](https://github.com/NixOS/nixpkgs/commit/733942b7c500f323631688885e6be3b077529002)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39379440289/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bi5xrvzki5xvbzz1830nym2qiny2rcnc-acr-cli-0.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b9k5pm9ir0b20x4c8h60z63mm3c31h6f-acr-cli-0.20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0g91wh086bx5x89zbhj2nki9x7a5gbzp-acr-cli-0.20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- acr-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- acr-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- acr-cli
