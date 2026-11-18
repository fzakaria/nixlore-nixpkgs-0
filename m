From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanillara: 0-unstable-2026-07-16 -> 0-unstable-2026-11-13
Date: Wed, 18 Nov 2026 20:15:02 +0000
Message-ID: <589787.c6990354129@nixpkgs.nixlore.dev>
In-Reply-To: <589787@nixpkgs.nixlore.dev>
References: <589787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589787#issuecomment-6990354129
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589787`
Commit: [`9cd98a54d9ba9a222d9f1c7941f0085e470016a6`](https://github.com/NixOS/nixpkgs/commit/9cd98a54d9ba9a222d9f1c7941f0085e470016a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9cd98a54d9ba9a222d9f1c7941f0085e470016a6..pull/589787/head))
Merge: [`f00b2b55901184141530523bf8ffd2c9c17527e5`](https://github.com/NixOS/nixpkgs/commit/f00b2b55901184141530523bf8ffd2c9c17527e5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44384094388/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0q4x8dp67l8rvh80qpmp1lnxvfbpc7sq-vanillara-0-unstable-2026-11-13 \
  /nix/store/cahpl0w3s4s5gkfymf1pmsdljfcb60jb-vanillatd-0-unstable-2026-11-13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bqqqqmk45qj1kgb6r5drzg7m31hrwh6r-vanillara-0-unstable-2026-11-13 \
  /nix/store/a1cijbfsanglspr4wg5b3kfsqdc7spbf-vanillatd-0-unstable-2026-11-13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fg8pqdl67sbk8sndyazh5mkqfvmlqv4h-vanillatd-0-unstable-2026-11-13 \
  /nix/store/6wyk1qb8ygc6j1x7mcqhdhrd5khx40h0-vanillara-0-unstable-2026-11-13
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- vanillara
- vanillatd

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- vanillatd
- vanillara

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- vanillara
- vanillatd
