From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cocoon: 0.13 -> 0.13.2
Date: Mon, 19 Oct 2026 10:45:01 +0000
Message-ID: <575796.c6265398746@nixpkgs.nixlore.dev>
In-Reply-To: <575796@nixpkgs.nixlore.dev>
References: <575796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575796#issuecomment-6265398746
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575796`
Commit: [`34033ffab79d34c87c2805fe51cf3cad7542a11b`](https://github.com/NixOS/nixpkgs/commit/34033ffab79d34c87c2805fe51cf3cad7542a11b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/34033ffab79d34c87c2805fe51cf3cad7542a11b..pull/575796/head))
Merge: [`2cc180d0461d48a9d689f8956d8a68048e50a378`](https://github.com/NixOS/nixpkgs/commit/2cc180d0461d48a9d689f8956d8a68048e50a378)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39238659569/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/61n03566wixrd8mg12m7isfb1xsl3hxx-cocoon-0.13.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s0sl3kv2aby8wjjbfp7whd5vjv0963xj-cocoon-0.13.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cocoon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cocoon

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cocoon
