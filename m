From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inori: 0.3.0 -> 0.4.1
Date: Sat, 21 Nov 2026 21:49:00 +0000
Message-ID: <591448.c7069739733@nixpkgs.nixlore.dev>
In-Reply-To: <591448@nixpkgs.nixlore.dev>
References: <591448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591448#issuecomment-7069739733
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591448`
Commit: [`e712632d3ab006118e929f93f221dc48fab1dbf5`](https://github.com/NixOS/nixpkgs/commit/e712632d3ab006118e929f93f221dc48fab1dbf5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e712632d3ab006118e929f93f221dc48fab1dbf5..pull/591448/head))
Merge: [`5b97f41d077cad3cb145ec11fe483709247099db`](https://github.com/NixOS/nixpkgs/commit/5b97f41d077cad3cb145ec11fe483709247099db)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44952661964/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/anqbxwa50qqw05bnpngdxsz2cggc9i4g-inori-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gg2vy96rdq0ldpv7fmiy607vj6yzz487-inori-0.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- inori

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- inori

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- inori
