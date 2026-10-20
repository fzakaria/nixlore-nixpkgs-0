From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poethepoet: 0.48.0 -> 0.49.0
Date: Tue, 20 Oct 2026 06:39:14 +0000
Message-ID: <574274.c6285019379@nixpkgs.nixlore.dev>
In-Reply-To: <574274@nixpkgs.nixlore.dev>
References: <574274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574274#issuecomment-6285019379
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574274`
Commit: [`c2e58099f8ceb934e30d2914a42508135d577a9b`](https://github.com/NixOS/nixpkgs/commit/c2e58099f8ceb934e30d2914a42508135d577a9b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2e58099f8ceb934e30d2914a42508135d577a9b..pull/574274/head))
Merge: [`ca892c1046c396d5a5ab30111472459c077ea1e2`](https://github.com/NixOS/nixpkgs/commit/ca892c1046c396d5a5ab30111472459c077ea1e2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39380525163/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ln1ixfmj32x686da9958bhi59k4hipd-poethepoet-0.49.0-dist \
  /nix/store/ajvi518hv2lsi11mc2anym3wh8d83l3b-poethepoet-0.49.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ajvdhxpba3gdxddg1h23z3qk2zrffwnr-poethepoet-0.49.0 \
  /nix/store/f9ivk44i7aihnxg7vi214qmx7pg6h3xr-poethepoet-0.49.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fbcmcywk15mdlr7bmqwnldmnmzqyjhzb-poethepoet-0.49.0 \
  /nix/store/m577rln8rdxa5rc28fn1va684160c2sa-poethepoet-0.49.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- poethepoet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- poethepoet

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- poethepoet
