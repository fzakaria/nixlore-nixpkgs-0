From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asyncapi: 6.0.2 -> 6.1.0
Date: Thu, 22 Oct 2026 17:29:37 +0000
Message-ID: <563457.c6347031032@nixpkgs.nixlore.dev>
In-Reply-To: <563457@nixpkgs.nixlore.dev>
References: <563457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563457#issuecomment-6347031032
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563457`
Commit: [`b50bc66974cdab5f19f593979b7c86658093af89`](https://github.com/NixOS/nixpkgs/commit/b50bc66974cdab5f19f593979b7c86658093af89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b50bc66974cdab5f19f593979b7c86658093af89..pull/563457/head))
Merge: [`ad1aae75ddda8698bb8747249acd0f3e2504cf57`](https://github.com/NixOS/nixpkgs/commit/ad1aae75ddda8698bb8747249acd0f3e2504cf57)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39816204772/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jlk93bcc1mzmis255j79l76qaphb0lkm-asyncapi-6.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y91n2pa6gzkfj2aka8m0d57ldyjl1k42-asyncapi-6.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- asyncapi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- asyncapi

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- asyncapi
