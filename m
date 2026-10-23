From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontc: 0.6.0 -> 1.0.0
Date: Fri, 23 Oct 2026 00:30:15 +0000
Message-ID: <561215.c6354433446@nixpkgs.nixlore.dev>
In-Reply-To: <561215@nixpkgs.nixlore.dev>
References: <561215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561215#issuecomment-6354433446
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561215`
Commit: [`d12e68b0f3ce4abf12a5567a81380ee618cf5902`](https://github.com/NixOS/nixpkgs/commit/d12e68b0f3ce4abf12a5567a81380ee618cf5902) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d12e68b0f3ce4abf12a5567a81380ee618cf5902..pull/561215/head))
Merge: [`bd91e7f7f0fb289fa4d06b471e87e4f0f5cfeeb2`](https://github.com/NixOS/nixpkgs/commit/bd91e7f7f0fb289fa4d06b471e87e4f0f5cfeeb2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39877118874/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vvywzrgq0xhlrjqr31pgq3p0nf3pndfq-googlesans-code-7.001 \
  /nix/store/zmxlp61bd9az74wnlnqx606mrg4r32jn-fontc-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ly09zn6mkfris7frjqj3n7ygybh4ph4h-fontc-1.0.0 \
  /nix/store/z8kaa82642k678jai32mapvhcis458g1-googlesans-code-7.001
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x4bdiq2q3vrn8kzmnpx21mjcl9fjw0j0-googlesans-code-7.001 \
  /nix/store/y3ppr4jf4x9qrbm7y7n9rpv9rpn15k8x-fontc-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fontc
- googlesans-code

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fontc
- googlesans-code

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- fontc
- googlesans-code
