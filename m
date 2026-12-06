From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] epic-games-launcher: 0.121.0 -> 0.129.0
Date: Sun, 06 Dec 2026 01:36:17 +0000
Message-ID: <598162.c7449306159@nixpkgs.nixlore.dev>
In-Reply-To: <598162@nixpkgs.nixlore.dev>
References: <598162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598162#issuecomment-7449306159
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 598162`
Commit: [`a84071c66c48e1cd759bed6f0575de7934cb1953`](https://github.com/NixOS/nixpkgs/commit/a84071c66c48e1cd759bed6f0575de7934cb1953) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a84071c66c48e1cd759bed6f0575de7934cb1953..pull/598162/head))
Merge: [`e9dc246b0e35a760471069346020f91181d8d642`](https://github.com/NixOS/nixpkgs/commit/e9dc246b0e35a760471069346020f91181d8d642)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/47593728037/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/l5b9yhxg2xpabhh7azgip9jks7szjxbn-epic-games-launcher-0.129.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- epic-games-launcher
