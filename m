From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-optimize-level-2: 0.3.4-unstable-2022-04-05 -> 0.4.0-unstable-2026-05-12
Date: Sat, 31 Oct 2026 04:10:34 +0000
Message-ID: <521836.c6538832651@nixpkgs.nixlore.dev>
In-Reply-To: <521836@nixpkgs.nixlore.dev>
References: <521836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521836#issuecomment-6538832651
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 521836 --eval local`
Commit: [`39e11ac362bf049a6597bd178624583168824ff6`](https://github.com/NixOS/nixpkgs/commit/39e11ac362bf049a6597bd178624583168824ff6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/39e11ac362bf049a6597bd178624583168824ff6..pull/521836/head))
Merge: [`9e04892586d568c0dd06f1109a2a17905bf9082f`](https://github.com/NixOS/nixpkgs/commit/9e04892586d568c0dd06f1109a2a17905bf9082f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41163910297/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/473b6hp2pxsyybqksxk5pisriw5qn7kj-elm-optimize-level-2-0.4.0-unstable-2026-05-12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2323g81qr313l7aczjg3381ayhxn73lq-elm-optimize-level-2-0.4.0-unstable-2026-05-12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a3cw78zrrmjflb63sbcg6ajyifxws8di-elm-optimize-level-2-0.4.0-unstable-2026-05-12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- elmPackages.elm-optimize-level-2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- elmPackages.elm-optimize-level-2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- elmPackages.elm-optimize-level-2
