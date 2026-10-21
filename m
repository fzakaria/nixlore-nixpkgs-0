From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boilr: 1.10.1 -> 1.11.0
Date: Wed, 21 Oct 2026 03:41:47 +0000
Message-ID: <571052.c6307472168@nixpkgs.nixlore.dev>
In-Reply-To: <571052@nixpkgs.nixlore.dev>
References: <571052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571052#issuecomment-6307472168
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571052`
Commit: [`dc06444d7fadff6ef3331ffc21d201c9e7ab4cdc`](https://github.com/NixOS/nixpkgs/commit/dc06444d7fadff6ef3331ffc21d201c9e7ab4cdc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc06444d7fadff6ef3331ffc21d201c9e7ab4cdc..pull/571052/head))
Merge: [`c93e18d68fbcace985a6a6d06c1153c1a3c9acdf`](https://github.com/NixOS/nixpkgs/commit/c93e18d68fbcace985a6a6d06c1153c1a3c9acdf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39539016084/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r7a5grd3k1f913k1gqxwyjc01mg9djsi-BoilR-1.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ans7xscgjx18rhxcywg3y2f9mp4381h1-BoilR-1.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- boilr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- boilr

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
