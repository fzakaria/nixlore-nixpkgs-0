From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsharplint: 0.27.0 -> 0.27.2
Date: Wed, 11 Nov 2026 10:58:34 +0000
Message-ID: <586519.c6793996134@nixpkgs.nixlore.dev>
In-Reply-To: <586519@nixpkgs.nixlore.dev>
References: <586519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586519#issuecomment-6793996134
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586519`
Commit: [`36c18c7bd90fe2934fea7c7c59efa1434f4d2681`](https://github.com/NixOS/nixpkgs/commit/36c18c7bd90fe2934fea7c7c59efa1434f4d2681) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36c18c7bd90fe2934fea7c7c59efa1434f4d2681..pull/586519/head))
Merge: [`7f0609c1e7491ad7418e5f68afe092c60619bee4`](https://github.com/NixOS/nixpkgs/commit/7f0609c1e7491ad7418e5f68afe092c60619bee4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43007465758/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k95xi58wpkgk407rbgp59knj17z03hqm-fsharplint-0.27.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/96mccpbj40m46yfqc81ldwz531gb748w-fsharplint-0.27.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fsharplint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fsharplint

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fsharplint
