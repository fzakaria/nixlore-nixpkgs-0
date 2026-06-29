From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] comlsldd: init at 0-unstable-2026-06-27
Date: Mon, 29 Jun 2026 16:09:25 +0000
Message-ID: <536218.c4834609002@nixpkgs.nixlore.dev>
In-Reply-To: <536218@nixpkgs.nixlore.dev>
References: <536218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536218#issuecomment-4834609002
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536218`
Commit: [`2b66e0bbc718c69cd2e4dc7c5673cd939d5d7992`](https://github.com/NixOS/nixpkgs/commit/2b66e0bbc718c69cd2e4dc7c5673cd939d5d7992) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b66e0bbc718c69cd2e4dc7c5673cd939d5d7992..pull/536218/head))
Merge: [`c18328806c4b4242c2b7a472f8d68c4221498a21`](https://github.com/NixOS/nixpkgs/commit/c18328806c4b4242c2b7a472f8d68c4221498a21)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/28385224790/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/hra03dwiia83zhi3mpnb93xcnkni17b1-comlsldd-0-unstable-2026-06-27-debug \
  /nix/store/7rvjc4jdh6jczvz0k8gw5a5nj7s9msw5-comlsldd-0-unstable-2026-06-27
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- comlsldd

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- comlsldd

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- comlsldd

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- comlsldd
