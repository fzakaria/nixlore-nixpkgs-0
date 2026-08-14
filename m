From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lue: 0.4.0 -> 0.5.0
Date: Fri, 14 Aug 2026 09:42:16 +0000
Message-ID: <552602.c5291871719@nixpkgs.nixlore.dev>
In-Reply-To: <552602@nixpkgs.nixlore.dev>
References: <552602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552602#issuecomment-5291871719
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 552602`
Commit: [`b83a886b32b353f13a5344618564a8e47cc716e5`](https://github.com/NixOS/nixpkgs/commit/b83a886b32b353f13a5344618564a8e47cc716e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b83a886b32b353f13a5344618564a8e47cc716e5..pull/552602/head))
Merge: [`7f32877cb28db0d21dd68a8917ac6a6df54644f3`](https://github.com/NixOS/nixpkgs/commit/7f32877cb28db0d21dd68a8917ac6a6df54644f3)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/31788788661/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wwl6jvrxryh2pi2vbc3bn5qj3dgphxmv-lue-0.5.0-dist \
  /nix/store/cr35n7d6fgjp3qk61byi8nyfibdxcxyk-lue-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xfd9y6bxrxzqfqa81fsgv3ajpncp6nq0-lue-0.5.0-dist \
  /nix/store/gzka3flxqn0hc5l060bpgixim5spi12g-lue-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i70ngvpgf9kh3np7xpn81dni5svxkbri-lue-0.5.0 \
  /nix/store/aarq4a8wwbf0sax7syfxk83b845dsgnd-lue-0.5.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- lue

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- lue

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- lue
