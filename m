From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.45.1 -> 2.46.0
Date: Mon, 19 Oct 2026 10:20:04 +0000
Message-ID: <575814.c6264967371@nixpkgs.nixlore.dev>
In-Reply-To: <575814@nixpkgs.nixlore.dev>
References: <575814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575814#issuecomment-6264967371
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575814`
Commit: [`753ee7acec3d28f513942810d60e38edd8dd9aaa`](https://github.com/NixOS/nixpkgs/commit/753ee7acec3d28f513942810d60e38edd8dd9aaa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/753ee7acec3d28f513942810d60e38edd8dd9aaa..pull/575814/head))
Merge: [`e010a37c45bff0669d9f8b2a2f0b93cab7ceaf2c`](https://github.com/NixOS/nixpkgs/commit/e010a37c45bff0669d9f8b2a2f0b93cab7ceaf2c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39234974156/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/672i5rbmk9nxdlr756ma5a7bjjvzz322-dua-2.46.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y2d21v8vywzpqq77amhzc40sbj88i4zx-dua-2.46.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/43n7w9wnv8kxhk9b6m9x34kmsx498i3k-dua-2.46.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dua
