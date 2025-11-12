From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xleak: init at 0.1.0
Date: Wed, 12 Nov 2025 21:53:41 +0000
Message-ID: <461046.c3524076336@nixpkgs.nixlore.dev>
In-Reply-To: <461046@nixpkgs.nixlore.dev>
References: <461046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461046#issuecomment-3524076336
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461046`
Commit: [`6badb0af390695d5526ca5574d1fd1c83c3e895b`](https://github.com/NixOS/nixpkgs/commit/6badb0af390695d5526ca5574d1fd1c83c3e895b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6badb0af390695d5526ca5574d1fd1c83c3e895b..pull/461046/head))
Merge: [`e47c196e84282031d5c0735763bcdaed0615dba1`](https://github.com/NixOS/nixpkgs/commit/e47c196e84282031d5c0735763bcdaed0615dba1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19312751115

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461046-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zw4vgx0ldskjc524d7d138mqa0nyhgzm-xleak-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461046-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cmyiq2w70zr2dkg62ivr4adxp9iz8vgb-xleak-0.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461046-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nl6ynvaplcr6gyvv1mp3jm2qam62ibj5-xleak-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461046-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3sdn1l82f1gkly7131pqzxd7rsmfpixp-xleak-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xleak

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xleak

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xleak

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xleak
