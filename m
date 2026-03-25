From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-your-shell: 1.4.9 -> 1.4.10
Date: Wed, 25 Mar 2026 18:34:40 +0000
Message-ID: <503449.c4128867002@nixpkgs.nixlore.dev>
In-Reply-To: <503449@nixpkgs.nixlore.dev>
References: <503449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503449#issuecomment-4128867002
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503449`
Commit: [`c0bcf946f5274d7400e59b0565abc3bd381a5dd6`](https://github.com/NixOS/nixpkgs/commit/c0bcf946f5274d7400e59b0565abc3bd381a5dd6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0bcf946f5274d7400e59b0565abc3bd381a5dd6..pull/503449/head))
Merge: [`fca70b734c16beaa2b58705336bfb96c89643d55`](https://github.com/NixOS/nixpkgs/commit/fca70b734c16beaa2b58705336bfb96c89643d55)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23556301784

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503449-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7i4bcskcq8mvdm4hqygyv191y913r567-nix-your-shell-1.4.10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503449-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y7dxwchc1sl9zdwmhrv91aynml7zhw82-nix-your-shell-1.4.10
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503449-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/88mjvpbcr35mhpd6klgm0slsjyk74rjn-nix-your-shell-1.4.10
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503449-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xr3siv119sw9ix7srgkl0qy0nzv42w6h-nix-your-shell-1.4.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nix-your-shell

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nix-your-shell

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nix-your-shell

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nix-your-shell
