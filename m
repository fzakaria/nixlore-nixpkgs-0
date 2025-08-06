From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windsurf: 1.11.2 -> 1.11.3
Date: Wed, 06 Aug 2025 15:10:14 +0000
Message-ID: <431476.c3160572640@nixpkgs.nixlore.dev>
In-Reply-To: <431476@nixpkgs.nixlore.dev>
References: <431476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431476#issuecomment-3160572640
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431476`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16780736571

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431476-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/xz10xfm3g65bjad13mjf99q470szyxpn-windsurf-1.11.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431476-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/za71sy07jvwvz4d35hhf3l70qyycadgw-windsurf-1.11.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431476-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/kjy8hilacva9hsawv0z9ds7nyw8jgj6v-windsurf-1.11.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- windsurf

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- windsurf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- windsurf
