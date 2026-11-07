From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipe: 2.4.7 -> 2.4.9
Date: Sat, 07 Nov 2026 09:48:19 +0000
Message-ID: <579087.c6705240409@nixpkgs.nixlore.dev>
In-Reply-To: <579087@nixpkgs.nixlore.dev>
References: <579087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579087#issuecomment-6705240409
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 579087`
Commit: [`3319e46f1c7d4e2a597f05ec8e4e61227c8fd96f`](https://github.com/NixOS/nixpkgs/commit/3319e46f1c7d4e2a597f05ec8e4e61227c8fd96f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3319e46f1c7d4e2a597f05ec8e4e61227c8fd96f..pull/579087/head))
Merge: [`8a8bcae9992ae07555c82b7bad753e8eaff002a0`](https://github.com/NixOS/nixpkgs/commit/8a8bcae9992ae07555c82b7bad753e8eaff002a0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42360274603/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/66fnh44bwaa9w6g6dbxnjqyh2x6sv81m-steampipe-2.4.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wysihq7y8ifykvwmjb8i3kfvpn2cd0l7-steampipe-2.4.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2syq3vlg806i354zymanlallzcjp4crz-steampipe-2.4.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steampipe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- steampipe

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- steampipe
