From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sat, 27 Jun 2026 17:47:35 +0000
Message-ID: <532842.c4819826423@nixpkgs.nixlore.dev>
In-Reply-To: <532842@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#issuecomment-4819826423
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 532842`
Commit: [`ef0b0b5e57a91e2fac1fc8a0ee3ed5855394b792`](https://github.com/NixOS/nixpkgs/commit/ef0b0b5e57a91e2fac1fc8a0ee3ed5855394b792) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ef0b0b5e57a91e2fac1fc8a0ee3ed5855394b792..pull/532842/head))
Merge: [`98aafdb011993698f3387231d08ae85e6816c30f`](https://github.com/NixOS/nixpkgs/commit/98aafdb011993698f3387231d08ae85e6816c30f)

Logs: https://github.com/jchw-forks/nixpkgs-review-gha/actions/runs/28295825023/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/jay7y8x3c1fyajwlrfx3w7vmk2j40qc2-lore-0.8.4 \
  /nix/store/gchbnp2lg5kblsfhqpwxa0cyp5vb7kn9-lore-0.8.4-lib
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/njw7icv957c57hbi5ji2w9zaqb1ni7hk-lore-0.8.4 \
  /nix/store/j24v0snkw0w9qrjfq93s0azdx3bzlnv5-lore-0.8.4-lib
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/w6ybjzmjyp4mrdzprh9xbxl3l4d46l49-lore-0.8.4 \
  /nix/store/8qbl1wcpl53ax6n5ic4gi5anc12j2360-lore-0.8.4-lib
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/scgrm4sbgczn21qjwljlm684926rs6wc-lore-0.8.4 \
  /nix/store/c8q6y3g3shp06yf2yqqwlqjn5vqrv1aw-lore-0.8.4-lib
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
