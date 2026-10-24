From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yggdrasil: 0.5.14 -> 0.5.15
Date: Sat, 24 Oct 2026 23:10:27 +0000
Message-ID: <578426.c6390718679@nixpkgs.nixlore.dev>
In-Reply-To: <578426@nixpkgs.nixlore.dev>
References: <578426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578426#issuecomment-6390718679
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578426`
Commit: [`f0abdd6d6175dc1d2b435340d28cd14d4f84873f`](https://github.com/NixOS/nixpkgs/commit/f0abdd6d6175dc1d2b435340d28cd14d4f84873f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0abdd6d6175dc1d2b435340d28cd14d4f84873f..pull/578426/head))
Merge: [`95fed0c91ebddf8d62c158df5869be8910b24a3e`](https://github.com/NixOS/nixpkgs/commit/95fed0c91ebddf8d62c158df5869be8910b24a3e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40139213392/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m741373ivb9xk0q0va5ark8brylafv73-yggdrasil-0.5.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/851a92azrc7zvfnyv21gq6m5az3dwf0r-yggdrasil-0.5.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yggdrasil

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yggdrasil

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- yggdrasil
