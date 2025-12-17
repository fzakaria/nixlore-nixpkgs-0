From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkwave: 3.3.121 -> 3.3.125
Date: Wed, 17 Dec 2025 20:32:59 +0000
Message-ID: <471784.c3667050364@nixpkgs.nixlore.dev>
In-Reply-To: <471784@nixpkgs.nixlore.dev>
References: <471784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471784#issuecomment-3667050364
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471784`
Commit: `8d0a5402fb6e724bbb0da9f7f5de908114100025`

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- fusesoc
- fusesoc.dist
- glasgow
- glasgow.dist
- openroad
- python314Packages.cynthion
- python314Packages.cynthion.dist
- silice
- yosys-bluespec

  :white_check_mark: 31 packages built:

- gtkwave
- mcy
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.edalize
- python313Packages.edalize.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- yosys (python313Packages.yosys)
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-boards.dist
- python314Packages.amaranth-soc
- python314Packages.amaranth-soc.dist
- python314Packages.amaranth.dist
- python314Packages.edalize
- python314Packages.edalize.dist
- python314Packages.luna-soc
- python314Packages.luna-soc.dist
- python314Packages.luna-usb
- python314Packages.luna-usb.dist
- python314Packages.yosys
- sby
- yosys-ghdl
- yosys-synlig

---

Error logs: `x86_64-linux`

silice
<pre>CMake Deprecation Warning at src/libs/lua/CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake &lt; 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

CMake Deprecation Warning at src/libs/luabind-deboostified/CMakeLists.txt:6 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

-- Linking with: stdc++fs
-- Configuring incomplete, errors occurred!</pre>

---

`cynthion` failed on `python313Packages.tabulate`
`fusesoc` failed on `python313Packages.twisted`
`glasgow` failed on `sdcc`
`openroad` failed on `criterion`
`silice` failed on cmake error
`yosys-bluespec` failed on `texlive.bin.core`

All seem unrelated.
