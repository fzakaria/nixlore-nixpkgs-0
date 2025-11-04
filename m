From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wlock: 0-unstable-2024-09-13 -> 1.0
Date: Tue, 04 Nov 2025 17:26:30 +0000
Message-ID: <458530.c3487216121@nixpkgs.nixlore.dev>
In-Reply-To: <458530@nixpkgs.nixlore.dev>
References: <458530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458530#issuecomment-3487216121
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458530`
Commit: [`fb8e34fd61bc1087065240d173e6e388f015f610`](https://github.com/NixOS/nixpkgs/commit/fb8e34fd61bc1087065240d173e6e388f015f610) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb8e34fd61bc1087065240d173e6e388f015f610..pull/458530/head))
Merge: [`8113d1a951fc22cef8000a17078de00004e97863`](https://github.com/NixOS/nixpkgs/commit/8113d1a951fc22cef8000a17078de00004e97863)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19077096483

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458530-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3zd8alblcnagm3zdka8zpnbi005mw1qv-wlock-1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458530-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bzyhgcd6g79mv2y894kxvzaik86y2h7d-wlock-1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wlock

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wlock

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
