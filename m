From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otfcc: fix build
Date: Sat, 23 May 2026 13:57:39 +0000
Message-ID: <523361.c4525567104@nixpkgs.nixlore.dev>
In-Reply-To: <523361@nixpkgs.nixlore.dev>
References: <523361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523361#issuecomment-4525567104
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523361`
Commit: [`12c8c51ddd12ce6fcd1c78a546086c52f35121ef`](https://github.com/NixOS/nixpkgs/commit/12c8c51ddd12ce6fcd1c78a546086c52f35121ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12c8c51ddd12ce6fcd1c78a546086c52f35121ef..pull/523361/head))
Merge: [`7117ac7406b3611a2679d4daf3b7d3ff5f91e289`](https://github.com/NixOS/nixpkgs/commit/7117ac7406b3611a2679d4daf3b7d3ff5f91e289)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26334355580

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523361-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/k7rigyw0bzawlxqk6cka1lpdmljf31yi-otfcc-0.10.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523361-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dihvn6pdck34zj4gv5hdvs3k606wz9vl-otfcc-0.10.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523361-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3x3420jwmya9fa0a6gn54k6s6vj1k249-otfcc-0.10.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523361-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/wy0hhza98czghzbkrpa3fqixl9jrqnyg-otfcc-0.10.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- otfcc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- otfcc

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- otfcc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- otfcc
