From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code: 2.1.104 -> 2.1.107
Date: Tue, 14 Apr 2026 11:32:12 +0000
Message-ID: <509920.r4105526612@nixpkgs.nixlore.dev>
In-Reply-To: <509920@nixpkgs.nixlore.dev>
References: <509920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509920#pullrequestreview-4105526612
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#claude-code` gives me

```
error: hash mismatch in fixed-output derivation '/nix/store/gf3yazc3mvr77727srv3wsj70wsq8g6j-claude-code-2.1.107-npm-deps.drv':
         specified: sha256-o9eaCZpAuoa9pCpEOmIKK3MlvBXSCuSENrbqXV21X1Q=
            got:    sha256-OVmbHfANAqNe6QLzQaSH1oZP50InstIW6RmN2crvQJw=
error: Cannot build '/nix/store/zi24732qxsi8d8b1zhs3mh1kjyj470kk-claude-code-2.1.107.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lhf3xpvsp81pnp9kah25n0z8aj98c6k3-claude-code-2.1.107
```
