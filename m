From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovely-injector: fix compilation with rustc 1.89.0
Date: Mon, 08 Sep 2025 18:01:09 +0000
Message-ID: <441266.c3267345797@nixpkgs.nixlore.dev>
In-Reply-To: <441266@nixpkgs.nixlore.dev>
References: <441266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441266#issuecomment-3267345797
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441266`
Commit: [`fda4f81cee351760f2bc147d328d1eb33c44818f`](https://github.com/NixOS/nixpkgs/commit/fda4f81cee351760f2bc147d328d1eb33c44818f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fda4f81cee351760f2bc147d328d1eb33c44818f..pull/441266/head))
Merge: [`ff1a14700387b42ab470d8762eff4226beb1c032`](https://github.com/NixOS/nixpkgs/commit/ff1a14700387b42ab470d8762eff4226beb1c032)

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/17559622468

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-441266-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/bxr2n1r6fxk1p16gj40v4cq8ibp6m9qc-lovely-injector-0.7.1
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- balatro

  :white_check_mark: 1 package built:

- lovely-injector
