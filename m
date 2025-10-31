From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] igraph: 0.10.17 -> 1.0.0
Date: Fri, 31 Oct 2025 22:25:11 +0000
Message-ID: <445482.c3475069460@nixpkgs.nixlore.dev>
In-Reply-To: <445482@nixpkgs.nixlore.dev>
References: <445482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445482#issuecomment-3475069460
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445482`
Commit: `950392067f2a7cde61541b171083ceedd3110d2a`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- hal-hardware-analyzer
- python312Packages.textnets
- python312Packages.textnets.dist

  :white_check_mark: 50 packages built:

- checkov
- checkov.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- igraph
- igraph.dev
- igraph.doc
- libleidenalg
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
- skytemple
- skytemple.dist

---

Error logs: `x86_64-linux`

hal-hardware-analyzer
<pre>      |                                                                              igraph_vector_int_list_t*
/nix/store/scamh9kpqdnc2hywc804ha7w7ngx31qr-igraph-1.0.0-dev/include/igraph/igraph_paths.h:173:51: note:   initializing argument 2 of &#x27;igraph_error_t igraph_get_all_shortest_paths(const igraph_t*, const igraph_vector_t*, igraph_vector_int_list_t*, igraph_vector_int_list_t*, igraph_vector_int_t*, igraph_int_t, igraph_vs_t, igraph_neimode_t)&#x27;
  173 |     const igraph_t *graph, const igraph_vector_t *weights,
      |                            ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
/build/source/include/hal_core/utilities/result.h:56:5: error: could not convert &#x27;{hal::result_constructor_type::ER(), &lt;expression error&gt;}&#x27; from &#x27;&lt;brace-enclosed initializer list&gt;&#x27; to &#x27;hal::Result&lt;std::vector&lt;std::vector&lt;unsigned int&gt; &gt; &gt;&#x27;
   56 |     }
      |     ^
      |     |
      |     &lt;brace-enclosed initializer list&gt;
/build/source/plugins/graph_algorithm/src/algorithms/shortest_path.cpp:271:24: note: in expansion of macro &#x27;ERR&#x27;
  271 |                 return ERR(igraph_strerror(res));
      |                        ^~~
[1542/2353] Building CXX object plugins/boolean_influence/CMakeFiles/boolean_influence.dir/src/boolean_influence.cpp.o
[1543/2353] Building CXX object plugins/simulator/netlist_simulator_controller/CMakeFiles/netlist_simulator_controller.dir/src/dummy_engine.cpp.o
[1544/2353] Building CXX object plugins/simulator/netlist_simulator_controller/CMakeFiles/netlist_simulator_controller.dir/src/saleae_directory.cpp.o
[1545/2353] Building CXX object plugins/z3_utils/CMakeFiles/z3_utils.dir/python/python_bindings.cpp.o
[1546/2353] Building CXX object plugins/boolean_influence/CMakeFiles/boolean_influence.dir/python/python_bindings.cpp.o
[1547/2353] Building CXX object plugins/simulator/netlist_simulator_controller/CMakeFiles/netlist_simulator_controller.dir/src/plugin_netlist_simulator_controller.cpp.o
[1548/2353] Building CXX object plugins/simulator/netlist_simulator_controller/CMakeFiles/netlist_simulator_controller.dir/src/netlist_simulator_controller.cpp.o
ninja: build stopped: subcommand failed.</pre>

python312Packages.textnets
<pre>&gt;       assert net.edges[&quot;weight&quot;] == loaded.edges[&quot;weight&quot;]
E       assert [0.5440680443...43502757, ...] == [0.5440680443...43502757, ...]
E
E         At index 1 diff: 0.5440680443502757 != 0.24303804868629442
E         Use -v to get more diff

tests/test_textnets.py:198: AssertionError
=============================== warnings summary ===============================
../../nix/store/k1jsd4b49387g8jda9ypn55vdhd9zdh1-python3.12-spacy-3.8.7/lib/python3.12/site-packages/spacy/cli/_util.py:23
  /nix/store/k1jsd4b49387g8jda9ypn55vdhd9zdh1-python3.12-spacy-3.8.7/lib/python3.12/site-packages/spacy/cli/_util.py:23: DeprecationWarning: Importing &#x27;parser.split_arg_string&#x27; is deprecated, it will only be available in &#x27;shell_completion&#x27; in Click 9.0.
    from click.parser import split_arg_string

../../nix/store/12c2mjj6jrbwqm1mypk5mm623scv3nxn-python3.12-weasel-0.4.1/lib/python3.12/site-packages/weasel/util/config.py:8
  /nix/store/12c2mjj6jrbwqm1mypk5mm623scv3nxn-python3.12-weasel-0.4.1/lib/python3.12/site-packages/weasel/util/config.py:8: DeprecationWarning: Importing &#x27;parser.split_arg_string&#x27; is deprecated, it will only be available in &#x27;shell_completion&#x27; in Click 9.0.
    from click.parser import split_arg_string

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_textnets.py::test_textnet_save_and_load - assert [0.5440680443...43502757, ...] == [0.5440680443...43502757, ...]
================== 1 failed, 30 passed, 2 warnings in 15.77s ===================</pre>
