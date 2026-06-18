From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Thu, 18 Jun 2026 02:29:58 +0000
Message-ID: <532842.c4737293743@nixpkgs.nixlore.dev>
In-Reply-To: <532842@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#issuecomment-4737293743
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`844ab1c`](https://github.com/Defelo/nixpkgs-review-gha/commit/844ab1c54c7b3c8d96fcf2c4c82185e2f2634d98))

Command: `nixpkgs-review pr 532842`
Commit: [`3ce7070b28eebcbbdf8407375a6c5cce13ab65a0`](https://github.com/NixOS/nixpkgs/commit/3ce7070b28eebcbbdf8407375a6c5cce13ab65a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ce7070b28eebcbbdf8407375a6c5cce13ab65a0..pull/532842/head))
Merge: [`0816b89e5ddaa3d077c7d3df563adf721ad8c101`](https://github.com/NixOS/nixpkgs/commit/0816b89e5ddaa3d077c7d3df563adf721ad8c101)

Logs: https://github.com/jchw-forks/nixpkgs-review-gha/actions/runs/27731070754/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/fs2sa49kyfmisjsd6nm6vxhara12b919-lore-0.8.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/lc6p8ljg32jz94y8xc6h1vhgavpnsis7-lore-0.8.3
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/8b7riclbahcc1wq5x4ml4ddlkcyv33jj-lore-0.8.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/xv1bl9sxjcdqyhyh67ziy9ngm1icwd6i-lore-0.8.3
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- lore

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- lore

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lore

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lore
