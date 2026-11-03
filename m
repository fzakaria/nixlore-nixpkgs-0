From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-scrobbler: 0.19.2 -> 0.20.3
Date: Tue, 03 Nov 2026 08:41:32 +0000
Message-ID: <581687.c6599142042@nixpkgs.nixlore.dev>
In-Reply-To: <581687@nixpkgs.nixlore.dev>
References: <581687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581687#issuecomment-6599142042
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581687`
Commit: [`e420d56eec81efa3e357f36d66e1fb63a1c31ef6`](https://github.com/NixOS/nixpkgs/commit/e420d56eec81efa3e357f36d66e1fb63a1c31ef6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e420d56eec81efa3e357f36d66e1fb63a1c31ef6..pull/581687/head))
Merge: [`6f5daa000687e751e2bc377a3ae79888465f24a9`](https://github.com/NixOS/nixpkgs/commit/6f5daa000687e751e2bc377a3ae79888465f24a9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41603340449/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q8r1mllv11fjqhz5r0pxv95mlmgb621n-multi-scrobbler-0.20.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nwfgxsw5rnh3d6kl90h3fv8pi0h74mbq-multi-scrobbler-0.20.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sh3jcygan9wsz06lldbf20wc1xvbv38f-multi-scrobbler-0.20.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- multi-scrobbler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- multi-scrobbler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- multi-scrobbler
