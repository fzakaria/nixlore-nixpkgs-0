From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repeater: init at 0.1.10
Date: Thu, 01 Jan 2026 09:21:24 +0000
Message-ID: <475831.c3703459399@nixpkgs.nixlore.dev>
In-Reply-To: <475831@nixpkgs.nixlore.dev>
References: <475831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475831#issuecomment-3703459399
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475831`
Commit: [`14be8d79457df680d672a3234f1991d04a324f2b`](https://github.com/NixOS/nixpkgs/commit/14be8d79457df680d672a3234f1991d04a324f2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14be8d79457df680d672a3234f1991d04a324f2b..pull/475831/head))
Merge: [`43613f39e321abb93bf470a3f163427501a9fc03`](https://github.com/NixOS/nixpkgs/commit/43613f39e321abb93bf470a3f163427501a9fc03)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20635817666

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475831-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7clg0dibdhmzkijpjmbhjzs6d4q52y83-repeat-0.0.22
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475831-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ybp022272xkcnw3i6z3bnpzk0vy0nypl-repeat-0.0.22
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475831-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w2zy23bsp93r0nxzwbpvs3ahaa6m9i46-repeat-0.0.22
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475831-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mw7aiispjnqf0dyfzds72a4l7baq8fg0-repeat-0.0.22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- repeat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- repeat

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- repeat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- repeat
