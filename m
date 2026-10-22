From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] velero: 1.18.3 -> 1.18.4
Date: Thu, 22 Oct 2026 07:04:18 +0000
Message-ID: <568940.c6334870851@nixpkgs.nixlore.dev>
In-Reply-To: <568940@nixpkgs.nixlore.dev>
References: <568940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568940#issuecomment-6334870851
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568940`
Commit: [`7d2d06b716775584fe04299e4f0d50061ee81a46`](https://github.com/NixOS/nixpkgs/commit/7d2d06b716775584fe04299e4f0d50061ee81a46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d2d06b716775584fe04299e4f0d50061ee81a46..pull/568940/head))
Merge: [`decfd75cd89294e2d4c136746c88f1443a74beb4`](https://github.com/NixOS/nixpkgs/commit/decfd75cd89294e2d4c136746c88f1443a74beb4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39630435320/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7cysrm1lzjx5v0ps00cv4h2dyfjs27b4-velero-1.18.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h1dzsdl133x1vhrg03x0fsqklsdlw7nb-velero-1.18.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8r3b9s4y8vrkdcwnhry6h81libxmabjy-velero-1.18.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- velero

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- velero

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- velero
