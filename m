From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yle-dl: 20260716 -> 20261002
Date: Wed, 21 Oct 2026 11:54:51 +0000
Message-ID: <569552.c6315276492@nixpkgs.nixlore.dev>
In-Reply-To: <569552@nixpkgs.nixlore.dev>
References: <569552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569552#issuecomment-6315276492
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569552`
Commit: [`24ee8b576cda98dfd328d2a3ddddde76b1b76b2e`](https://github.com/NixOS/nixpkgs/commit/24ee8b576cda98dfd328d2a3ddddde76b1b76b2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24ee8b576cda98dfd328d2a3ddddde76b1b76b2e..pull/569552/head))
Merge: [`6d6dc5a186a7fe8990f2474838d528a67a21536a`](https://github.com/NixOS/nixpkgs/commit/6d6dc5a186a7fe8990f2474838d528a67a21536a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39594869580/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g3pczzib2f8wvwa5zh5mks0bgh0qhjl8-yle-dl-20261002-dist \
  /nix/store/sy4crk3157b36g5ykcapv1qfvxvsi9r3-yle-dl-20261002
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yjfl9cj6xan79zivm9l5v5dgf5yxf1hi-yle-dl-20261002-dist \
  /nix/store/q98dcpirs0lfynz4jhzywpcp19nm4aqj-yle-dl-20261002
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/63ga0kgxsiq1kxqw8dix3kff0f72k98y-yle-dl-20261002 \
  /nix/store/mrgzinac8spq6mdfl7jhs3qnd1fcvqf2-yle-dl-20261002-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yle-dl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yle-dl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yle-dl
