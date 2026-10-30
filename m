From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cel-go: 0.32.0 -> 0.33.0
Date: Fri, 30 Oct 2026 10:13:19 +0000
Message-ID: <579472.c6520248944@nixpkgs.nixlore.dev>
In-Reply-To: <579472@nixpkgs.nixlore.dev>
References: <579472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579472#issuecomment-6520248944
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579472`
Commit: [`a468222cf6235097227de65f6fbf07e6b152bced`](https://github.com/NixOS/nixpkgs/commit/a468222cf6235097227de65f6fbf07e6b152bced) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a468222cf6235097227de65f6fbf07e6b152bced..pull/579472/head))
Merge: [`a20858a4a7f396894b2379bb4375a74fe0e29595`](https://github.com/NixOS/nixpkgs/commit/a20858a4a7f396894b2379bb4375a74fe0e29595)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41034371399/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1chdlwxa2bv6na7cr79ianrwk8sngrfn-cel-go-0.33.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pqm4dygqs3x6p36aqj1vzfa4aq7kr2ag-cel-go-0.33.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f1b4y72sh3hblqvhfxnzx08xq7lc3w0k-cel-go-0.33.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cel-go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cel-go

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cel-go
