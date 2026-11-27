From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbld: 0.49.2 -> 0.50.0
Date: Fri, 27 Nov 2026 22:22:30 +0000
Message-ID: <594324.c7229274229@nixpkgs.nixlore.dev>
In-Reply-To: <594324@nixpkgs.nixlore.dev>
References: <594324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594324#issuecomment-7229274229
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594324`
Commit: [`9e6499996f78f5129b9f5ae9e51d64b3114fbec2`](https://github.com/NixOS/nixpkgs/commit/9e6499996f78f5129b9f5ae9e51d64b3114fbec2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e6499996f78f5129b9f5ae9e51d64b3114fbec2..pull/594324/head))
Merge: [`aec1715ffb43f221309f606050f4e2317da2c195`](https://github.com/NixOS/nixpkgs/commit/aec1715ffb43f221309f606050f4e2317da2c195)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46075732856/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nl6w22fzgq46lcgav3hvsvm9x9hkqi2k-kbld-0.50.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lqfllwnhbyac1cd6z0cx6rpnw1rmriv1-kbld-0.50.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5ha5bfpl57p4sblhnkq5pdf7z4k7fak9-kbld-0.50.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kbld

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kbld

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kbld
