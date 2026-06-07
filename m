From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: Fix on Darwin
Date: Sun, 07 Jun 2026 02:52:13 +0000
Message-ID: <528984.c4641232696@nixpkgs.nixlore.dev>
In-Reply-To: <528984@nixpkgs.nixlore.dev>
References: <528984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528984#issuecomment-4641232696
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528984`
Commit: [`5c4108db616f7ad5d701fe1513628a2ffda8fa66`](https://github.com/NixOS/nixpkgs/commit/5c4108db616f7ad5d701fe1513628a2ffda8fa66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c4108db616f7ad5d701fe1513628a2ffda8fa66..pull/528984/head))
Merge: [`02764a330cf1397819212f464ea071e377140f3e`](https://github.com/NixOS/nixpkgs/commit/02764a330cf1397819212f464ea071e377140f3e)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27080018042

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528984-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/2lw8fak04x7ibiqm7y7hp63h4kynyhvy-coredns-1.14.3 \
  /nix/store/cxqgybhzipicmdl9354yfd0n48q5g5d8-coredns-1.14.3-man \
  /nix/store/7hcjrymkb2qgy22lflp6f3fjlvfw2hlc-kuma-experimental-2.12.3 \
  /nix/store/nsak0ij883cpdyswgx3z9c5q9kyzp0xn-kuma-2.12.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528984-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5y58s9nn2a4irmdfmzp5dqqa6qzr9hhq-coredns-1.14.3 \
  /nix/store/k0wdgw08yygn6vvishz46nhqsff4cy6f-coredns-1.14.3-man \
  /nix/store/i5c0xc3hn99izx2dpkd7kn433pgi6hx5-kuma-2.12.3 \
  /nix/store/4lsnrxv6y09a50qs7cihm47ssha0xrzw-kuma-experimental-2.12.3
```
---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 3 packages built:

- coredns
- kuma
- kuma-experimental

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 3 packages built:

- coredns
- kuma
- kuma-experimental
