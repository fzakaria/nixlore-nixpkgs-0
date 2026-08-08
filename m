From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxx: 0.1.2 -> 0.1.4
Date: Sat, 08 Aug 2026 12:35:17 +0000
Message-ID: <526273.c5226125749@nixpkgs.nixlore.dev>
In-Reply-To: <526273@nixpkgs.nixlore.dev>
References: <526273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526273#issuecomment-5226125749
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 526273`
Commit: [`c707a103a415bc10b46a99e5b66b50b30f7f6e8a`](https://github.com/NixOS/nixpkgs/commit/c707a103a415bc10b46a99e5b66b50b30f7f6e8a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c707a103a415bc10b46a99e5b66b50b30f7f6e8a..pull/526273/head))
Merge: [`3d2068ef15962e521fc1e2684cd3c7609ec367b1`](https://github.com/NixOS/nixpkgs/commit/3d2068ef15962e521fc1e2684cd3c7609ec367b1)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/31257132138/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6fs3vrzy9dq7g58r37m2m611h89i66rm-doxx-0.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ag892jbg7n7kf0m7c1ifg1bhvmbh01g1-doxx-0.1.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w9wkd7mys749jbfc5mf8990imhsczrkn-doxx-0.1.4
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- doxx

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- doxx

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- doxx
