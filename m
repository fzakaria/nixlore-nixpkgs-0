From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-cli: 1.0.14 -> 2.0.0
Date: Thu, 19 Nov 2026 01:15:30 +0000
Message-ID: <589209.c6996631347@nixpkgs.nixlore.dev>
In-Reply-To: <589209@nixpkgs.nixlore.dev>
References: <589209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589209#issuecomment-6996631347
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589209`
Commit: [`fa4e8951e45338f011ed6a5fe523dddc1d6ff0a5`](https://github.com/NixOS/nixpkgs/commit/fa4e8951e45338f011ed6a5fe523dddc1d6ff0a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa4e8951e45338f011ed6a5fe523dddc1d6ff0a5..pull/589209/head))
Merge: [`1a82b82bf188b264f5a2f557aa7b6d25218b4c4e`](https://github.com/NixOS/nixpkgs/commit/1a82b82bf188b264f5a2f557aa7b6d25218b4c4e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44433162407/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qfv1wf2plz3m8fl2m0i4ji6i1ljlv8l0-stalwart-cli-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xavil6x6kb9is22h55hlqgj0ri2rf8y7-stalwart-cli-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ghhfyyiagr6n7q1kbrl8maz54a9963d3-stalwart-cli-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stalwart-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stalwart-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- stalwart-cli
