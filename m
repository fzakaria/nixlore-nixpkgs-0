From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.blackfire: 1.92.48 -> 1.92.51
Date: Tue, 09 Dec 2025 21:14:24 +0000
Message-ID: <464506.c3634308802@nixpkgs.nixlore.dev>
In-Reply-To: <464506@nixpkgs.nixlore.dev>
References: <464506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464506#issuecomment-3634308802
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464506`
Commit: [`9f1775b93b47e7dc7535fea0374f9fa829a3a55f`](https://github.com/NixOS/nixpkgs/commit/9f1775b93b47e7dc7535fea0374f9fa829a3a55f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f1775b93b47e7dc7535fea0374f9fa829a3a55f..pull/464506/head))
Merge: [`da2a017c009451890fd7000c37008e865a1ab907`](https://github.com/NixOS/nixpkgs/commit/da2a017c009451890fd7000c37008e865a1ab907)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20078492242

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464506-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/669n0mfgjg0xzf3hahwhd4b9jj8grwpd-php-blackfire-1.92.51 \
  /nix/store/rhngf5mj2dnfigsjsx88k56n98bgygg5-php-blackfire-1.92.51 \
  /nix/store/c37qv09gc95vp8p75hz21pc5q6wyslmc-php-blackfire-1.92.51
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464506-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/9sz30wqy4clymh60wf0nl6by65iszqxr-php-blackfire-1.92.51 \
  /nix/store/yqjy1zki8jl3yn1hvbinlq7q5ihc3gwv-php-blackfire-1.92.51 \
  /nix/store/w1pi4g6vf1lwi757vp5x039iixfyd553-php-blackfire-1.92.51
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464506-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/b971w93cki9z14b7ji3fya5yxnnmrb5g-php-blackfire-1.92.51 \
  /nix/store/77gnpzb1qfzvcvf6089958mc91cvk82y-php-blackfire-1.92.51 \
  /nix/store/96gc2m3vb73af43vdrqh79bxilrw6zdv-php-blackfire-1.92.51
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464506-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/3wn0gkzvgz3ar0zlr26hh2w12r3rlcr7-php-blackfire-1.92.51 \
  /nix/store/4dz7069qdmpzsqr6fip8d3vlwp7m3kqp-php-blackfire-1.92.51 \
  /nix/store/icy86rq7jbc1l8sqd2n4yg9pzlfpxbbj-php-blackfire-1.92.51
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- php82Extensions.blackfire
- php83Extensions.blackfire
- phpExtensions.blackfire (php84Extensions.blackfire)

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- php82Extensions.blackfire
- php83Extensions.blackfire
- phpExtensions.blackfire (php84Extensions.blackfire)

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- php82Extensions.blackfire
- php83Extensions.blackfire
- phpExtensions.blackfire (php84Extensions.blackfire)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- php82Extensions.blackfire
- php83Extensions.blackfire
- phpExtensions.blackfire (php84Extensions.blackfire)
