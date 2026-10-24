From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sccache: 0.18.0 -> 0.19.0
Date: Sat, 24 Oct 2026 23:08:07 +0000
Message-ID: <578321.c6390697436@nixpkgs.nixlore.dev>
In-Reply-To: <578321@nixpkgs.nixlore.dev>
References: <578321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578321#issuecomment-6390697436
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578321`
Commit: [`b9bc58852faf48b2f65a82676c2d9be7e17066ab`](https://github.com/NixOS/nixpkgs/commit/b9bc58852faf48b2f65a82676c2d9be7e17066ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9bc58852faf48b2f65a82676c2d9be7e17066ab..pull/578321/head))
Merge: [`9e58f84ba45d91c10f2b5791813c0cc9ed8e3043`](https://github.com/NixOS/nixpkgs/commit/9e58f84ba45d91c10f2b5791813c0cc9ed8e3043)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40140747739/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l5g92zjscql3icnayzxk7wigcpspc81l-sccache-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mhbf8w5ldjcmc2qdcxxmj98afqiwi4yz-sccache-0.19.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/54lhm9szgs564bfrcqkwpslil9rxyr9p-sccache-0.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sccache

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sccache

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sccache
