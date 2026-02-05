From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.klayout: 0.30.4.post1 -> 0.30.5
Date: Thu, 05 Feb 2026 02:30:24 +0000
Message-ID: <482632.c3850733199@nixpkgs.nixlore.dev>
In-Reply-To: <482632@nixpkgs.nixlore.dev>
References: <482632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482632#issuecomment-3850733199
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I updated nix.conf:
```
max-jobs = 8
cores = 0
```
and configured Cachix.

Running
```
nixpkgs-review pr 482632 --checkout commit
```
a few times to make sure Cachix is used, revealed a XCircuit error that was already fixed upstream so I added the fix.
Finally, I got:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482632 --checkout commit`
Commit: `ecbac368e4ba258debb8bbd899afca570c9b8c60`

---
### `x86_64-linux`

  :white_check_mark: 47 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- fritzing
- interactive-html-bom
- interactive-html-bom.dist
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- lctime
- lctime.dist
- libngspice
- librelane
- librelane.dist
- ngspice
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.kfactory
- python313Packages.kfactory.dist
- python313Packages.kicad
- python313Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper.dist
- python313Packages.klayout
- python313Packages.klayout.dist
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist
- python313Packages.pyspice
- python313Packages.pyspice.dist
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.kicad
- python314Packages.kicadcliwrapper
- python314Packages.kicadcliwrapper.dist
- python314Packages.klayout
- python314Packages.klayout.dist
- python314Packages.pcbnewtransition
- python314Packages.pcbnewtransition.dist
- python314Packages.pyspice
- python314Packages.pyspice.dist
- qucs-s
- xcircuit
