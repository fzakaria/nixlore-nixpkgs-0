From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fido2-hid-bridge: init at 0.1.0-unstable-2026-06-29
Date: Mon, 29 Jun 2026 16:17:12 +0000
Message-ID: <525407.c4834681740@nixpkgs.nixlore.dev>
In-Reply-To: <525407@nixpkgs.nixlore.dev>
References: <525407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525407#issuecomment-4834681740
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 525407`
Commit: [`e352c05373280c9ae35c108f2dca907961186fbe`](https://github.com/NixOS/nixpkgs/commit/e352c05373280c9ae35c108f2dca907961186fbe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e352c05373280c9ae35c108f2dca907961186fbe..pull/525407/head))
Merge: [`e82804ecb874c9b2378dc8fe81f9e375d2e8f971`](https://github.com/NixOS/nixpkgs/commit/e82804ecb874c9b2378dc8fe81f9e375d2e8f971)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/28386148290/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/92piv739wgr7lpf3dfbgy1gpn9rsfn53-python3.13-uhid-0-unstable-2021-04-08 \
  /nix/store/bm8z7xhw0jkk5ag4rnqijvjjyl695655-fido2-hid-bridge-0.1.0-unstable-2026-06-29-dist \
  /nix/store/v6mly9mh3c6ag8m6nzizp2zjm3asrd0r-python3.14-uhid-0-unstable-2021-04-08 \
  /nix/store/v21c1fxkfal5n2v83pyrs3mwqlhsnb6p-fido2-hid-bridge-0.1.0-unstable-2026-06-29 \
  /nix/store/mbhvc1z3j1aka7kl3zb7flhz6vamajjj-python3.14-uhid-0-unstable-2021-04-08-dist \
  /nix/store/2ga394j20hldk3gw801k44r2hr2zfcnz-python3.13-uhid-0-unstable-2021-04-08-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/0fclpp6xmk7p86s494x1rh828ww5h8vn-python3.14-uhid-0-unstable-2021-04-08-dist \
  /nix/store/sbx9d47nazv2dydpsngfwb1nd835hzy5-fido2-hid-bridge-0.1.0-unstable-2026-06-29 \
  /nix/store/5iyfkydyac9g1n5aq5djn133j73gbdxf-python3.14-uhid-0-unstable-2021-04-08 \
  /nix/store/gngaph6h4a74zlxqrd509846njlhq8mi-fido2-hid-bridge-0.1.0-unstable-2026-06-29-dist \
  /nix/store/sc947cgzq5lbhnvh2nd0mv598z73mbhh-python3.13-uhid-0-unstable-2021-04-08-dist \
  /nix/store/381wagxj8fy20byi92v2bg2ridv8g3i3-python3.13-uhid-0-unstable-2021-04-08
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- fido2-hid-bridge
- python313Packages.uhid
- python314Packages.uhid

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- fido2-hid-bridge
- python313Packages.uhid
- python314Packages.uhid

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
