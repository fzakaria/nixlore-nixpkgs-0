From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gat: 0.31.0 -> 0.32.0
Date: Fri, 27 Nov 2026 22:31:51 +0000
Message-ID: <594304.c7229404669@nixpkgs.nixlore.dev>
In-Reply-To: <594304@nixpkgs.nixlore.dev>
References: <594304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594304#issuecomment-7229404669
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594304`
Commit: [`6423366719175e86214ded182c3440c09873e1dd`](https://github.com/NixOS/nixpkgs/commit/6423366719175e86214ded182c3440c09873e1dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6423366719175e86214ded182c3440c09873e1dd..pull/594304/head))
Merge: [`8bf5dee54b5eeca5df40d9b071d4e44b89448608`](https://github.com/NixOS/nixpkgs/commit/8bf5dee54b5eeca5df40d9b071d4e44b89448608)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46076368474/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vpbmw97skfbsdi3l857mz1rgkcy2rqir-gat-0.31.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8gkgra9qjb53110saq54kwvwkwiq1ra2-gat-0.31.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vsyj1f4dx1dj55wl86ih025s481q47yi-gat-0.31.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gat
