From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkwave: 3.3.121 -> 3.3.125
Date: Sat, 20 Dec 2025 01:53:20 +0000
Message-ID: <471784.c3677208126@nixpkgs.nixlore.dev>
In-Reply-To: <471784@nixpkgs.nixlore.dev>
References: <471784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471784#issuecomment-3677208126
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471784`
Commit: `e2fab1d3939cb2504c63e345172d53bdba9c8f94`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- silice

  :white_check_mark: 41 packages built:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- fusesoc
- fusesoc.dist
- glasgow
- glasgow.dist
- gtkwave
- mcy
- openroad
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.cynthion
- python312Packages.cynthion.dist
- python312Packages.edalize
- python312Packages.edalize.dist
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python312Packages.yosys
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
- sby
- yosys-bluespec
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

`silice` fails with cmake error on `master`
