From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lifecycled: 3.6.0 -> 3.7.1
Date: Sun, 25 Oct 2026 10:38:54 +0000
Message-ID: <577402.c6396602944@nixpkgs.nixlore.dev>
In-Reply-To: <577402@nixpkgs.nixlore.dev>
References: <577402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577402#issuecomment-6396602944
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577402`
Commit: [`3f5477e6fa6f8443dfcf6b32df3fb5af0c0b257f`](https://github.com/NixOS/nixpkgs/commit/3f5477e6fa6f8443dfcf6b32df3fb5af0c0b257f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f5477e6fa6f8443dfcf6b32df3fb5af0c0b257f..pull/577402/head))
Merge: [`9f80bc121ce3e7004182bbf88106f9aaa4155075`](https://github.com/NixOS/nixpkgs/commit/9f80bc121ce3e7004182bbf88106f9aaa4155075)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40185321098/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/64s53j1i7zfaaa8w6xfx9szwai7q379y-lifecycled-3.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n2adgnx1iq0p243xcawhd9vzd1s3lvzb-lifecycled-3.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lifecycled

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lifecycled

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- lifecycled
