From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.firecrawl-py: 2.8.0 -> 4.38.0
Date: Sat, 22 Aug 2026 19:30:23 +0000
Message-ID: <555481.c5382200596@nixpkgs.nixlore.dev>
In-Reply-To: <555481@nixpkgs.nixlore.dev>
References: <555481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555481#issuecomment-5382200596
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 555481`
Commit: [`8683d229983ea892a5fa4e202844063a1f6d9fc8`](https://github.com/NixOS/nixpkgs/commit/8683d229983ea892a5fa4e202844063a1f6d9fc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8683d229983ea892a5fa4e202844063a1f6d9fc8..pull/555481/head))
Merge: [`8f07e897bfb9e6905021252086728184f481a616`](https://github.com/NixOS/nixpkgs/commit/8f07e897bfb9e6905021252086728184f481a616)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/32593643151/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/pzfg0mb0qni0x29hhl7llwn16sfnvd2r-python3.13-firecrawl-py-4.38.0 \
  /nix/store/j22cvfvyaaqmxd64wkynd2kphckm47hy-python3.13-firecrawl-py-4.38.0-dist \
  /nix/store/3nzjq7hrfddizqx0zf3l1fsidnyakjz3-python3.14-firecrawl-py-4.38.0-dist \
  /nix/store/3xmmcbhwbsa0z5qqdznac2rl73a21png-python3.14-firecrawl-py-4.38.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/drqb6l71m583hsv6yzwqr2bf1sqg23sl-python3.14-firecrawl-py-4.38.0-dist \
  /nix/store/r371l8y5y6i2qnf1bqm1jyv8s4ph1ywz-python3.13-firecrawl-py-4.38.0 \
  /nix/store/06zwmf24jyd32c2sf01iwhv8a7iyhlip-python3.14-firecrawl-py-4.38.0 \
  /nix/store/v852zzsln6kk4n6k74xb54rcvfl1vs5z-python3.13-firecrawl-py-4.38.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/i1m09fvxcbbypvpzvayjrv0cq8a47fx6-python3.14-firecrawl-py-4.38.0 \
  /nix/store/8bqvz0zb1mgw7jpvyj957sxv0qzhj2kk-python3.14-firecrawl-py-4.38.0-dist \
  /nix/store/z5vvr9cqcs5d98h966c1ijkx80w51ycg-python3.13-firecrawl-py-4.38.0 \
  /nix/store/9ip0jgph9ws44j0f2bws5f20ip0j9wf9-python3.13-firecrawl-py-4.38.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.firecrawl-py
- python314Packages.firecrawl-py

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.firecrawl-py
- python314Packages.firecrawl-py

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.firecrawl-py
- python314Packages.firecrawl-py
