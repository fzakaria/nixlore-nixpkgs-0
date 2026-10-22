From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycast: 0.10.3-beta.72 -> 0.11.13-beta.111
Date: Thu, 22 Oct 2026 06:25:52 +0000
Message-ID: <570330.c6334286902@nixpkgs.nixlore.dev>
In-Reply-To: <570330@nixpkgs.nixlore.dev>
References: <570330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570330#issuecomment-6334286902
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570330`
Commit: [`74ad53defb2e7c93484483480d7959622230f223`](https://github.com/NixOS/nixpkgs/commit/74ad53defb2e7c93484483480d7959622230f223) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74ad53defb2e7c93484483480d7959622230f223..pull/570330/head))
Merge: [`858e08f2e28f8ed58163fcc3e47baebc2d62ccd2`](https://github.com/NixOS/nixpkgs/commit/858e08f2e28f8ed58163fcc3e47baebc2d62ccd2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39573949544/attempts/2

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3wrv5d9a23jx85yj1qcxy4gcqs6275rr-tinycast-0.11.13-beta.111
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tinycast
