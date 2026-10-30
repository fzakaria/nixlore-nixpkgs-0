From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verifpal: 1.6.1 -> 1.6.9
Date: Fri, 30 Oct 2026 18:33:58 +0000
Message-ID: <570481.c6530599202@nixpkgs.nixlore.dev>
In-Reply-To: <570481@nixpkgs.nixlore.dev>
References: <570481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570481#issuecomment-6530599202
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 570481`
Commit: [`8a0d1dfa988a57997cf2cb8a14135a08e4af8037`](https://github.com/NixOS/nixpkgs/commit/8a0d1dfa988a57997cf2cb8a14135a08e4af8037) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a0d1dfa988a57997cf2cb8a14135a08e4af8037..pull/570481/head))
Merge: [`15619f1c4d84b812c322999a1ab01463a92485bf`](https://github.com/NixOS/nixpkgs/commit/15619f1c4d84b812c322999a1ab01463a92485bf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41098885545/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w2mz8n6fk8qnian14s4l5qdg6yycdwc0-verifpal-1.6.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kn444r7rh8gn0ndq5j8qww27dh780qpq-verifpal-1.6.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- verifpal

---
### `aarch64-linux`

  :x: 1 package failed to build:

- verifpal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- verifpal
