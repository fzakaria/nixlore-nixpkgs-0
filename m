From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc910.{hinotify,fsnotify}: drop obsolete dontChecks
Date: Tue, 23 Sep 2025 08:14:48 +0000
Message-ID: <445312.c3322888851@nixpkgs.nixlore.dev>
In-Reply-To: <445312@nixpkgs.nixlore.dev>
References: <445312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445312#issuecomment-3322888851
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445312`
Commit: `261fe109b4f39436fcd1842b478be3fb5036d6c5`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- haskellPackages.ihp-ide
- haskellPackages.ihp-ide.data
- haskellPackages.ihp-ide.doc
- haskellPackages.spago
- haskellPackages.spago.doc
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- spago

  :white_check_mark: 189 packages built:

- cachix (cachix.bin, cachix.doc)
- datalad (python313Packages.datalad)
- datalad.dist (python313Packages.datalad.dist)
- devenv
- ghcid (ghcid.bin, ghcid.doc, haskellPackages.ghcid.bin)
- git-annex (haskellPackages.git-annex)
- git-annex-metadata-gui
- git-annex-metadata-gui.dist
- git-annex.doc (haskellPackages.git-annex.doc)
- haskellPackages.amqp-utils
- haskellPackages.amqp-utils.doc
- haskellPackages.cachix
- haskellPackages.cachix.bin
- haskellPackages.cachix.doc
- haskellPackages.core-program
- haskellPackages.core-program.doc
- haskellPackages.core-telemetry
- haskellPackages.core-telemetry.doc
- haskellPackages.core-webserver-servant
- haskellPackages.core-webserver-servant.doc
- haskellPackages.core-webserver-warp
- haskellPackages.core-webserver-warp.doc
- haskellPackages.filecache
- haskellPackages.filecache.doc
- haskellPackages.fsnotify
- haskellPackages.fsnotify.doc
- haskellPackages.ghcid
- haskellPackages.ghcid.doc
- haskellPackages.ghcitui
- haskellPackages.hakyll
- haskellPackages.hakyll-alectryon
- haskellPackages.hakyll-alectryon.doc
- haskellPackages.hakyll-contrib-hyphenation
- haskellPackages.hakyll-contrib-hyphenation.doc
- haskellPackages.hakyll-dhall
- haskellPackages.hakyll-dhall.doc
- haskellPackages.hakyll-favicon
- haskellPackages.hakyll-favicon.doc
- haskellPackages.hakyll-filestore
- haskellPackages.hakyll-filestore.doc
- haskellPackages.hakyll-images
- haskellPackages.hakyll-images.data
- haskellPackages.hakyll-images.doc
- haskellPackages.hakyll-sass
- haskellPackages.hakyll-sass.doc
- haskellPackages.hakyll-shakespeare
- haskellPackages.hakyll-shakespeare.doc
- haskellPackages.hakyll.data
- haskellPackages.hakyll.doc
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- haskellPackages.hinotify
- haskellPackages.hinotify.doc
- haskellPackages.hledger-ui
- haskellPackages.hledger-ui.doc
- haskellPackages.idris (idrisPackages.idris-no-deps)
- haskellPackages.idris.data (idrisPackages.idris-no-deps.data)
- haskellPackages.idris.doc (idrisPackages.idris-no-deps.doc)
- haskellPackages.keter
- haskellPackages.keter.doc
- haskellPackages.mealy
- haskellPackages.mealy.doc
- haskellPackages.minici
- haskellPackages.minici.doc
- haskellPackages.nvim-hs-ghcid
- haskellPackages.nvim-hs-ghcid.doc
- haskellPackages.perf
- haskellPackages.perf.doc
- haskellPackages.prettychart
- haskellPackages.prettychart.doc
- haskellPackages.reflex-fsnotify
- haskellPackages.reflex-fsnotify.doc
- haskellPackages.sensei
- haskellPackages.sensei.doc
- haskellPackages.slab
- haskellPackages.slab.doc
- haskellPackages.stack
- haskellPackages.stack.doc
- haskellPackages.streamly-fsnotify
- haskellPackages.streamly-fsnotify.doc
- haskellPackages.tailfile-hinotify
- haskellPackages.tailfile-hinotify.doc
- haskellPackages.unionmount
- haskellPackages.unionmount.doc
- haskellPackages.xmobar
- xmobar (haskellPackages.xmobar.bin, xmobar.bin, xmobar.doc)
- haskellPackages.xmobar.doc
- haskellPackages.yesod-bin
- haskellPackages.yesod-bin.doc
- hci
- hercules-ci-agent
- hledger-ui
- idris
- idrisPackages.array
- idrisPackages.base
- idrisPackages.bi
- idrisPackages.bifunctors
- idrisPackages.bytes
- idrisPackages.canvas
- idrisPackages.categories
- idrisPackages.coda
- idrisPackages.comonad
- idrisPackages.composition
- idrisPackages.config
- idrisPackages.console
- idrisPackages.containers
- idrisPackages.contrib
- idrisPackages.cube
- idrisPackages.derive
- idrisPackages.dict
- idrisPackages.dom
- idrisPackages.effects
- idrisPackages.electron
- idrisPackages.eternal
- idrisPackages.farrp
- idrisPackages.free
- idrisPackages.fsm
- idrisPackages.glfw
- idrisPackages.graphviz
- idrisPackages.hamt
- idrisPackages.hezarfen
- idrisPackages.hrtime
- idrisPackages.html
- idrisPackages.http
- idrisPackages.http4idris
- idrisPackages.iaia
- idrisPackages.idris
- idrisPackages.idrishighlighter
- idrisPackages.idrisscript
- idrisPackages.ipkgparser
- idrisPackages.jheiling-extras
- idrisPackages.jheiling-js
- idrisPackages.js
- idrisPackages.lens
- idrisPackages.lightyear
- idrisPackages.logic
- idrisPackages.mapping
- idrisPackages.mhd
- idrisPackages.pacman
- idrisPackages.patricia
- idrisPackages.permutations
- idrisPackages.pfds
- idrisPackages.pipes
- idrisPackages.posix
- idrisPackages.prelude
- idrisPackages.pruviloj
- idrisPackages.quantities
- idrisPackages.rationals
- idrisPackages.recursion_schemes
- idrisPackages.refined
- idrisPackages.sdl2
- idrisPackages.semidirect
- idrisPackages.setoids
- idrisPackages.smproc
- idrisPackages.snippets
- idrisPackages.software_foundations
- idrisPackages.specdris
- idrisPackages.tap
- idrisPackages.test
- idrisPackages.tf-random
- idrisPackages.tlhydra
- idrisPackages.tomladris
- idrisPackages.tp
- idrisPackages.tparsec
- idrisPackages.transducers
- idrisPackages.trees
- idrisPackages.union_type
- idrisPackages.vdom
- idrisPackages.vecspace
- idrisPackages.webgl
- idrisPackages.wl-pprint
- idrisPackages.wyvern
- idrisPackages.xhr
- idrisPackages.yaml
- idrisPackages.yampa
- omnix
- python312Packages.datalad
- python312Packages.datalad.dist
- python312Packages.git-annex-adapter
- python312Packages.git-annex-adapter.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python313Packages.git-annex-adapter
- python313Packages.git-annex-adapter.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- stack
