From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libphidget22: 1.25.20260512 -> 1.27.20261112
Date: Thu, 22 Oct 2026 11:42:19 +0000
Message-ID: <564800.c6339880704@nixpkgs.nixlore.dev>
In-Reply-To: <564800@nixpkgs.nixlore.dev>
References: <564800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564800#issuecomment-6339880704
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564800`
Commit: [`a6028620b5bf45cb9bf353aad1bf4dd0aa291da6`](https://github.com/NixOS/nixpkgs/commit/a6028620b5bf45cb9bf353aad1bf4dd0aa291da6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6028620b5bf45cb9bf353aad1bf4dd0aa291da6..pull/564800/head))
Merge: [`9c2cde5ed9cea9d8ba1f4987ac3e49a0df5cd678`](https://github.com/NixOS/nixpkgs/commit/9c2cde5ed9cea9d8ba1f4987ac3e49a0df5cd678)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39770875877/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b3039i86cm951arilg5jplr1cjp6zp8d-libphidget22extra-1.25.20260512 \
  /nix/store/661j08d6zpkg7742ngfcfnpffxkscpmb-libphidget22-1.26.20260821
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wir304b23g0gnzcpypd6d04mawihdqii-libphidget22-1.26.20260821 \
  /nix/store/m4idb5m2qdxnkm3cpmhcmy9q7yx2gqp4-libphidget22extra-1.25.20260512
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libphidget22
- libphidget22extra

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libphidget22
- libphidget22extra

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
