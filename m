From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aptakube: 1.21.4 -> 1.22.1
Date: Tue, 03 Nov 2026 10:18:33 +0000
Message-ID: <581294.c6600982800@nixpkgs.nixlore.dev>
In-Reply-To: <581294@nixpkgs.nixlore.dev>
References: <581294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581294#issuecomment-6600982800
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581294`
Commit: [`cc12a12c0c68e0a4833aacddc515582ca543d22f`](https://github.com/NixOS/nixpkgs/commit/cc12a12c0c68e0a4833aacddc515582ca543d22f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc12a12c0c68e0a4833aacddc515582ca543d22f..pull/581294/head))
Merge: [`3cc3fca5fd1c5614d1d71d42c41df9f798e21867`](https://github.com/NixOS/nixpkgs/commit/3cc3fca5fd1c5614d1d71d42c41df9f798e21867)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41617048996/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a780x5hcgm1z6kcazq1h49wm46az6axq-aptakube-1.22.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mpqjz0vsn095cii5d5zlgcjfxj44mz3b-aptakube-1.22.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aptakube

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aptakube
