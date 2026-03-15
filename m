From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] offpunk: 3.0 -> 3.1
Date: Sun, 15 Mar 2026 06:47:53 +0000
Message-ID: <500000.c4062405037@nixpkgs.nixlore.dev>
In-Reply-To: <500000@nixpkgs.nixlore.dev>
References: <500000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500000#issuecomment-4062405037
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500000`
Commit: [`30734854cf2852f7dab1bbd52375f315f9cd1fdb`](https://github.com/NixOS/nixpkgs/commit/30734854cf2852f7dab1bbd52375f315f9cd1fdb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30734854cf2852f7dab1bbd52375f315f9cd1fdb..pull/500000/head))
Merge: [`74c0fdf4798df2d1836e1d37ffdb9ddc7f4806c4`](https://github.com/NixOS/nixpkgs/commit/74c0fdf4798df2d1836e1d37ffdb9ddc7f4806c4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23105209736

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500000-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i5zwcsaaa4zpnpzwvsnakmi4llh51iag-offpunk-3.1 \
  /nix/store/4xd0mz7kfn34wq6ns1yz1b4xabmfm7bl-offpunk-3.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500000-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dqlj1irbfdsqj2lkrvlwmxka5sa8csng-offpunk-3.1 \
  /nix/store/nnah6m8ihxiqja8fb6v0ggmg5p84f0kl-offpunk-3.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500000-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0izpjqbialgn1g3qcrvp4rxq448dy8m5-offpunk-3.1 \
  /nix/store/d1as48i2qmici7wycg9nsf0fbzlh6yvi-offpunk-3.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500000-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m439r9qc09fx579xsiyhmanfb0ss5bfi-offpunk-3.1 \
  /nix/store/j7ajswc00aqgh5m2hpnnaky98q36ax0k-offpunk-3.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- offpunk
- offpunk.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- offpunk
- offpunk.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- offpunk
- offpunk.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- offpunk
- offpunk.dist
