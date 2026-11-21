From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adhammer: 1.5.2 -> 1.6.1
Date: Sat, 21 Nov 2026 21:56:15 +0000
Message-ID: <591432.c7069824442@nixpkgs.nixlore.dev>
In-Reply-To: <591432@nixpkgs.nixlore.dev>
References: <591432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591432#issuecomment-7069824442
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591432`
Commit: [`b3ad331609801fa8b32fd7f472f6ca516f0706ae`](https://github.com/NixOS/nixpkgs/commit/b3ad331609801fa8b32fd7f472f6ca516f0706ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3ad331609801fa8b32fd7f472f6ca516f0706ae..pull/591432/head))
Merge: [`b31a5dba351dec2f18014bce9cabd35195b8331e`](https://github.com/NixOS/nixpkgs/commit/b31a5dba351dec2f18014bce9cabd35195b8331e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44953197539/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m90lxsid8710pjpmzigzfagglv182m22-adhammer-1.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/idlqmn8243mv1szp7mqnqvzl4hkldgzx-adhammer-1.6.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7l7mazq3idd0dk7faj9kzb1ks23njgl9-adhammer-1.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- adhammer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- adhammer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- adhammer
