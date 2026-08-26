From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimi-code: init at 2.4.0
Date: Wed, 26 Aug 2026 20:01:02 +0000
Message-ID: <556629.c5430435079@nixpkgs.nixlore.dev>
In-Reply-To: <556629@nixpkgs.nixlore.dev>
References: <556629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556629#issuecomment-5430435079
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 556629`
Commit: [`f2dba03c46af225eaf8a1ac7ecc31d71968b863d`](https://github.com/NixOS/nixpkgs/commit/f2dba03c46af225eaf8a1ac7ecc31d71968b863d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2dba03c46af225eaf8a1ac7ecc31d71968b863d..pull/556629/head))
Merge: [`09b765bffecbcc691a59fc943368a4eed6560685`](https://github.com/NixOS/nixpkgs/commit/09b765bffecbcc691a59fc943368a4eed6560685)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/33007268019/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6z2k9g28igydi58spgizlq1y4qwfrzha-kimi-code-0.38.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ivga3gvnjf4mgc5lid9qaary59q1hygi-kimi-code-0.38.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ylw6fmp5x87nmcjnz5p23s939v362ial-kimi-code-0.38.0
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
