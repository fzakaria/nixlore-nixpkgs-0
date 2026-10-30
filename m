From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freescout: 1.8.241 -> 1.8.250
Date: Fri, 30 Oct 2026 17:24:06 +0000
Message-ID: <570581.c6528988081@nixpkgs.nixlore.dev>
In-Reply-To: <570581@nixpkgs.nixlore.dev>
References: <570581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570581#issuecomment-6528988081
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 570581`
Commit: [`7b164a13ce83b30109ee74690028f3abdeee8451`](https://github.com/NixOS/nixpkgs/commit/7b164a13ce83b30109ee74690028f3abdeee8451) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b164a13ce83b30109ee74690028f3abdeee8451..pull/570581/head))
Merge: [`3dfef7a2fd4fa1f3a5b6a5a6348c1230f52bec42`](https://github.com/NixOS/nixpkgs/commit/3dfef7a2fd4fa1f3a5b6a5a6348c1230f52bec42)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41097817128/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ygsrhdy4hfkrql3s9qjii531mxw5qkml-freescout-1.8.248
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b2h3y7j5cr23gb8dpbixwcbd9nphcsfk-freescout-1.8.248
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d3siayj4fwhscgbq7m86px3j71pw7321-freescout-1.8.248
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- freescout

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- freescout

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- freescout
