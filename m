From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govc: 0.55.1 -> 0.56.2
Date: Sun, 25 Oct 2026 05:45:28 +0000
Message-ID: <554968.c6394054233@nixpkgs.nixlore.dev>
In-Reply-To: <554968@nixpkgs.nixlore.dev>
References: <554968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554968#issuecomment-6394054233
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554968`
Commit: [`4449737876aa32bb371b6f6dfe8b2bdd0741b10f`](https://github.com/NixOS/nixpkgs/commit/4449737876aa32bb371b6f6dfe8b2bdd0741b10f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4449737876aa32bb371b6f6dfe8b2bdd0741b10f..pull/554968/head))
Merge: [`d9d2d42544de0a4d840e1d459fff708a44d34159`](https://github.com/NixOS/nixpkgs/commit/d9d2d42544de0a4d840e1d459fff708a44d34159)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40165999065/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pxj4mycij9q674sp154q3mql3y18vfxc-govc-0.56.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5iymrc8apbvxq49pcq1vnaz5xjj53hq4-govc-0.56.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bi9023d4jcrxbivi2lpxb8if8il3lcs5-govc-0.56.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- govc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- govc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- govc
