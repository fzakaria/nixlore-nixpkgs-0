From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-bin: 26.2.4 -> 26.2.5
Date: Fri, 23 Oct 2026 13:17:16 +0000
Message-ID: <549952.c6365782845@nixpkgs.nixlore.dev>
In-Reply-To: <549952@nixpkgs.nixlore.dev>
References: <549952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549952#issuecomment-6365782845
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 549952`
Commit: [`3467c8f3e02e4d9782be3077a7d81d8acaa75741`](https://github.com/NixOS/nixpkgs/commit/3467c8f3e02e4d9782be3077a7d81d8acaa75741) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3467c8f3e02e4d9782be3077a7d81d8acaa75741..pull/549952/head))
Merge: [`d8e5cd9f05de0ebf96ac4745c17088e6fb11ebff`](https://github.com/NixOS/nixpkgs/commit/d8e5cd9f05de0ebf96ac4745c17088e6fb11ebff)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39959252666/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iqihxfkn79ikvm9fmwsbyc8bqj1is2pb-libreoffice-26.2.5
```
---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tests.config-nix-unit

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- libreoffice-bin
