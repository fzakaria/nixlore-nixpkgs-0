From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] nextcloud-talk-desktop: fix missing libEGL.so.1
Date: Sat, 13 Dec 2025 02:08:13 +0000
Message-ID: <468503.c3648745259@nixpkgs.nixlore.dev>
In-Reply-To: <468503@nixpkgs.nixlore.dev>
References: <468503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468503#issuecomment-3648745259
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468503`
Commit: [`1dc8d954521b6d5a73bc26a8165299b32bd43fda`](https://github.com/NixOS/nixpkgs/commit/1dc8d954521b6d5a73bc26a8165299b32bd43fda) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1dc8d954521b6d5a73bc26a8165299b32bd43fda..pull/468503/head))
Merge: [`29dd3289e966e6465f1334d206f55a17765d6297`](https://github.com/NixOS/nixpkgs/commit/29dd3289e966e6465f1334d206f55a17765d6297)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20185116139

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468503-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d622b3l6g4r9q4q40gfmrqrqinqfby7m-nextcloud-talk-desktop-1.1.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nextcloud-talk-desktop
