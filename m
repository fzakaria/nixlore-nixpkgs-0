From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Sun, 23 Aug 2026 21:35:30 +0000
Message-ID: <552262.c5388589738@nixpkgs.nixlore.dev>
In-Reply-To: <552262@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#issuecomment-5388589738
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 552262`
Commit: [`401b4d033ec641009f0deda5a200713b333715aa`](https://github.com/NixOS/nixpkgs/commit/401b4d033ec641009f0deda5a200713b333715aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/401b4d033ec641009f0deda5a200713b333715aa..pull/552262/head))
Merge: [`e8b5ddd429d739d655ba7b9bbfb8b628788a6eec`](https://github.com/NixOS/nixpkgs/commit/e8b5ddd429d739d655ba7b9bbfb8b628788a6eec)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/32666781066/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/iqzjdnmf1nmq4br05603pyhbfdvs5vy5-oh-my-pi-17.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/lyhpz27vzs74w6bc94sqrwbgpqc8ph6c-oh-my-pi-17.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/1f960ip4awf3i8zasafpvgnn38prsl58-oh-my-pi-17.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oh-my-pi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oh-my-pi

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- oh-my-pi
