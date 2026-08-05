From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] anytype: 0.56.0 -> 0.56.1
Date: Wed, 05 Aug 2026 11:09:02 +0000
Message-ID: <549491.c5190976777@nixpkgs.nixlore.dev>
In-Reply-To: <549491@nixpkgs.nixlore.dev>
References: <549491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549491#issuecomment-5190976777
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549491`
Commit: [`911135a9c2519675b40e7fe712e5905997f08297`](https://github.com/NixOS/nixpkgs/commit/911135a9c2519675b40e7fe712e5905997f08297) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/911135a9c2519675b40e7fe712e5905997f08297..pull/549491/head))
Merge: [`bb2da650d26b9241e7dceb538b1917ab1f4ffab6`](https://github.com/NixOS/nixpkgs/commit/bb2da650d26b9241e7dceb538b1917ab1f4ffab6)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/30999608530/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/yvw6s32gy11ilb2iksqd7zj4g0cry36s-anytype-0.56.1 \
  /nix/store/gcyvw1pv267j3f12bahkyzgdswv93kxw-anytype-heart-0.50.18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/yhr8nr3nmhmpwcc8gvlqqg8klnpcr6bg-anytype-heart-0.50.18 \
  /nix/store/bdsxsmg023i2jigxnvbv84383hrdkqnc-anytype-0.56.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
