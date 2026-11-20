From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] committed: 1.1.11 -> 1.1.12
Date: Fri, 20 Nov 2026 21:04:44 +0000
Message-ID: <590771.c7050585533@nixpkgs.nixlore.dev>
In-Reply-To: <590771@nixpkgs.nixlore.dev>
References: <590771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590771#issuecomment-7050585533
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590771`
Commit: [`28bd4df91ba06ac5606b210adccbdc3b004a1acd`](https://github.com/NixOS/nixpkgs/commit/28bd4df91ba06ac5606b210adccbdc3b004a1acd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/28bd4df91ba06ac5606b210adccbdc3b004a1acd..pull/590771/head))
Merge: [`5a5e163910458616c10d792ad825df89b618d654`](https://github.com/NixOS/nixpkgs/commit/5a5e163910458616c10d792ad825df89b618d654)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44815655380/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mnc7js3d2p7i1zdj3x2q4bp12mfh7ljl-committed-1.1.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1lfwxwrpzmmh84f50dn77hhcg30pqzgn-committed-1.1.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jwz76lh7xcgr2jr8mm3x6y6byw8g42kw-committed-1.1.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- committed

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- committed

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- committed
