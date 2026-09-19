From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gel-server: init at 7.1
Date: Sat, 19 Sep 2026 20:24:47 +0000
Message-ID: <564944.c5745047757@nixpkgs.nixlore.dev>
In-Reply-To: <564944@nixpkgs.nixlore.dev>
References: <564944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564944#issuecomment-5745047757
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 564944 --additional-package nixosTests.gel-server`
Commit: [`d3bcadeb5c5f4997e6bb20207fbe9154cd29729d`](https://github.com/NixOS/nixpkgs/commit/d3bcadeb5c5f4997e6bb20207fbe9154cd29729d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3bcadeb5c5f4997e6bb20207fbe9154cd29729d..pull/564944/head))
Merge: [`a8587499c68bf26c763efded26f978f056533976`](https://github.com/NixOS/nixpkgs/commit/a8587499c68bf26c763efded26f978f056533976)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/35459687709

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-564944-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/pi5b4hs7jfp2ncnb0czrdi8r3mvvbjxg-gel-postgresql-17.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-564944-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/n31jbwqvd9nrn5hfcs89xnn32ymv0743-gel-postgresql-17.4
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 11 packages failed to build:

- gel-server
- gel-server.dist
- nixosTests.gel-server
- python313Packages.gel
- python313Packages.gel.dist
- python313Packages.parsing
- python313Packages.parsing.dist
- python314Packages.gel
- python314Packages.gel.dist
- python314Packages.parsing
- python314Packages.parsing.dist

  :white_check_mark: 1 package built:

- gel-postgresql

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 11 packages failed to build:

- gel-server
- gel-server.dist
- nixosTests.gel-server
- python313Packages.gel
- python313Packages.gel.dist
- python313Packages.parsing
- python313Packages.parsing.dist
- python314Packages.gel
- python314Packages.gel.dist
- python314Packages.parsing
- python314Packages.parsing.dist

  :white_check_mark: 1 package built:

- gel-postgresql
