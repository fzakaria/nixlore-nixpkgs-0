From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] install-nothing: init at 0.3.0
Date: Sat, 22 Nov 2025 06:02:05 +0000
Message-ID: <463934.c3565764327@nixpkgs.nixlore.dev>
In-Reply-To: <463934@nixpkgs.nixlore.dev>
References: <463934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463934#issuecomment-3565764327
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463934`
Commit: [`b60dc1cdbd173b7d4717c1f467f6dc22db50ddaf`](https://github.com/NixOS/nixpkgs/commit/b60dc1cdbd173b7d4717c1f467f6dc22db50ddaf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b60dc1cdbd173b7d4717c1f467f6dc22db50ddaf..pull/463934/head))
Merge: [`9f643a138ca9574b9157851fba77f39d72b31de0`](https://github.com/NixOS/nixpkgs/commit/9f643a138ca9574b9157851fba77f39d72b31de0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19591198085

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463934-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fiwn7fl7pqqddpdkg6mb22avfm9rc25v-install-nothing-0-unstable-2025-11-20
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463934-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qq9xjsjns1vgbshlf1jljrrlydkn7pda-install-nothing-0-unstable-2025-11-20
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463934-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qgyycwzkvpkv0i5y9hvmbffbmjjn7236-install-nothing-0-unstable-2025-11-20
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463934-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gyy5d48r333qvlvh2v0p0jh6g31d72s3-install-nothing-0-unstable-2025-11-20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- install-nothing

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- install-nothing

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- install-nothing

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- install-nothing
