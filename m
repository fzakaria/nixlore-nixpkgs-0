From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] last-resort: 17.000 -> 18.000
Date: Thu, 22 Oct 2026 16:08:57 +0000
Message-ID: <563912.c6345424165@nixpkgs.nixlore.dev>
In-Reply-To: <563912@nixpkgs.nixlore.dev>
References: <563912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563912#issuecomment-6345424165
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563912`
Commit: [`e5c0167d3beba3a98a74037797ba3d0d5ad936e6`](https://github.com/NixOS/nixpkgs/commit/e5c0167d3beba3a98a74037797ba3d0d5ad936e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5c0167d3beba3a98a74037797ba3d0d5ad936e6..pull/563912/head))
Merge: [`c85e734fa9eab108af1411b0568f3f6affcbbeb8`](https://github.com/NixOS/nixpkgs/commit/c85e734fa9eab108af1411b0568f3f6affcbbeb8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39810596688/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bbkmss1z6jb7lq7fgxhkg4hz2v7iis6p-last-resort-18.000
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dkaml1p95jj5s5172dhvqz0zpc00k8r9-last-resort-18.000
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hwcc40dlvd6x1ickxy1jq3q30b3kvs8c-last-resort-18.000
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- last-resort

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- last-resort

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- last-resort
