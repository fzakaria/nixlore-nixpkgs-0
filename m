From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reka: init at 0-unstable-2026-08-16
Date: Tue, 04 Aug 2026 07:40:29 +0000
Message-ID: <549046.c5176024905@nixpkgs.nixlore.dev>
In-Reply-To: <549046@nixpkgs.nixlore.dev>
References: <549046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549046#issuecomment-5176024905
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549046`
Commit: [`83d0a41f756641da45bb689c46a8c468ac17df1b`](https://github.com/NixOS/nixpkgs/commit/83d0a41f756641da45bb689c46a8c468ac17df1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83d0a41f756641da45bb689c46a8c468ac17df1b..pull/549046/head))
Merge: [`cc84f1be022be4557b887badb3183c9e191e3110`](https://github.com/NixOS/nixpkgs/commit/cc84f1be022be4557b887badb3183c9e191e3110)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/30887251364/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i5i49x05gj3wy4d881danll6vdmc82xd-reka-0-unstable-2026-04-19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3q2n9b3vl0gwhszjaw9hl3z1l0jiac3w-reka-0-unstable-2026-04-19
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- reka

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- reka

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
