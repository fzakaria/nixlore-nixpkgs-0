From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projclean: init at 0.8.0
Date: Sat, 16 Aug 2025 11:12:52 +0000
Message-ID: <434163.c3193594101@nixpkgs.nixlore.dev>
In-Reply-To: <434163@nixpkgs.nixlore.dev>
References: <434163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434163#issuecomment-3193594101
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434163`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17007665407

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434163-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rilwh20dfkijzfh0svwq2rxv11x3hmgb-projclean-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434163-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/06bcsh9ka9qian3v2f2z48q4yi48hvl5-projclean-0.8.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434163-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sy0jwm71828rwqqa215sizshnjd3r59n-projclean-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434163-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fpfxvprj1qihwawgwviarf6y7zl2vrpf-projclean-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- projclean

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- projclean

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- projclean

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- projclean
