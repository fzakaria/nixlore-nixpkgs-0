From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbase: unbreak
Date: Sat, 23 May 2026 15:29:52 +0000
Message-ID: <523385.c4525806628@nixpkgs.nixlore.dev>
In-Reply-To: <523385@nixpkgs.nixlore.dev>
References: <523385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523385#issuecomment-4525806628
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523385`
Commit: [`51a053ffb9c243cad09d01b0bf4af77a4a3fec00`](https://github.com/NixOS/nixpkgs/commit/51a053ffb9c243cad09d01b0bf4af77a4a3fec00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/51a053ffb9c243cad09d01b0bf4af77a4a3fec00..pull/523385/head))
Merge: [`c51c73e028f423fbfbd6f9ce5e12b5e389301c75`](https://github.com/NixOS/nixpkgs/commit/c51c73e028f423fbfbd6f9ce5e12b5e389301c75)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26336513652

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523385-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/s670y4qhfbcycpp8yh8ng30drqg96z4f-xbase-3.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523385-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/29xwk73rsmihk5l1qwyxrr1rcjpg6q9m-xbase-3.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xbase

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xbase

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
