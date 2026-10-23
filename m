From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 13.0.0 -> 13.3.1
Date: Fri, 23 Oct 2026 22:36:54 +0000
Message-ID: <576416.c6376113016@nixpkgs.nixlore.dev>
In-Reply-To: <576416@nixpkgs.nixlore.dev>
References: <576416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576416#issuecomment-6376113016
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576416`
Commit: [`bf3bba8c236169e9b7c9d21c7375b1c132495d6c`](https://github.com/NixOS/nixpkgs/commit/bf3bba8c236169e9b7c9d21c7375b1c132495d6c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf3bba8c236169e9b7c9d21c7375b1c132495d6c..pull/576416/head))
Merge: [`d32b8d1d2d29dff3a1eacdadfe00167572ee265e`](https://github.com/NixOS/nixpkgs/commit/d32b8d1d2d29dff3a1eacdadfe00167572ee265e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40033932624/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c5pwzk77ag2wklysmhz2v8lv4mjkhnym-insomnia-13.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/flxb3m60svrbhcqriq6dyqr5q5zc9qfa-insomnia-13.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- insomnia

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- insomnia
