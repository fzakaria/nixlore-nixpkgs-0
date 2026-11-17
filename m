From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipePackages.steampipe-plugin-aws: 1.34.1 -> 1.35.0
Date: Tue, 17 Nov 2026 06:47:27 +0000
Message-ID: <588483.c6940946520@nixpkgs.nixlore.dev>
In-Reply-To: <588483@nixpkgs.nixlore.dev>
References: <588483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588483#issuecomment-6940946520
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588483`
Commit: [`8e3aadc7207e65b149a27766486306eaed58f224`](https://github.com/NixOS/nixpkgs/commit/8e3aadc7207e65b149a27766486306eaed58f224) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e3aadc7207e65b149a27766486306eaed58f224..pull/588483/head))
Merge: [`2770e7ab93429b07ecb2d2a9999325ad92ee8320`](https://github.com/NixOS/nixpkgs/commit/2770e7ab93429b07ecb2d2a9999325ad92ee8320)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44007908241/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yysrhy3mq9w1616x7m5940wpdcm3xy8q-steampipe-plugin-aws-1.35.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/szz9f5n85vfp3sxsxx508frbw8wpwmcw-steampipe-plugin-aws-1.35.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k8bwdq874kxzy4rp24jpcjbipwz2l557-steampipe-plugin-aws-1.35.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-aws

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-aws

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-aws
