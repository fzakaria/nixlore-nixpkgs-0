From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.2.0
Date: Wed, 21 Oct 2026 03:20:15 +0000
Message-ID: <571093.c6307194644@nixpkgs.nixlore.dev>
In-Reply-To: <571093@nixpkgs.nixlore.dev>
References: <571093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571093#issuecomment-6307194644
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571093`
Commit: [`0662ed08c3f3ac04415fdeb6036a8dfb89791771`](https://github.com/NixOS/nixpkgs/commit/0662ed08c3f3ac04415fdeb6036a8dfb89791771) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0662ed08c3f3ac04415fdeb6036a8dfb89791771..pull/571093/head))
Merge: [`3fd7930d275f9d25f1d3294668b7bb5b8b2b34fc`](https://github.com/NixOS/nixpkgs/commit/3fd7930d275f9d25f1d3294668b7bb5b8b2b34fc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39537652600/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5mfp80b85b7xmsbvv43l7l592x4747dm-kata-runtime-4.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8a16vpgbzkgcv1ycpk1fizs429c10yks-kata-runtime-4.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kata-runtime

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kata-runtime

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
