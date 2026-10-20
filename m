From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: 4.8.3 -> 5.0.1
Date: Tue, 20 Oct 2026 16:04:15 +0000
Message-ID: <572908.c6295312227@nixpkgs.nixlore.dev>
In-Reply-To: <572908@nixpkgs.nixlore.dev>
References: <572908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572908#issuecomment-6295312227
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572908`
Commit: [`f2e649ef8cfefbfb1c79528a334ab3409046a9fa`](https://github.com/NixOS/nixpkgs/commit/f2e649ef8cfefbfb1c79528a334ab3409046a9fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2e649ef8cfefbfb1c79528a334ab3409046a9fa..pull/572908/head))
Merge: [`06a91cb12ca3cb30d96fbca7267c346f521a5843`](https://github.com/NixOS/nixpkgs/commit/06a91cb12ca3cb30d96fbca7267c346f521a5843)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39452245191/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6swdhbi3zhdz1xxlisv1148gf11ki91f-shopify-4.9.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a4cly106d47w72hm8s3rnrm98ky1v5sy-shopify-4.9.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wl2xca5mvj6psfn7r7m8nhm7g9xqvp52-shopify-4.9.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shopify-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shopify-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- shopify-cli
