From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimi-code: init at 2.4.0
Date: Fri, 20 Nov 2026 21:42:00 +0000
Message-ID: <556629.c7051303634@nixpkgs.nixlore.dev>
In-Reply-To: <556629@nixpkgs.nixlore.dev>
References: <556629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556629#issuecomment-7051303634
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 556629`
Commit: [`ad4eae0713c20edf1d7974e8851b4d3b2b90602c`](https://github.com/NixOS/nixpkgs/commit/ad4eae0713c20edf1d7974e8851b4d3b2b90602c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad4eae0713c20edf1d7974e8851b4d3b2b90602c..pull/556629/head))
Merge: [`1b94cc21f90f0976b306bd2fc52881e8f804f4e9`](https://github.com/NixOS/nixpkgs/commit/1b94cc21f90f0976b306bd2fc52881e8f804f4e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44820103731/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/akfan7311k7qk8spshbrlazd19diw341-kimi-code-2.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mx568lg20zm91453b1m2aal070qzdzaj-kimi-code-2.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9iswsv2a4fzw8aciy52wsnlwfsl6pfks-kimi-code-2.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kimi-code

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kimi-code

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kimi-code
