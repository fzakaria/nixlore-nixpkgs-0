From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miasma: init at 0.4.3
Date: Tue, 18 Aug 2026 16:41:09 +0000
Message-ID: <504917.c5331260184@nixpkgs.nixlore.dev>
In-Reply-To: <504917@nixpkgs.nixlore.dev>
References: <504917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504917#issuecomment-5331260184
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 504917`
Commit: [`ac65e2766880dbdc706e8f7bbc401d57136ae76f`](https://github.com/NixOS/nixpkgs/commit/ac65e2766880dbdc706e8f7bbc401d57136ae76f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac65e2766880dbdc706e8f7bbc401d57136ae76f..pull/504917/head))
Merge: [`cc2a30c2330b10cef02dfd812fec8f2964adb5e8`](https://github.com/NixOS/nixpkgs/commit/cc2a30c2330b10cef02dfd812fec8f2964adb5e8)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/32160854770/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/63kvrr7qjn2kx8hhdcbxs0ic1qrcbzr7-miasma-0.4.1
```
---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- miasma
