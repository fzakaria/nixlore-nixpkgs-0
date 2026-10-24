From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] core: init at 0-unstable-2026-10-16
Date: Sat, 24 Oct 2026 04:01:34 +0000
Message-ID: <431137.c6379604797@nixpkgs.nixlore.dev>
In-Reply-To: <431137@nixpkgs.nixlore.dev>
References: <431137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431137#issuecomment-6379604797
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 431137`
Commit: [`61a913c48f4fe4c5db1408e75ad3bf4c8fe5644d`](https://github.com/NixOS/nixpkgs/commit/61a913c48f4fe4c5db1408e75ad3bf4c8fe5644d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61a913c48f4fe4c5db1408e75ad3bf4c8fe5644d..pull/431137/head))
Merge: [`7ea8ae181a395c564f1658559f1354a4d1e4b1dd`](https://github.com/NixOS/nixpkgs/commit/7ea8ae181a395c564f1658559f1354a4d1e4b1dd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40060456591/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v3rlhyjmdkxhckw27z2sxhizi70f5xy6-core-0-unstable-2026-10-16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- core

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
