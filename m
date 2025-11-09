From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duat: init at 0.7.7
Date: Sun, 09 Nov 2025 03:22:59 +0000
Message-ID: <458714.c3507477120@nixpkgs.nixlore.dev>
In-Reply-To: <458714@nixpkgs.nixlore.dev>
References: <458714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458714#issuecomment-3507477120
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458714`
Commit: [`a494f3723eb1b7f61e81e5c97d0e3b6dd218eec6`](https://github.com/NixOS/nixpkgs/commit/a494f3723eb1b7f61e81e5c97d0e3b6dd218eec6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a494f3723eb1b7f61e81e5c97d0e3b6dd218eec6..pull/458714/head))
Merge: [`7beb47166bee027b282fd9522c912d41c611a2d6`](https://github.com/NixOS/nixpkgs/commit/7beb47166bee027b282fd9522c912d41c611a2d6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19202487839

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458714-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1av3j4szmg2mcji83rkw5hfvr83hd134-duat-0.7.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458714-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sc9a7p4771vwik3pap42l05nff217j84-duat-0.7.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458714-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xbrvcx3018q4bwa5aqi9yghmwslc9xal-duat-0.7.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458714-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dms7010rzpm7pzkry6wlzci7gf36q9gx-duat-0.7.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- duat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- duat

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- duat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- duat
