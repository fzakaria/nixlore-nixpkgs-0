From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextdns: 1.48.0 -> 1.49.0
Date: Fri, 30 Oct 2026 05:10:04 +0000
Message-ID: <580780.c6515496041@nixpkgs.nixlore.dev>
In-Reply-To: <580780@nixpkgs.nixlore.dev>
References: <580780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580780#issuecomment-6515496041
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580780`
Commit: [`2966c3a8ba645c09752b9e01cbf1b664d904ec54`](https://github.com/NixOS/nixpkgs/commit/2966c3a8ba645c09752b9e01cbf1b664d904ec54) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2966c3a8ba645c09752b9e01cbf1b664d904ec54..pull/580780/head))
Merge: [`495aaf2cab2ad9902a8bb6546909f1b035923da9`](https://github.com/NixOS/nixpkgs/commit/495aaf2cab2ad9902a8bb6546909f1b035923da9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41006520214/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/407anpwxkspscbh4nmncr908i32xpp3m-nextdns-1.49.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rzjbqyg8a31c6cvsfbbb41ijz4c0bm84-nextdns-1.49.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nextdns

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nextdns

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nextdns
