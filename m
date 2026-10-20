From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invoiceplane: 1.7.2.1 -> 1.7.2
Date: Tue, 20 Oct 2026 14:28:11 +0000
Message-ID: <573120.c6293224188@nixpkgs.nixlore.dev>
In-Reply-To: <573120@nixpkgs.nixlore.dev>
References: <573120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573120#issuecomment-6293224188
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573120`
Commit: [`5f62e5c5ade94fabfededf8f99ac9480f2cba2a8`](https://github.com/NixOS/nixpkgs/commit/5f62e5c5ade94fabfededf8f99ac9480f2cba2a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f62e5c5ade94fabfededf8f99ac9480f2cba2a8..pull/573120/head))
Merge: [`7a1bc068ceb999cc7776ee9bb20441f2f65cde49`](https://github.com/NixOS/nixpkgs/commit/7a1bc068ceb999cc7776ee9bb20441f2f65cde49)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39438189244/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/65nhrpn9b85mxcxzz5xsbnas0zn2qr3c-invoiceplane-1.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j6cmds413q9vwxcchfpamrckyafbiqn9-invoiceplane-1.7.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m635fpzcyvlyyfrmlax0c62x1lv6g0p2-invoiceplane-1.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- invoiceplane

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- invoiceplane

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- invoiceplane
