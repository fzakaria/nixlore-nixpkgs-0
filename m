From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oapi-codegen: 2.8.2 -> 2.9.0
Date: Sun, 22 Nov 2026 09:10:21 +0000
Message-ID: <591564.c7076978555@nixpkgs.nixlore.dev>
In-Reply-To: <591564@nixpkgs.nixlore.dev>
References: <591564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591564#issuecomment-7076978555
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591564`
Commit: [`3b6a4f1c668b0bb0f00936424d80800b28d2de33`](https://github.com/NixOS/nixpkgs/commit/3b6a4f1c668b0bb0f00936424d80800b28d2de33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b6a4f1c668b0bb0f00936424d80800b28d2de33..pull/591564/head))
Merge: [`3533242418af3d147b82bf39da501d9f0b6104f8`](https://github.com/NixOS/nixpkgs/commit/3533242418af3d147b82bf39da501d9f0b6104f8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45005395587/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ab3afz3i9qlla7vqs0fl3s9kmkd334ad-oapi-codegen-2.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pa2jhj2v968f78fsq2ml54bpsyh22w2k-oapi-codegen-2.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sgx0aavb26ndsrv157y21aaic96j6ky0-oapi-codegen-2.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oapi-codegen

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oapi-codegen

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- oapi-codegen
