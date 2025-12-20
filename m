From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.56 -> 0.60
Date: Sat, 20 Dec 2025 12:41:47 +0000
Message-ID: <471062.c3677792534@nixpkgs.nixlore.dev>
In-Reply-To: <471062@nixpkgs.nixlore.dev>
References: <471062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471062#issuecomment-3677792534
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471062`
Commit: `936c503cfd3c872e896f41efb0555a5fc6c3f7a0`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- silice
- yosys-synlig

  :white_check_mark: 39 packages built:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- fusesoc
- fusesoc.dist
- glasgow
- glasgow.dist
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

yosys-synlig
<pre>      | ^
/nix/store/8wk1ginzix2h59q61k5xzhq81kxqmmwh-yosys-0.60/share/yosys/include/kernel/constids.inc:1012:3: note: previous declaration as &#x27;constexpr const Yosys::RTLIL::IdString Yosys::RTLIL::ID::z&#x27;
 1012 | X(z)
      |   ^
/nix/store/8wk1ginzix2h59q61k5xzhq81kxqmmwh-yosys-0.60/share/yosys/include/kernel/rtlil.h:673:35: note: in definition of macro &#x27;X&#x27;
  673 | #define X(_id) constexpr IdString _id(StaticId::_id);
      |                                   ^~~
/build/source/src/frontends/systemverilog/compat_symbols.cc:8:32: error: conflicting declaration &#x27;Yosys::RTLIL::IdString Yosys::RTLIL::ID::z_o&#x27;
    8 | #define X(_id) RTLIL::IdString RTLIL::ID::_id = &quot;\\&quot; #_id;
      |                                ^~~~~
/nix/store/8wk1ginzix2h59q61k5xzhq81kxqmmwh-yosys-0.60/share/yosys/include/kernel/constids.inc:1013:1: note: in expansion of macro &#x27;X&#x27;
 1013 | X(z_o)
      | ^
/nix/store/8wk1ginzix2h59q61k5xzhq81kxqmmwh-yosys-0.60/share/yosys/include/kernel/constids.inc:1013:3: note: previous declaration as &#x27;constexpr const Yosys::RTLIL::IdString Yosys::RTLIL::ID::z_o&#x27;
 1013 | X(z_o)
      |   ^~~
/nix/store/8wk1ginzix2h59q61k5xzhq81kxqmmwh-yosys-0.60/share/yosys/include/kernel/rtlil.h:673:35: note: in definition of macro &#x27;X&#x27;
  673 | #define X(_id) constexpr IdString _id(StaticId::_id);
      |                                   ^~~
make: *** [Makefile:426: /build/source/build/release/systemverilog-plugin/compat_symbols.o] Error 1</pre>
