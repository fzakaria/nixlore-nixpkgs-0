From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utpm: 0.3.0 -> 0.4.1
Date: Sun, 25 Oct 2026 10:33:49 +0000
Message-ID: <577597.c6396556464@nixpkgs.nixlore.dev>
In-Reply-To: <577597@nixpkgs.nixlore.dev>
References: <577597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577597#issuecomment-6396556464
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577597`
Commit: [`a3e32eff88a83b965de27f576e2578dc8a65007a`](https://github.com/NixOS/nixpkgs/commit/a3e32eff88a83b965de27f576e2578dc8a65007a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3e32eff88a83b965de27f576e2578dc8a65007a..pull/577597/head))
Merge: [`8f07e59185f7db69ac303c95ae76321bc4361d31`](https://github.com/NixOS/nixpkgs/commit/8f07e59185f7db69ac303c95ae76321bc4361d31)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40184489965/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x3ac1864kmyg3spig0jjw9xhjb6rzlkn-utpm-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/90kj79rxib6va3sgc7c0flhdc0mqmjfx-utpm-0.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- utpm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- utpm

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- utpm
