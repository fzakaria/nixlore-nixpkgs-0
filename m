From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazyjira: init at 2.19.2
Date: Wed, 21 Oct 2026 05:05:53 +0000
Message-ID: <504570.c6308511742@nixpkgs.nixlore.dev>
In-Reply-To: <504570@nixpkgs.nixlore.dev>
References: <504570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504570#issuecomment-6308511742
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 504570`
Commit: [`b8a3b41fa940b52a72d8c4092a50ad7da0a29b9e`](https://github.com/NixOS/nixpkgs/commit/b8a3b41fa940b52a72d8c4092a50ad7da0a29b9e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8a3b41fa940b52a72d8c4092a50ad7da0a29b9e..pull/504570/head))
Merge: [`109327e5827b4bd67de81dfb61b2686c2ec4c194`](https://github.com/NixOS/nixpkgs/commit/109327e5827b4bd67de81dfb61b2686c2ec4c194)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39547057605/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yk46jj7zkc3y0zk7finr7k2cyglna7v8-lazyjira-2.19.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3cm1zid5mwcb04i2ngyqxmb2gzh9dyii-lazyjira-2.19.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xdwxq84k22w3gphg3k6sczjqcwjssz8d-lazyjira-2.19.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lazyjira

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lazyjira

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lazyjira
