From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turingdb: 1.30 -> 1.31
Date: Sat, 16 May 2026 10:23:44 +0000
Message-ID: <520785.c4466574238@nixpkgs.nixlore.dev>
In-Reply-To: <520785@nixpkgs.nixlore.dev>
References: <520785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520785#issuecomment-4466574238
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520785`
Commit: [`0738a4d37dfb14b1a6e02c2e6b8b2c617af6fa9f`](https://github.com/NixOS/nixpkgs/commit/0738a4d37dfb14b1a6e02c2e6b8b2c617af6fa9f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0738a4d37dfb14b1a6e02c2e6b8b2c617af6fa9f..pull/520785/head))
Merge: [`7746482efecc45ae29691f3ad8a01c789b202241`](https://github.com/NixOS/nixpkgs/commit/7746482efecc45ae29691f3ad8a01c789b202241)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25958798807

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520785-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/90jrl5iij9wb9myixrc6dlqshg5sgis1-turingdb-1.31
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520785-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/42bs498ad82f3jv40xzr2m08zwcq8fdl-turingdb-1.31
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- turingdb

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- turingdb
