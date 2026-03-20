From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drift: init at 0.6.1
Date: Fri, 20 Mar 2026 06:05:49 +0000
Message-ID: <501529.c4095843858@nixpkgs.nixlore.dev>
In-Reply-To: <501529@nixpkgs.nixlore.dev>
References: <501529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501529#issuecomment-4095843858
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501529`
Commit: [`92c5cc2112391652f200f666b6a914feb69128ce`](https://github.com/NixOS/nixpkgs/commit/92c5cc2112391652f200f666b6a914feb69128ce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92c5cc2112391652f200f666b6a914feb69128ce..pull/501529/head))
Merge: [`f5b22f425b2562aec1efbcff79a467c6e446105b`](https://github.com/NixOS/nixpkgs/commit/f5b22f425b2562aec1efbcff79a467c6e446105b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23331075502

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501529-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dkigsgghavfbaq0yn12vffjfb4irvwxb-drift-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501529-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9xk17j1kilhgbi6xb2yzl4xwbmzw1962-drift-0.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501529-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gzkjk8zjb8y54d3vyznym4nsdhw98i03-drift-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501529-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ncxp4lh0cl8635ciprkrkhh4jy3sp1k-drift-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- drift

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- drift

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- drift

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- drift
