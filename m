From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.54.2 -> 0.54.5
Date: Wed, 11 Mar 2026 08:14:38 +0000
Message-ID: <498637.c4037322742@nixpkgs.nixlore.dev>
In-Reply-To: <498637@nixpkgs.nixlore.dev>
References: <498637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498637#issuecomment-4037322742
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498637`
Commit: [`f9c3bc4bf93717d30e8c7f03dcb0f69878e13f4b`](https://github.com/NixOS/nixpkgs/commit/f9c3bc4bf93717d30e8c7f03dcb0f69878e13f4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f9c3bc4bf93717d30e8c7f03dcb0f69878e13f4b..pull/498637/head))
Merge: [`238e072787f325582d3363d5a72907cc848663e3`](https://github.com/NixOS/nixpkgs/commit/238e072787f325582d3363d5a72907cc848663e3)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/22942807743

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498637-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/2b4hyylm8andlk82dg00wvrr3mn3znap-anytype-heart-0.48.4 \
  /nix/store/sv1gycd26mrwabz6qjip0fsrhf0m36jj-anytype-0.54.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498637-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/305rdzkws3kdvj2lfbzfar6iq2aj1xbc-anytype-0.54.5 \
  /nix/store/4iw1jvhr2bzgshx71a0xmkrcaij8w2b7-anytype-heart-0.48.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
