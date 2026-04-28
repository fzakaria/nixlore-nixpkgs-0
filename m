From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 4.10.2 -> 4.16.0
Date: Tue, 28 Apr 2026 11:54:26 +0000
Message-ID: <514199.c4334965816@nixpkgs.nixlore.dev>
In-Reply-To: <514199@nixpkgs.nixlore.dev>
References: <514199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514199#issuecomment-4334965816
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python313Packages.fastmcp` (and its dependencies) is broken on master (probably will be fixed by https://github.com/NixOS/nixpkgs/pull/510339), so no regressions
https://hydra.nixos.org/build/327598780/log

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514199`
Commit: `10474f2e76bfa139dc0f62e87da17bba8869d027`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- ha-mcp
- ha-mcp.dist
- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

  :white_check_mark: 31 packages built:

- ark-pixel-font
- connect-box
- connect-box.dist
- gh-cherry-pick
- gh-cherry-pick.dist
- past-time
- past-time.dist
- python313Packages.connect-box3
- python313Packages.connect-box3.dist
- python313Packages.cyclopts
- python313Packages.cyclopts.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python314Packages.connect-box3
- python314Packages.connect-box3.dist
- python314Packages.cyclopts
- python314Packages.cyclopts.dist
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- ha-mcp
- ha-mcp.dist
- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

  :white_check_mark: 31 packages built:

- ark-pixel-font
- connect-box
- connect-box.dist
- gh-cherry-pick
- gh-cherry-pick.dist
- past-time
- past-time.dist
- python313Packages.connect-box3
- python313Packages.connect-box3.dist
- python313Packages.cyclopts
- python313Packages.cyclopts.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python314Packages.connect-box3
- python314Packages.connect-box3.dist
- python314Packages.cyclopts
- python314Packages.cyclopts.dist
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist

---
### `x86_64-darwin`

  :white_check_mark: 31 packages built:

- ark-pixel-font
- connect-box
- connect-box.dist
- gh-cherry-pick
- gh-cherry-pick.dist
- past-time
- past-time.dist
- python313Packages.connect-box3
- python313Packages.connect-box3.dist
- python313Packages.cyclopts
- python313Packages.cyclopts.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python314Packages.connect-box3
- python314Packages.connect-box3.dist
- python314Packages.cyclopts
- python314Packages.cyclopts.dist
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- ha-mcp
- ha-mcp.dist
- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

  :white_check_mark: 31 packages built:

- ark-pixel-font
- connect-box
- connect-box.dist
- gh-cherry-pick
- gh-cherry-pick.dist
- past-time
- past-time.dist
- python313Packages.connect-box3
- python313Packages.connect-box3.dist
- python313Packages.cyclopts
- python313Packages.cyclopts.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python314Packages.connect-box3
- python314Packages.connect-box3.dist
- python314Packages.cyclopts
- python314Packages.cyclopts.dist
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
