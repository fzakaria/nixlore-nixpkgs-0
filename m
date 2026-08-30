From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g-wrap: build with guile 3
Date: Sun, 30 Aug 2026 10:55:30 +0000
Message-ID: <557860.c5468253074@nixpkgs.nixlore.dev>
In-Reply-To: <557860@nixpkgs.nixlore.dev>
References: <557860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557860#issuecomment-5468253074
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 557860`
Commit: [`8531f22ac784a1c26f5413a0caccfaf84244ca6d`](https://github.com/NixOS/nixpkgs/commit/8531f22ac784a1c26f5413a0caccfaf84244ca6d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8531f22ac784a1c26f5413a0caccfaf84244ca6d..pull/557860/head))
Merge: [`9ba23e4b54c3317f27b74ef8e2496da75dc07183`](https://github.com/NixOS/nixpkgs/commit/9ba23e4b54c3317f27b74ef8e2496da75dc07183)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/33307505282/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/8077in2pkdh9zpc977r4r33xjyqxf4zl-g-wrap-1.9.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/vv6ni58pz7rrkrfw1xmsgw36s51hcd4s-g-wrap-1.9.15
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- g-wrap

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- g-wrap

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
