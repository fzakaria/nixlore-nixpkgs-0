From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.55 -> 0.57
Date: Mon, 06 Oct 2025 16:46:05 +0000
Message-ID: <442072.c3372780480@nixpkgs.nixlore.dev>
In-Reply-To: <442072@nixpkgs.nixlore.dev>
References: <442072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442072#issuecomment-3372780480
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442072`
Commit: `119dd019ee7de47e5f9130e3fcd5d328c4dcddb1`

---
### `x86_64-linux`

  :x: 29 packages failed to build:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- glasgow
- glasgow.dist
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.cynthion
- python312Packages.cynthion.dist
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- sby
- silice
- yosys-synlig

  :white_check_mark: 12 packages built:

- fusesoc
- fusesoc.dist
- mcy
- openroad
- python312Packages.edalize
- python312Packages.edalize.dist
- python312Packages.yosys
- python313Packages.edalize
- python313Packages.edalize.dist
- yosys (python313Packages.yosys)
- yosys-bluespec
- yosys-ghdl

---

Error logs: `x86_64-linux`

silice
<pre>CMake Deprecation Warning at src/libs/lua/CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

CMake Deprecation Warning at src/libs/luabind-deboostified/CMakeLists.txt:6 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

-- Linking with: stdc++fs
-- Configuring incomplete, errors occurred!</pre>

yosys-synlig
<pre>/build/source/src/mods/yosys_ast/synlig_ilang.cc: In member function 'virtual void Synlig::WriteIlangAlias::execute(std::vector<std::__cxx11::basic_string<char> >, Yosys::RTLIL::Design*)':
/build/source/src/mods/yosys_ast/synlig_ilang.cc:18:27: warning: comparison of integer expressions of different signedness: 'int' and 'std::vector<std::__cxx11::basic_string<char> >::size_type' {aka 'long unsigned int'} [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
   18 |         for (int i = 1; i < args.size(); i++)
      |                         ~~^~~~~~~~~~~~~
/build/source/src/mods/yosys_ast/synlig_edif.cc: In lambda function:
/build/source/src/mods/yosys_ast/synlig_edif.cc:328:38: warning: comparison of integer expressions of different signedness: 'size_t' {aka 'long unsigned int'} and 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
  328 |                 for (size_t i = 0; i < val.size(); i += 4) {
      |                                    ~~^~~~~~~~~~~~
/build/source/src/mods/yosys_ast/synlig_edif.cc:330:31: warning: comparison of integer expressions of different signedness: 'size_t' {aka 'long unsigned int'} and 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
  330 |                     if (i + 0 < val.size() && val.at(i + 0) == RTLIL::State::S1)
      |                         ~~~~~~^~~~~~~~~~~~
/build/source/src/mods/yosys_ast/synlig_edif.cc:332:31: warning: comparison of integer expressions of different signedness: 'size_t' {aka 'long unsigned int'} and 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
  332 |                     if (i + 1 < val.size() && val.at(i + 1) == RTLIL::State::S1)
      |                         ~~~~~~^~~~~~~~~~~~
/build/source/src/mods/yosys_ast/synlig_edif.cc:334:31: warning: comparison of integer expressions of different signedness: 'size_t' {aka 'long unsigned int'} and 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
  334 |                     if (i + 2 < val.size() && val.at(i + 2) == RTLIL::State::S1)
      |                         ~~~~~~^~~~~~~~~~~~
/build/source/src/mods/yosys_ast/synlig_edif.cc:336:31: warning: comparison of integer expressions of different signedness: 'size_t' {aka 'long unsigned int'} and 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
  336 |                     if (i + 3 < val.size() && val.at(i + 3) == RTLIL::State::S1)
      |                         ~~~~~~^~~~~~~~~~~~</pre>
