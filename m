From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-runner: 1.8.0 -> 1.8.1
Date: Sat, 02 Aug 2025 02:13:12 +0000
Message-ID: <430252.c3146129774@nixpkgs.nixlore.dev>
In-Reply-To: <430252@nixpkgs.nixlore.dev>
References: <430252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430252#issuecomment-3146129774
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430252`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16688744625

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430252-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/y8x46zc87rf4akn29gaxlgnrnqaiig6z-vscode-runner-1.8.1 \
  /nix/store/039p1csmlpjh1fljzlhkxvxapkzg6jlb-vscode-runner-1.8.1-pubcache
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430252-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/6z7jqhlr519b1awbkyxnn7wwbbjkvhr8-vscode-runner-1.8.1 \
  /nix/store/wk4d7g2lb3bl3wypg4yqgn3ds5fmgy2f-vscode-runner-1.8.1-pubcache
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- vscode-runner
- vscode-runner.pubcache

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- vscode-runner
- vscode-runner.pubcache

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
