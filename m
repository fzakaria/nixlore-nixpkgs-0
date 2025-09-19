From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdvd: init at 0-unstable-2026-09-19
Date: Fri, 19 Sep 2025 21:00:25 +0000
Message-ID: <444436.c3313790295@nixpkgs.nixlore.dev>
In-Reply-To: <444436@nixpkgs.nixlore.dev>
References: <444436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444436#issuecomment-3313790295
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444436`
Commit: [`73d4113dfdd7b57e676ed0be9d56763a549137c0`](https://github.com/NixOS/nixpkgs/commit/73d4113dfdd7b57e676ed0be9d56763a549137c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/73d4113dfdd7b57e676ed0be9d56763a549137c0..pull/444436/head))
Merge: [`4094316d631cba87d35c0e46eaa3145187eda883`](https://github.com/NixOS/nixpkgs/commit/4094316d631cba87d35c0e46eaa3145187eda883)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17869524454

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444436-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qnm2gdayd81kgd81g2yqd24gr0yqxl08-cdvd-Linux
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444436-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/58pp0my7yvl854hxpg0v2cx5ni44k9wq-cdvd-Linux
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444436-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4lp40w6drzms3mgfcivx0miab9s2n6sz-cdvd-Linux
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444436-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5y7y2vyah8wkr0ig8s5crs2dj6r16vzs-cdvd-Linux
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cdvd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cdvd

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cdvd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cdvd
