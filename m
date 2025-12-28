From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] tamarin-prover: add patch to allow maude 3.5.1
Date: Sun, 28 Dec 2025 09:10:48 +0000
Message-ID: <468808.c3694591089@nixpkgs.nixlore.dev>
In-Reply-To: <468808@nixpkgs.nixlore.dev>
References: <468808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468808#issuecomment-3694591089
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468808`
Commit: [`1dec0296d78920b574e818d582f0e08c68040fb0`](https://github.com/NixOS/nixpkgs/commit/1dec0296d78920b574e818d582f0e08c68040fb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1dec0296d78920b574e818d582f0e08c68040fb0..pull/468808/head))
Merge: [`c450429b40f899fe1666e27037f33d9cd561c773`](https://github.com/NixOS/nixpkgs/commit/c450429b40f899fe1666e27037f33d9cd561c773)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/20551389505

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468808-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/w5fwps726vrqkpjcj9zy4ms4ms4ayqah-tamarin-prover-1.10.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468808-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/zr7pyq99927a5j9zg80rl8pzl36c2g3d-tamarin-prover-1.10.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468808-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  '
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468808-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  '
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tamarin-prover

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tamarin-prover

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
