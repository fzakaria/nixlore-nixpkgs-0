From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] Nextcloud updates
Date: Tue, 15 Sep 2026 11:59:10 +0000
Message-ID: <563307.c5679787604@nixpkgs.nixlore.dev>
In-Reply-To: <563307@nixpkgs.nixlore.dev>
References: <563307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563307#issuecomment-5679787604
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 563307`
Commit: [`3c33b91b0228b84cdfb9013bad4ccd4980595e0e`](https://github.com/NixOS/nixpkgs/commit/3c33b91b0228b84cdfb9013bad4ccd4980595e0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c33b91b0228b84cdfb9013bad4ccd4980595e0e..pull/563307/head))
Merge: [`a0105dfaa1f6cf44d9ab3630940735007479b6aa`](https://github.com/NixOS/nixpkgs/commit/a0105dfaa1f6cf44d9ab3630940735007479b6aa)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/34965896869/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/bwd60isdfbmz1jjksxaagx1nrqasm9dz-nextcloud-33.0.9 \
  /nix/store/drdjmys1zxas5vjl77wdr1a1iynqxnmr-nextcloud-34.0.4 \
  /nix/store/rfzggnhfpc577qnjrpqjfmwyxvl8bayk-nextcloud-32.0.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/hri20vkaqmfibp3m9qbz0xcmsraxnm3r-nextcloud-33.0.9 \
  /nix/store/3s504h0lwmkbrl1scpc18w85i9jkfl86-nextcloud-32.0.15 \
  /nix/store/zfnr2hjlgwjxj7hdyyn825gdfi9pxkx8-nextcloud-34.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- nextcloud32
- nextcloud33
- nextcloud34

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- nextcloud32
- nextcloud34
- nextcloud33

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
