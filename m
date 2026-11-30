From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] y509: 1.18.0 -> 1.19.0
Date: Mon, 30 Nov 2026 05:34:28 +0000
Message-ID: <595317.c7269796811@nixpkgs.nixlore.dev>
In-Reply-To: <595317@nixpkgs.nixlore.dev>
References: <595317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595317#issuecomment-7269796811
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130053428.ujnG8mCkrqehtFZllC5VTTZ7e5PaduMjYHe6FEnHDbA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595317`
Commit: [`74cb5b5a316dcd36b7f10fb3673a6bfed7dc0255`](https://github.com/NixOS/nixpkgs/commit/74cb5b5a316dcd36b7f10fb3673a6bfed7dc0255) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74cb5b5a316dcd36b7f10fb3673a6bfed7dc0255..pull/595317/head))
Merge: [`4d51b184d05bed05094c09bebe5975326b25bac0`](https://github.com/NixOS/nixpkgs/commit/4d51b184d05bed05094c09bebe5975326b25bac0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46357046731/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kfjwfbgmhxa47irwmrgllw0ll1mmkxn3-y509-1.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lrppc24ggmfpab1qbywa8lh7qip3zln2-y509-1.17.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4nzyn6s643g8wljlj118557dvsd143j4-y509-1.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- y509

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- y509

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- y509
