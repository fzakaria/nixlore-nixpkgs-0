From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabase: 0.65.6 -> 0.65.8
Date: Sat, 31 Oct 2026 06:13:08 +0000
Message-ID: <556675.c6539952060@nixpkgs.nixlore.dev>
In-Reply-To: <556675@nixpkgs.nixlore.dev>
References: <556675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556675#issuecomment-6539952060
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 556675`
Commit: [`3ca367b98e515518e26b017896811b8ecd4d51ef`](https://github.com/NixOS/nixpkgs/commit/3ca367b98e515518e26b017896811b8ecd4d51ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ca367b98e515518e26b017896811b8ecd4d51ef..pull/556675/head))
Merge: [`87730630f4bd817f24fece4beeb68837f2543628`](https://github.com/NixOS/nixpkgs/commit/87730630f4bd817f24fece4beeb68837f2543628)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41174958174/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6n0wigjl98h103zf2ypph39lmcacnaql-metabase-0.65.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sf7d8cj7xx67afadxnbav2mjgsihdzlw-metabase-0.65.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qk274a74lss95j0pc7gwwj8sk6znhmss-metabase-0.65.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- metabase

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- metabase

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- metabase
