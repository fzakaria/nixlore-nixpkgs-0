From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck2: 2026-10-15 -> 2026-11-01
Date: Thu, 12 Nov 2026 17:45:24 +0000
Message-ID: <586961.c6831352075@nixpkgs.nixlore.dev>
In-Reply-To: <586961@nixpkgs.nixlore.dev>
References: <586961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586961#issuecomment-6831352075
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586961`
Commit: [`d1a1ef1cd438ea8a49b8a9c50aa5c0187372ac04`](https://github.com/NixOS/nixpkgs/commit/d1a1ef1cd438ea8a49b8a9c50aa5c0187372ac04) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1a1ef1cd438ea8a49b8a9c50aa5c0187372ac04..pull/586961/head))
Merge: [`e1f05ed95f60f8a1abce1ed00a427f930e792b0f`](https://github.com/NixOS/nixpkgs/commit/e1f05ed95f60f8a1abce1ed00a427f930e792b0f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43270496002/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rh0slzpyyamnvzzqgxaraladg64bbzsm-buck2-2026-11-01
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dlbkv95hqisjxa422v4yrhhqgdvxg76h-buck2-2026-11-01
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mlf0rfqa0x9n0z21q24b32gy26s5n33l-buck2-2026-11-01
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- buck2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- buck2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- buck2
