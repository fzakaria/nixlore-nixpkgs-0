From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: re-add
Date: Sat, 07 Nov 2026 15:27:10 +0000
Message-ID: <584534.c6708986241@nixpkgs.nixlore.dev>
In-Reply-To: <584534@nixpkgs.nixlore.dev>
References: <584534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584534#issuecomment-6708986241
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 584534`
Commit: [`f9b44bb14af83919dd3e79a01a97330d550ab0c3`](https://github.com/NixOS/nixpkgs/commit/f9b44bb14af83919dd3e79a01a97330d550ab0c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f9b44bb14af83919dd3e79a01a97330d550ab0c3..pull/584534/head))
Merge: [`12d9af6629fb20837ce56895d506abb50a09a870`](https://github.com/NixOS/nixpkgs/commit/12d9af6629fb20837ce56895d506abb50a09a870)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/42386046764/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/as2i6dsmf1vxd5mbff0b4z1ags37v2sg-brave-1.99.55 \
  /nix/store/nmzily0bmwx86nwy57bfvy3w7vah54pz-brave-origin-1.99.55
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/ndhz9q325scs5a3jlc2p755c6x73zp7c-brave-1.99.55 \
  /nix/store/a8fk5k1wl3gsc6q9rn8r8hk72nmf8a4r-brave-origin-1.99.55
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/7ra1didm461f15x0iswdw9vgk7f4drbr-brave-origin-1.99.55 \
  /nix/store/yb5nbk0yj7vhb96rdnyjswchs76vn57r-brave-1.99.55
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools

  :white_check_mark: 2 packages built:

- brave
- brave-origin

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- brave
- brave-origin

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- brave
- brave-origin
