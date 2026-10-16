From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: 0.6.0 -> 0.7.1
Date: Fri, 16 Oct 2026 19:15:39 +0000
Message-ID: <574903.c6222896933@nixpkgs.nixlore.dev>
In-Reply-To: <574903@nixpkgs.nixlore.dev>
References: <574903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574903#issuecomment-6222896933
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 574903`
Commit: [`90c5db29900b3cbae29e654679dd4eadd1f14eca`](https://github.com/NixOS/nixpkgs/commit/90c5db29900b3cbae29e654679dd4eadd1f14eca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90c5db29900b3cbae29e654679dd4eadd1f14eca..pull/574903/head))
Merge: [`79e4dc51e655eb0d119752b621cd9716807e0313`](https://github.com/NixOS/nixpkgs/commit/79e4dc51e655eb0d119752b621cd9716807e0313)

Logs: https://github.com/jchw-forks/nixpkgs-review-gha/actions/runs/38950717059/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/z7zw15ij1p8cspi9zf0zxjri3kkcvzq1-ruffle-0.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/jkkpaw1vkj9rflbr4nrm4x5mslqm3005-ruffle-0.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/j3xh113k9grvr28vjbzg93xgd89adfpx-ruffle-0.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ruffle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ruffle

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ruffle
