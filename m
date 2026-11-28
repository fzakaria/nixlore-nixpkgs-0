From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-judge: 1.14.1 -> 1.14.2
Date: Sat, 28 Nov 2026 12:18:20 +0000
Message-ID: <594537.c7239134675@nixpkgs.nixlore.dev>
In-Reply-To: <594537@nixpkgs.nixlore.dev>
References: <594537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594537#issuecomment-7239134675
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594537`
Commit: [`ab0987d34550463f6128e216a828eefbc472982d`](https://github.com/NixOS/nixpkgs/commit/ab0987d34550463f6128e216a828eefbc472982d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab0987d34550463f6128e216a828eefbc472982d..pull/594537/head))
Merge: [`8a38a9d661f3272e5fd288ecc9c9c82b6fff1509`](https://github.com/NixOS/nixpkgs/commit/8a38a9d661f3272e5fd288ecc9c9c82b6fff1509)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46143415904/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4kjrxr1rrmn08z0gz7kglgw637is8s15-go-judge-1.14.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lx44qy8b8p1s0f6p4vdr3y8b6nxjsywy-go-judge-1.14.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qi2wx28cgzb3nch2pj9k81ybkhanya6r-go-judge-1.14.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- go-judge

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-judge

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-judge
