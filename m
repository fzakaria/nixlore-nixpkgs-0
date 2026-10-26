From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.55.0 -> 7.28.0
Date: Mon, 26 Oct 2026 22:16:56 +0000
Message-ID: <579407.c6428635182@nixpkgs.nixlore.dev>
In-Reply-To: <579407@nixpkgs.nixlore.dev>
References: <579407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579407#issuecomment-6428635182
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 579407`
Commit: [`4af32e2719d7b1915e6ddff1bed7807bf71c4e22`](https://github.com/NixOS/nixpkgs/commit/4af32e2719d7b1915e6ddff1bed7807bf71c4e22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4af32e2719d7b1915e6ddff1bed7807bf71c4e22..pull/579407/head))
Merge: [`cfa42f185aac48ee31862a66c4bde353c3e32aea`](https://github.com/NixOS/nixpkgs/commit/cfa42f185aac48ee31862a66c4bde353c3e32aea)

Triggered by @nyxar77 (153492661)
Logs: https://github.com/nyxar77/nixpkgs-review-gha/actions/runs/40410472853/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nyxar77-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nyxar77-nixpkgs-review.cachix.org-1:eJ8hKPIuHQYspFwnkczjwlnrF8qSDTR1619Jc5Q6yKI=
  ' \
  /nix/store/3qcrpz51m0sinp81jb30hn0yx3rg6ph2-nixpkgs-manual-26.11 \
  /nix/store/3mswvyp6q7xyqrqysnaral58p3dhkh2r-pmd-7.28.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nyxar77-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nyxar77-nixpkgs-review.cachix.org-1:eJ8hKPIuHQYspFwnkczjwlnrF8qSDTR1619Jc5Q6yKI=
  ' \
  /nix/store/fzwd8xh08fl31mklm2dmwzsf0vk5b0dj-nixpkgs-manual-26.11 \
  /nix/store/w08j2pm9m9y2k7mj0fypapxsm97j2c24-pmd-7.28.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nyxar77-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nyxar77-nixpkgs-review.cachix.org-1:eJ8hKPIuHQYspFwnkczjwlnrF8qSDTR1619Jc5Q6yKI=
  ' \
  /nix/store/0jqnzcss1x0kwlxqrp9n1jab0rhbk31k-nixpkgs-manual-26.11 \
  /nix/store/hv7r6mczmil249h2762gzkhbd1id1l0z-pmd-7.28.0
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- nixpkgs-manual
- pmd

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- nixpkgs-manual
- pmd

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- nixpkgs-manual
- pmd
