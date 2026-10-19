From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goperf: 0-unstable-2026-09-08 -> 0-unstable-2026-10-09
Date: Mon, 19 Oct 2026 10:37:20 +0000
Message-ID: <575804.c6265272792@nixpkgs.nixlore.dev>
In-Reply-To: <575804@nixpkgs.nixlore.dev>
References: <575804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575804#issuecomment-6265272792
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575804`
Commit: [`74169bc5ff404d39ad2aa2d9c1d19b871674d6ee`](https://github.com/NixOS/nixpkgs/commit/74169bc5ff404d39ad2aa2d9c1d19b871674d6ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74169bc5ff404d39ad2aa2d9c1d19b871674d6ee..pull/575804/head))
Merge: [`8a2e88106eaaf4c9a5785677632528f6170b659f`](https://github.com/NixOS/nixpkgs/commit/8a2e88106eaaf4c9a5785677632528f6170b659f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39237488926/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c0j5yskfj58ndmhin6v1zhhsr98xar65-goperf-0-unstable-2026-10-09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j8hlrhsh4ry0jq0dm1ypwbr8a3ny75gz-goperf-0-unstable-2026-10-09
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goperf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goperf

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- goperf
