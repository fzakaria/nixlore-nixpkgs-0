From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytsurf: init at 3.1.8
Date: Tue, 20 Oct 2026 03:33:48 +0000
Message-ID: <443934.c6282708829@nixpkgs.nixlore.dev>
In-Reply-To: <443934@nixpkgs.nixlore.dev>
References: <443934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443934#issuecomment-6282708829
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 443934`
Commit: [`dd6b1682620d5f72d4eab97445aa531e0a380cd6`](https://github.com/NixOS/nixpkgs/commit/dd6b1682620d5f72d4eab97445aa531e0a380cd6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd6b1682620d5f72d4eab97445aa531e0a380cd6..pull/443934/head))
Merge: [`536d45f600b1456b25e44f05decf04eb31f6c47e`](https://github.com/NixOS/nixpkgs/commit/536d45f600b1456b25e44f05decf04eb31f6c47e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39363417371/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9qn69ylm99vpnla1bswbcav2x4xjmk1p-ytsurf-3.1.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m6j41sdlfwxlg7y675axdixgs5vhfp20-ytsurf-3.1.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x17ghzcfd1y5zawxhfcnrzxkm4x5mgv7-ytsurf-3.1.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ytsurf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ytsurf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ytsurf
