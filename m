From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autobrr: 1.89.0 -> 1.90.0
Date: Sat, 07 Nov 2026 09:09:51 +0000
Message-ID: <583939.c6704887071@nixpkgs.nixlore.dev>
In-Reply-To: <583939@nixpkgs.nixlore.dev>
References: <583939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583939#issuecomment-6704887071
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583939`
Commit: [`bece02a804b920629778fa22bd03b532dd77113f`](https://github.com/NixOS/nixpkgs/commit/bece02a804b920629778fa22bd03b532dd77113f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bece02a804b920629778fa22bd03b532dd77113f..pull/583939/head))
Merge: [`e4e7324d0a9b7a4cb1ae334b7a2b56bce46a7256`](https://github.com/NixOS/nixpkgs/commit/e4e7324d0a9b7a4cb1ae334b7a2b56bce46a7256)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42357452106/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mmfxd1gbynhz6zgj685xs9jqvd45wph4-autobrr-1.90.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cfphkql57dxkb5ydcnq89jx8xsw3dh93-autobrr-1.90.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/27h408s95d7pjdpxj62rbz1c8ksx9208-autobrr-1.90.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- autobrr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- autobrr

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- autobrr
