From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-maven: use pname and version
Date: Sat, 18 Oct 2025 10:26:35 +0000
Message-ID: <452050.c3418184980@nixpkgs.nixlore.dev>
In-Reply-To: <452050@nixpkgs.nixlore.dev>
References: <452050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452050#issuecomment-3418184980
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452050`
Commit: `9d3aa0bf35947719c286708ce3bd2fd6f6526728`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- gpsbabel-gui
- gpsbabel-gui.doc

  :x: 10 packages failed to build:

- commafeed
- cratedb
- dependency-track
- gol
- hal-hardware-analyzer
- plant-it
- sonarlint-ls
- tika
- vatprism
- verapdf

  :white_check_mark: 107 packages built:

- apgdiff
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- bytecode-viewer
- certificate-ripper
- checkov
- checkov.dist
- clevis
- clevis.man
- cryptomator
- digital
- disorderfs
- exificient
- filius
- flattenReferencesGraph
- flattenReferencesGraph.dist
- fop
- forge-mtg
- gephi
- global-platform-pro
- h2
- h2.doc
- igraph
- igraph.dev
- igraph.doc
- java-language-server
- jmc2obj
- jol
- joularjx
- jsign
- jugglinglab
- rep (kakounePlugins.rep)
- kotlin-interactive-shell
- ktfmt
- lemminx
- libleidenalg
- luksmeta
- mariadb-connector-java
- megabasterd
- miktex
- mmj2
- mvnd
- ns-usbloader
- openapi-generator-cli
- openrefine
- polyglot
- protege
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.igraph
- python312Packages.igraph.dist
- python312Packages.iplotx
- python312Packages.iplotx.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- quark-goldleaf
- runelite
- s3proxy
- scenebuilder
- schemaspy
- skytemple
- skytemple.dist
- slipstream
- sonar-scanner-cli
- sonar-scanner-cli-minimal
- sportstracker
- sqlline
- tabula-java
- tang
- tang.man
- trimmomatic

---

Error logs: `x86_64-linux`

hal-hardware-analyzer
<pre>[1188/2353] Building CXX object src/netlist/CMakeFiles/netlist.dir/persistent/netlist_serializer.cpp.o
[1189/2353] Linking CXX shared library lib/libhal_netlist.so
[1190/2353] Building CXX object src/plugin_system/CMakeFiles/plugin_system.dir/runtime_library.cpp.o
[1191/2353] Building CXX object src/plugin_system/CMakeFiles/plugin_system.dir/plugin_manager.cpp.o
[1192/2353] Linking CXX shared library lib/libhal_plugin_system.so
[1193/2353] Building CXX object src/python_bindings/CMakeFiles/py.dir/bindings/base_pin.cpp.o
[1194/2353] Building CXX object src/python_bindings/CMakeFiles/py.dir/bindings/core_utils.cpp.o
[1195/2353] Building CXX object src/python_bindings/CMakeFiles/py.dir/bindings/boolean_function_decorator.cpp.o
[1196/2353] Building CXX object src/python_bindings/CMakeFiles/py.dir/bindings/data_container.cpp.o
[1197/2353] Building CXX object src/python_bindings/CMakeFiles/py.dir/bindings/boolean_function_net_decorator.cpp.o
[1198/2353] Building CXX object src/python_bindings/CMakeFiles/py.dir/bindings/endpoint.cpp.o
[1199/2353] Building CXX object src/python_bindings/CMakeFiles/py.dir/bindings/boolean_function.cpp.o
[1200/2353] Building CXX object src/python_bindings/CMakeFiles/py.dir/bindings/gate_pin.cpp.o
[1201/2353] Building CXX object src/python_bindings/CMakeFiles/py.dir/bindings/gate_library_manager.cpp.o
[1202/2353] Building CXX object src/python_bindings/CMakeFiles/py.dir/bindings/gate_library.cpp.o
[1203/2353] Building CXX object src/python_bindings/CMakeFiles/py.dir/bindings/gate.cpp.o
[1204/2353] Building CXX object src/python_bindings/CMakeFiles/py.dir/bindings/gate_pin_group.cpp.o
[1205/2353] Building CXX object src/python_bindings/CMakeFiles/py.dir/bindings/log.cpp.o
[1206/2353] Building CXX object src/python_bindings/CMakeFiles/py.dir/bindings/grouping.cpp.o
[1207/2353] Building CXX object src/python_bindings/CMakeFiles/py.dir/bindings/gate_type_components.cpp.o</pre>
