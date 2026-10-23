From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riffdiff: 3.6.1 -> 3.6.2
Date: Fri, 23 Oct 2026 08:29:44 +0000
Message-ID: <554673.c6360810939@nixpkgs.nixlore.dev>
In-Reply-To: <554673@nixpkgs.nixlore.dev>
References: <554673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554673#issuecomment-6360810939
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554673`
Commit: [`30c5a5a9cee66cf52cbb9903e75a0e186ee85e2e`](https://github.com/NixOS/nixpkgs/commit/30c5a5a9cee66cf52cbb9903e75a0e186ee85e2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30c5a5a9cee66cf52cbb9903e75a0e186ee85e2e..pull/554673/head))
Merge: [`68b2af58f0ab83c77d7f2c2beade713481f5420b`](https://github.com/NixOS/nixpkgs/commit/68b2af58f0ab83c77d7f2c2beade713481f5420b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39923503295/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4mm70gxi2misqxs0wa2lgkkcp4rdhxsd-riffdiff-3.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/110spxyczpzx6irspzhx8w3dip166044-riffdiff-3.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cjhm8ir3v3nsazwiqd5jd781ld9n9zfq-riffdiff-3.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- riffdiff

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- riffdiff

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- riffdiff
