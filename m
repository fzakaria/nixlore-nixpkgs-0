From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc-ide: 2.10.1 -> 2.11.0
Date: Wed, 18 Nov 2026 21:04:17 +0000
Message-ID: <589745.c6991588499@nixpkgs.nixlore.dev>
In-Reply-To: <589745@nixpkgs.nixlore.dev>
References: <589745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589745#issuecomment-6991588499
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589745`
Commit: [`4d9564badbcc1ec820d52765d285bd02cef0d657`](https://github.com/NixOS/nixpkgs/commit/4d9564badbcc1ec820d52765d285bd02cef0d657) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d9564badbcc1ec820d52765d285bd02cef0d657..pull/589745/head))
Merge: [`a57a0be0a4da9fac673cb9c8f4525306ec1fbffa`](https://github.com/NixOS/nixpkgs/commit/a57a0be0a4da9fac673cb9c8f4525306ec1fbffa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44396588917/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ckxsd9yiwjm47y154hphrk70brg9mlpr-minizinc-ide-2.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0b8lcnd1475x4gif9yhxf12d6352lmy8-minizinc-ide-2.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/57sx0wxarnws983sm9ksqmp1hf4k5219-minizinc-ide-2.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- minizinc-ide

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- minizinc-ide

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- minizinc-ide
