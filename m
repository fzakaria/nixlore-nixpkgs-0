From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipePackages.steampipe-plugin-github: 1.7.0 -> 1.11.1
Date: Sat, 31 Oct 2026 08:25:27 +0000
Message-ID: <504559.c6541126841@nixpkgs.nixlore.dev>
In-Reply-To: <504559@nixpkgs.nixlore.dev>
References: <504559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504559#issuecomment-6541126841
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 504559`
Commit: [`dbc588f3b4cd1a3782c83f8ff0f5d42c66ff3f20`](https://github.com/NixOS/nixpkgs/commit/dbc588f3b4cd1a3782c83f8ff0f5d42c66ff3f20) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbc588f3b4cd1a3782c83f8ff0f5d42c66ff3f20..pull/504559/head))
Merge: [`db51deba6cf20040bb556e75122be52d5632d5cd`](https://github.com/NixOS/nixpkgs/commit/db51deba6cf20040bb556e75122be52d5632d5cd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41183046876/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/akja1naqzj2q9slr592rkg9d19hmpb0l-steampipe-plugin-github-1.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5b1c4zafmp5i0swb2r5mbwhrp9mlkvkx-steampipe-plugin-github-1.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cfyx81q7xwlzg1kkdahckbyrs93rvi1c-steampipe-plugin-github-1.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-github

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-github

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-github
