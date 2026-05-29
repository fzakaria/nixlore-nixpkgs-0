From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grcov: 0.9.1 -> 0.10.7
Date: Fri, 29 May 2026 06:41:54 +0000
Message-ID: <525440.c4571641785@nixpkgs.nixlore.dev>
In-Reply-To: <525440@nixpkgs.nixlore.dev>
References: <525440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525440#issuecomment-4571641785
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525440`
Commit: [`5a2919de8b1fc71d66cea9ba0e3fe5f759901522`](https://github.com/NixOS/nixpkgs/commit/5a2919de8b1fc71d66cea9ba0e3fe5f759901522) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a2919de8b1fc71d66cea9ba0e3fe5f759901522..pull/525440/head))
Merge: [`5a09e62bd5af499bbc062f983754518dbed85475`](https://github.com/NixOS/nixpkgs/commit/5a09e62bd5af499bbc062f983754518dbed85475)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26622055851

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525440-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3w5ic67m6ykli66bls8vdinn0wr32b87-grcov-0.10.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525440-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/x6z4m97f20zjffqrvcfibsi4xmf30a7n-grcov-0.10.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525440-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/br03fqvk6skxwqgqqb9imsprib6x18c9-grcov-0.10.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525440-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/78qjyp5clrbi666q1ikvryn6naislmc8-grcov-0.10.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grcov

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grcov

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- grcov

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- grcov
