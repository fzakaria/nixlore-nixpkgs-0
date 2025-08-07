From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windsurf: 1.11.3 -> 1.11.5
Date: Thu, 07 Aug 2025 23:11:47 +0000
Message-ID: <431863.c3166100723@nixpkgs.nixlore.dev>
In-Reply-To: <431863@nixpkgs.nixlore.dev>
References: <431863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431863#issuecomment-3166100723
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431863`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16817814393

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431863-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/2kdf24pb3123k6mrqdi2mcjz5dav49is-windsurf-1.11.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431863-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/zsbfnfwk7awj6i2n62zpr8r7frznhfyz-windsurf-1.11.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431863-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/bpgcf1yj05p07zbzka6ln3zzqga7svg6-windsurf-1.11.5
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
