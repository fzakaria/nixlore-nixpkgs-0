From: "PhilipTaronQ" <PhilipTaronQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphviz: fix missing `lib/graphviz/config6`, enable strictDeps
Date: Mon, 30 Mar 2026 20:45:12 +0000
Message-ID: <505065.c4158065848@nixpkgs.nixlore.dev>
In-Reply-To: <505065@nixpkgs.nixlore.dev>
References: <505065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505065#issuecomment-4158065848
X-GitHub-Login: PhilipTaronQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505065 --package pkgsCross.musl64.graphviz.tests --package graphviz.tests`
Commit: `06225303202afa0d41b8a588510afc7a77f942e5`

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- pkgsCross.musl64.graphviz.tests.exiv2
- pkgsCross.musl64.graphviz.tests.exiv2.dev (pkgsCross.musl64.graphviz.tests.exiv2.dev.dev, pkgsCross.musl64.graphviz.tests.exiv2.dev.doc, pkgsCross.musl64.graphviz.tests.exiv2.dev.lib, pkgsCross.musl64.graphviz.tests.exiv2.dev.man)
- pkgsCross.musl64.graphviz.tests.exiv2.doc (pkgsCross.musl64.graphviz.tests.exiv2.doc.dev, pkgsCross.musl64.graphviz.tests.exiv2.doc.doc, pkgsCross.musl64.graphviz.tests.exiv2.doc.lib, pkgsCross.musl64.graphviz.tests.exiv2.doc.man)
- pkgsCross.musl64.graphviz.tests.exiv2.lib (pkgsCross.musl64.graphviz.tests.exiv2.lib.dev, pkgsCross.musl64.graphviz.tests.exiv2.lib.doc, pkgsCross.musl64.graphviz.tests.exiv2.lib.lib, pkgsCross.musl64.graphviz.tests.exiv2.lib.man)
- pkgsCross.musl64.graphviz.tests.exiv2.man (pkgsCross.musl64.graphviz.tests.exiv2.man.dev, pkgsCross.musl64.graphviz.tests.exiv2.man.doc, pkgsCross.musl64.graphviz.tests.exiv2.man.lib, pkgsCross.musl64.graphviz.tests.exiv2.man.man)
- pkgsCross.musl64.graphviz.tests.fltk
- pkgsCross.musl64.graphviz.tests.fltk.doc (pkgsCross.musl64.graphviz.tests.fltk.doc.doc)
- pkgsCross.musl64.graphviz.tests.graphicsmagick
- pkgsCross.musl64.graphviz.tests.graphicsmagick.man (pkgsCross.musl64.graphviz.tests.graphicsmagick.man.man)
- pkgsCross.musl64.graphviz.tests.graphviz
- pkgsCross.musl64.graphviz.tests.graphviz.dist (pkgsCross.musl64.graphviz.tests.graphviz.dist.dist)
- pkgsCross.musl64.graphviz.tests.pygraphviz
- pkgsCross.musl64.graphviz.tests.pygraphviz.dist (pkgsCross.musl64.graphviz.tests.pygraphviz.dist.dist)

  :white_check_mark: 24 packages built:

- graphviz.tests.dot-can-load-plugins
- graphviz.tests.exiv2
- graphviz.tests.exiv2.dev (graphviz.tests.exiv2.dev.dev, graphviz.tests.exiv2.dev.doc, graphviz.tests.exiv2.dev.lib, graphviz.tests.exiv2.dev.man)
- graphviz.tests.exiv2.doc (graphviz.tests.exiv2.doc.dev, graphviz.tests.exiv2.doc.doc, graphviz.tests.exiv2.doc.lib, graphviz.tests.exiv2.doc.man)
- graphviz.tests.exiv2.lib (graphviz.tests.exiv2.lib.dev, graphviz.tests.exiv2.lib.doc, graphviz.tests.exiv2.lib.lib, graphviz.tests.exiv2.lib.man)
- graphviz.tests.exiv2.man (graphviz.tests.exiv2.man.dev, graphviz.tests.exiv2.man.doc, graphviz.tests.exiv2.man.lib, graphviz.tests.exiv2.man.man)
- graphviz.tests.fltk
- graphviz.tests.fltk.bin (graphviz.tests.fltk.bin.bin, graphviz.tests.fltk.bin.doc)
- graphviz.tests.fltk.doc (graphviz.tests.fltk.doc.bin, graphviz.tests.fltk.doc.doc)
- graphviz.tests.graphicsmagick
- graphviz.tests.graphicsmagick.man (graphviz.tests.graphicsmagick.man.man)
- graphviz.tests.graphviz
- graphviz.tests.graphviz.dist (graphviz.tests.graphviz.dist.dist)
- graphviz.tests.pydot
- graphviz.tests.pydot.dist (graphviz.tests.pydot.dist.dist)
- graphviz.tests.pygraphviz
- graphviz.tests.pygraphviz.dist (graphviz.tests.pygraphviz.dist.dist)
- graphviz.tests.xdot
- graphviz.tests.xdot.dist (graphviz.tests.xdot.dist.dist)
- pkgsCross.musl64.graphviz.tests.dot-can-load-plugins
- pkgsCross.musl64.graphviz.tests.pydot
- pkgsCross.musl64.graphviz.tests.pydot.dist (pkgsCross.musl64.graphviz.tests.pydot.dist.dist)
- pkgsCross.musl64.graphviz.tests.xdot
- pkgsCross.musl64.graphviz.tests.xdot.dist (pkgsCross.musl64.graphviz.tests.xdot.dist.dist)

---

Error logs: `x86_64-linux`

pkgsCross.musl64.graphviz.tests.pygraphviz
<pre>    from . import _graphviz
E   ImportError: cannot import name &#x27;_graphviz&#x27; from partially initialized module &#x27;pygraphviz&#x27; (most likely due to a circular import) (/nix/store/0pnwv003lpqb51r30k2lmjffdpdamgy3-python3.13-pygraphviz-1.14-x86_64-unknown-linux-musl/lib/python3.13/site-packages/pygraphviz/__init__.py)
=========================== short test summary info ============================
ERROR tests/test_attribute_defaults.py
ERROR tests/test_clear.py
ERROR tests/test_close.py
ERROR tests/test_drawing.py
ERROR tests/test_edge_attributes.py
ERROR tests/test_graph.py
ERROR tests/test_html.py
ERROR tests/test_layout.py
ERROR tests/test_node_attributes.py
ERROR tests/test_readwrite.py
ERROR tests/test_repr_mimebundle.py
ERROR tests/test_scraper.py
ERROR tests/test_string.py
ERROR tests/test_subgraph.py
ERROR tests/test_unicode.py
!!!!!!!!!!!!!!!!!!! Interrupted: 15 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 15 errors in 0.33s ==============================</pre>
