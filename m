From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.44.65 -> 4.45.64
Date: Wed, 23 Jul 2025 06:09:41 +0000
Message-ID: <427650.c3105888093@nixpkgs.nixlore.dev>
In-Reply-To: <427650@nixpkgs.nixlore.dev>
References: <427650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427650#issuecomment-3105888093
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427650`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16462818879

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427650-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/12v2z6zq91d3skfy4nx68xh38g77f40f-slack-4.45.64
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-427650-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/5spjrjygpflqjxwqvxyhbf3vw76sf9s3-slack-4.45.64
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-427650-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/xhwj3awv5a7dnd6r2svmqskb3pgksjaq-slack-4.45.64
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- slack

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- slack

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- slack
