From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfrida-core: 17.24.3 -> 17.26.2
Date: Wed, 11 Nov 2026 14:13:08 +0000
Message-ID: <584636.c6798135683@nixpkgs.nixlore.dev>
In-Reply-To: <584636@nixpkgs.nixlore.dev>
References: <584636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584636#issuecomment-6798135683
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584636`
Commit: [`8b36d2e7230dfd0cc28b2847b378121b0f44b42e`](https://github.com/NixOS/nixpkgs/commit/8b36d2e7230dfd0cc28b2847b378121b0f44b42e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b36d2e7230dfd0cc28b2847b378121b0f44b42e..pull/584636/head))
Merge: [`c9c956111a85c66b7805ed00e6dffcbe87ea21ea`](https://github.com/NixOS/nixpkgs/commit/c9c956111a85c66b7805ed00e6dffcbe87ea21ea)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43035261414/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wpjbsvnmmn3snfb6mr30xp6f9qj6ms91-libfrida-core-17.26.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dv9d6ml3r84viv02yhyagc14dqc2xqpw-libfrida-core-17.26.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w228yjj36rdd9riib2yd2m95dv0d6n8i-libfrida-core-17.26.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- libfrida-core

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- libfrida-core

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libfrida-core
