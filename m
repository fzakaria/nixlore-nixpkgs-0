From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions-languageserver: 0.3.61 -> 0.3.62
Date: Tue, 24 Nov 2026 04:48:23 +0000
Message-ID: <592360.c7122355221@nixpkgs.nixlore.dev>
In-Reply-To: <592360@nixpkgs.nixlore.dev>
References: <592360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592360#issuecomment-7122355221
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592360`
Commit: [`30e1468b60d9f1097291fc21865c7bf56a798caa`](https://github.com/NixOS/nixpkgs/commit/30e1468b60d9f1097291fc21865c7bf56a798caa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30e1468b60d9f1097291fc21865c7bf56a798caa..pull/592360/head))
Merge: [`426877e30350097de13886809f7808aab107b885`](https://github.com/NixOS/nixpkgs/commit/426877e30350097de13886809f7808aab107b885)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45327211728/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bk37asn3481z3am43b0z49g64ck9kfpw-actions-languageserver-0.3.62
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qgf24gjh6py7dhz1h12ln9j0rabp7vpc-actions-languageserver-0.3.62
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zh3y4vnfljr5brq6nzp5nj48sjfqqh59-actions-languageserver-0.3.62
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- actions-languageserver

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- actions-languageserver

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- actions-languageserver
