From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspecbleach: 0.3.1 -> 0.4.1
Date: Wed, 21 Oct 2026 22:14:19 +0000
Message-ID: <567954.c6327721003@nixpkgs.nixlore.dev>
In-Reply-To: <567954@nixpkgs.nixlore.dev>
References: <567954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567954#issuecomment-6327721003
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567954`
Commit: [`48616b5a1c5ddf02bc8bb93031b8f81bfb2f5c17`](https://github.com/NixOS/nixpkgs/commit/48616b5a1c5ddf02bc8bb93031b8f81bfb2f5c17) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48616b5a1c5ddf02bc8bb93031b8f81bfb2f5c17..pull/567954/head))
Merge: [`f5c25317ac3d5c86e9a495abe357984cc79e94e4`](https://github.com/NixOS/nixpkgs/commit/f5c25317ac3d5c86e9a495abe357984cc79e94e4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39683955419/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/li7rnf144xwrnxwbs3h0khg915vw77qj-libspecbleach-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/897j69ld3jp7r3jdrp4xcgkdffb1x6xj-libspecbleach-0.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jjxi4p3c26l28rz9qdmyj3fbyazzp623-libspecbleach-0.4.1
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- noise-repellent

  :white_check_mark: 1 package built:

- libspecbleach

---
### `aarch64-linux`

  :x: 1 package failed to build:

- noise-repellent

  :white_check_mark: 1 package built:

- libspecbleach

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libspecbleach
