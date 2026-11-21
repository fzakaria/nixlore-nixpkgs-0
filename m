From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck: 1.70.0 -> 1.70.1
Date: Sat, 21 Nov 2026 22:32:22 +0000
Message-ID: <591342.c7070251646@nixpkgs.nixlore.dev>
In-Reply-To: <591342@nixpkgs.nixlore.dev>
References: <591342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591342#issuecomment-7070251646
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591342`
Commit: [`7c4f789fa8edf1be66108a293aa141c06ea4ecc5`](https://github.com/NixOS/nixpkgs/commit/7c4f789fa8edf1be66108a293aa141c06ea4ecc5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c4f789fa8edf1be66108a293aa141c06ea4ecc5..pull/591342/head))
Merge: [`26c381624c810dfebde0dc9b8dbe9948e9ff0447`](https://github.com/NixOS/nixpkgs/commit/26c381624c810dfebde0dc9b8dbe9948e9ff0447)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44955526954/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b2fr95hxinzqjva803cah696sa2c8xz0-deck-1.70.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8dbqnq55i90wc4i6vamd7hf7j2j9pg8b-deck-1.70.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ccpj78r1hj9jmxzvny4r8r6dfsghrn0a-deck-1.70.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- deck

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- deck

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- deck
