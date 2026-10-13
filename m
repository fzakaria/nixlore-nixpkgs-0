From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Tue, 13 Oct 2026 03:10:27 +0000
Message-ID: <571984.c6137342020@nixpkgs.nixlore.dev>
In-Reply-To: <571984@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#issuecomment-6137342020
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571984`
Commit: `81e6115f55f4a2e92fabbc5d43218896e027d895`

---
### `aarch64-darwin`

  ❌ 15 packages failed to build:

- chickenPackages_5.chickenEggs.dust
- chickenPackages_5.chickenEggs.fusion-arrays
- chickenPackages_5.chickenEggs.hypergiant
- chickenPackages_5.chickenEggs.json-utils
- chickenPackages_5.chickenEggs.libyaml
- chickenPackages_5.chickenEggs.moremacros
- chickenPackages_5.chickenEggs.remote-mailbox
- chickenPackages_5.chickenEggs.sourcehut
- chickenPackages_5.chickenEggs.sq
- chickenPackages_5.chickenEggs.srfi-194
- chickenPackages_5.chickenEggs.srfi-252
- chickenPackages_5.chickenEggs.srfi-27
- chickenPackages_5.chickenEggs.srfi-67
- chickenPackages_5.chickenEggs.thread-utils
- chickenPackages_5.chickenEggs.timed-resource

  ✅ 897 packages built:

- chicken (chickenPackages_5.chicken)
- chickenPackages_5.chickenEggs.abnf
- chickenPackages_5.chickenEggs.accents-substitute
- chickenPackages_5.chickenEggs.F-operator
- chickenPackages_5.chickenEggs.address-info
- chickenPackages_5.chickenEggs.advice
- chickenPackages_5.chickenEggs.acetone
- chickenPackages_5.chickenEggs.agrep
- chickenPackages_5.chickenEggs.alist-lib
- chickenPackages_5.chickenEggs.amb
- chickenPackages_5.chickenEggs.amqp
- chickenPackages_5.chickenEggs.anaphora
- chickenPackages_5.chickenEggs.ansi-escape-sequences
- chickenPackages_5.chickenEggs.apropos
- chickenPackages_5.chickenEggs.arcadedb
- chickenPackages_5.chickenEggs.args
- chickenPackages_5.chickenEggs.array-morphisms
- chickenPackages_5.chickenEggs.aes
- chickenPackages_5.chickenEggs.arrays
- chickenPackages_5.chickenEggs.atom
- chickenPackages_5.chickenEggs.autocompile
- chickenPackages_5.chickenEggs.awful
- chickenPackages_5.chickenEggs.awful-main
- chickenPackages_5.chickenEggs.awful-path-matchers
- chickenPackages_5.chickenEggs.array-morphisms-blas
- chickenPackages_5.chickenEggs.awful-salmonella-tar
- chickenPackages_5.chickenEggs.awful-sql-de-lite
- chickenPackages_5.chickenEggs.awful-postgresql
- chickenPackages_5.chickenEggs.awful-sse
- chickenPackages_5.chickenEggs.awful-ssl
- chickenPackages_5.chickenEggs.awful-static-pages
- chickenPackages_5.chickenEggs.base64
- chickenPackages_5.chickenEggs.awful-sqlite3
- chickenPackages_5.chickenEggs.begin-syntax
- chickenPackages_5.chickenEggs.bencode
- chickenPackages_5.chickenEggs.big-chicken
- chickenPackages_5.chickenEggs.biglists
- chickenPackages_5.chickenEggs.binary-heap
- chickenPackages_5.chickenEggs.binary-search
- chickenPackages_5.chickenEggs.bind
- chickenPackages_5.chickenEggs.bindings
- chickenPackages_5.chickenEggs.bitstring
- chickenPackages_5.chickenEggs.bitwise-utils
- chickenPackages_5.chickenEggs.blas
- chickenPackages_5.chickenEggs.blob-utils
- chickenPackages_5.chickenEggs.bloom-filter
- chickenPackages_5.chickenEggs.blosc
- chickenPackages_5.chickenEggs.box
- chickenPackages_5.chickenEggs.breadcrumbs
- chickenPackages_5.chickenEggs.breadline
- chickenPackages_5.chickenEggs.beaker
- chickenPackages_5.chickenEggs.brev-separate
- chickenPackages_5.chickenEggs.byte-blob
- chickenPackages_5.chickenEggs.cairo
- chickenPackages_5.chickenEggs.call-table-generics
- chickenPackages_5.chickenEggs.callable-data-structures
- chickenPackages_5.chickenEggs.callable-sequences
- chickenPackages_5.chickenEggs.chalk
- chickenPackages_5.chickenEggs.brev
- chickenPackages_5.chickenEggs.check-errors
- chickenPackages_5.chickenEggs.checks
- chickenPackages_5.chickenEggs.chibi-generic
- chickenPackages_5.chickenEggs.chiccup
- chickenPackages_5.chickenEggs.chickadee
- chickenPackages_5.chickenEggs.chicken-belt
- chickenPackages_5.chickenEggs.chicken-blob
- chickenPackages_5.chickenEggs.chicken-doc
- chickenPackages_5.chickenEggs.chicken-doc-admin
- chickenPackages_5.chickenEggs.chicken-doc-html
- chickenPackages_5.chickenEggs.chicken-update
- chickenPackages_5.chickenEggs.cis
- chickenPackages_5.chickenEggs.cjson
- chickenPackages_5.chickenEggs.ck-macros
- chickenPackages_5.chickenEggs.clojurian
- chickenPackages_5.chickenEggs.cluckcheck
- chickenPackages_5.chickenEggs.clucker
- chickenPackages_5.chickenEggs.cmark
- chickenPackages_5.chickenEggs.coin-change
- chickenPackages_5.chickenEggs.color
- chickenPackages_5.chickenEggs.colorize
- chickenPackages_5.chickenEggs.combinators
- chickenPackages_5.chickenEggs.comic-snarfer
- chickenPackages_5.chickenEggs.char-set-literals
- chickenPackages_5.chickenEggs.comparse
- chickenPackages_5.chickenEggs.compile-file
- chickenPackages_5.chickenEggs.concurrent-native-callbacks
- chickenPackages_5.chickenEggs.condition-utils
- chickenPackages_5.chickenEggs.continuations
- chickenPackages_5.chickenEggs.coops
- chickenPackages_5.chickenEggs.coops-utils
- chickenPackages_5.chickenEggs.crc
- chickenPackages_5.chickenEggs.crypt
- chickenPackages_5.chickenEggs.crypto-tools
- chickenPackages_5.chickenEggs.csm
- chickenPackages_5.chickenEggs.cst
- chickenPackages_5.chickenEggs.csv-abnf
- chickenPackages_5.chickenEggs.daemon
- chickenPackages_5.chickenEggs.dataframe
- chickenPackages_5.chickenEggs.datatype
- chickenPackages_5.chickenEggs.dbus
- chickenPackages_5.chickenEggs.debugger-protocol
- chickenPackages_5.chickenEggs.define-er-syntax
- chickenPackages_5.chickenEggs.define-options
- chickenPackages_5.chickenEggs.define-record-and-printer
- chickenPackages_5.chickenEggs.defstruct
- chickenPackages_5.chickenEggs.commands
- chickenPackages_5.chickenEggs.directory-utils
- chickenPackages_5.chickenEggs.disjoint-set
- chickenPackages_5.chickenEggs.doctype
- chickenPackages_5.chickenEggs.dollar
- chickenPackages_5.chickenEggs.dot-locking
- chickenPackages_5.chickenEggs.dotenv
- chickenPackages_5.chickenEggs.dotted-lambdas
- chickenPackages_5.chickenEggs.dwim-sort
- chickenPackages_5.chickenEggs.dyn-vector
- chickenPackages_5.chickenEggs.dynamic-import
- chickenPackages_5.chickenEggs.edn
- chickenPackages_5.chickenEggs.edward
- chickenPackages_5.chickenEggs.egg-tarballs
- chickenPackages_5.chickenEggs.elliptic-curves
- chickenPackages_5.chickenEggs.endian-blob
- chickenPackages_5.chickenEggs.endian-port
- chickenPackages_5.chickenEggs.envsubst
- chickenPackages_5.chickenEggs.digraph
- chickenPackages_5.chickenEggs.epoxy
- chickenPackages_5.chickenEggs.error-utils
- chickenPackages_5.chickenEggs.ephem
- chickenPackages_5.chickenEggs.ersatz
- chickenPackages_5.chickenEggs.estraier-client
- chickenPackages_5.chickenEggs.exif
- chickenPackages_5.chickenEggs.expand-full
- chickenPackages_5.chickenEggs.expat
- chickenPackages_5.chickenEggs.ezd
- chickenPackages_5.chickenEggs.ezxdisp
- chickenPackages_5.chickenEggs.fancypants
- chickenPackages_5.chickenEggs.fast-generic
- chickenPackages_5.chickenEggs.fcp
- chickenPackages_5.chickenEggs.feature-test
- chickenPackages_5.chickenEggs.filepath
- chickenPackages_5.chickenEggs.fix-me-now
- chickenPackages_5.chickenEggs.fmt
- chickenPackages_5.chickenEggs.foof-loop
- chickenPackages_5.chickenEggs.forcible
- chickenPackages_5.chickenEggs.foreigners
- chickenPackages_5.chickenEggs.format
- chickenPackages_5.chickenEggs.fp-utils
- chickenPackages_5.chickenEggs.freetype
- chickenPackages_5.chickenEggs.ftl
- chickenPackages_5.chickenEggs.futures
- chickenPackages_5.chickenEggs.fx-utils
- chickenPackages_5.chickenEggs.geminih
- chickenPackages_5.chickenEggs.gemrefinder
- chickenPackages_5.chickenEggs.genann
- chickenPackages_5.chickenEggs.generalized-arrays
- chickenPackages_5.chickenEggs.generics
- chickenPackages_5.chickenEggs.geo-utils
- chickenPackages_5.chickenEggs.getopt-long
- chickenPackages_5.chickenEggs.getopt-utils
- chickenPackages_5.chickenEggs.ggplot
- chickenPackages_5.chickenEggs.git
- chickenPackages_5.chickenEggs.gl-math
- chickenPackages_5.chickenEggs.gl-type
- chickenPackages_5.chickenEggs.gl-utils
- chickenPackages_5.chickenEggs.glfw3
- chickenPackages_5.chickenEggs.glls
- chickenPackages_5.chickenEggs.gmi
- chickenPackages_5.chickenEggs.gnuplot-pipe
- chickenPackages_5.chickenEggs.gochan
- chickenPackages_5.chickenEggs.graph-bfs
- chickenPackages_5.chickenEggs.graph-cycles
- chickenPackages_5.chickenEggs.graph-dfs
- chickenPackages_5.chickenEggs.graph-scc
- chickenPackages_5.chickenEggs.graph-separators
- chickenPackages_5.chickenEggs.gtk-server
- chickenPackages_5.chickenEggs.hahn
- chickenPackages_5.chickenEggs.hascheme
- chickenPackages_5.chickenEggs.hash-trie
- chickenPackages_5.chickenEggs.heap-o-rama
- chickenPackages_5.chickenEggs.henrietta
- chickenPackages_5.chickenEggs.henrietta-cache
- chickenPackages_5.chickenEggs.henrietta-cache-git
- chickenPackages_5.chickenEggs.hmac
- chickenPackages_5.chickenEggs.holes
- chickenPackages_5.chickenEggs.hopefully
- chickenPackages_5.chickenEggs.html-parser
- chickenPackages_5.chickenEggs.http-client
- chickenPackages_5.chickenEggs.http-curl
- chickenPackages_5.chickenEggs.http-session
- chickenPackages_5.chickenEggs.hyde
- chickenPackages_5.chickenEggs.hyperscene
- chickenPackages_5.chickenEggs.icu
- chickenPackages_5.chickenEggs.image-dimensions
- chickenPackages_5.chickenEggs.imlib2
- chickenPackages_5.chickenEggs.input-parse
- chickenPackages_5.chickenEggs.intarweb
- chickenPackages_5.chickenEggs.integer-map
- chickenPackages_5.chickenEggs.interfaces
- chickenPackages_5.chickenEggs.internet-message
- chickenPackages_5.chickenEggs.introspect
- chickenPackages_5.chickenEggs.ioctl
- chickenPackages_5.chickenEggs.ipfs
- chickenPackages_5.chickenEggs.irc
- chickenPackages_5.chickenEggs.isaac
- chickenPackages_5.chickenEggs.iset
- chickenPackages_5.chickenEggs.iterators
- chickenPackages_5.chickenEggs.jsmin
- chickenPackages_5.chickenEggs.json
- chickenPackages_5.chickenEggs.json-abnf
- chickenPackages_5.chickenEggs.json-rpc
- chickenPackages_5.chickenEggs.espeak
- chickenPackages_5.chickenEggs.lalr
- chickenPackages_5.chickenEggs.latch
- chickenPackages_5.chickenEggs.lay
- chickenPackages_5.chickenEggs.lazy-ffi
- chickenPackages_5.chickenEggs.lazy-seq
- chickenPackages_5.chickenEggs.ldif-sexpr
- chickenPackages_5.chickenEggs.leveldb
- chickenPackages_5.chickenEggs.levenshtein
- chickenPackages_5.chickenEggs.lexgen
- chickenPackages_5.chickenEggs.linenoise
- chickenPackages_5.chickenEggs.list-comprehensions
- chickenPackages_5.chickenEggs.list-utils
- chickenPackages_5.chickenEggs.live-define
- chickenPackages_5.chickenEggs.llama
- chickenPackages_5.chickenEggs.llm
- chickenPackages_5.chickenEggs.llrb-syntax
- chickenPackages_5.chickenEggs.llrb-tree
- chickenPackages_5.chickenEggs.lmdb
- chickenPackages_5.chickenEggs.lmdb-ht
- chickenPackages_5.chickenEggs.locale
- chickenPackages_5.chickenEggs.locals
- chickenPackages_5.chickenEggs.logger
- chickenPackages_5.chickenEggs.loop
- chickenPackages_5.chickenEggs.lowdown
- chickenPackages_5.chickenEggs.kd-tree
- chickenPackages_5.chickenEggs.macaw
- chickenPackages_5.chickenEggs.magic
- chickenPackages_5.chickenEggs.mailbox
- chickenPackages_5.chickenEggs.make
- chickenPackages_5.chickenEggs.make-tests
- chickenPackages_5.chickenEggs.manual-labor
- chickenPackages_5.chickenEggs.markdown-svnwiki
- chickenPackages_5.chickenEggs.match-generics
- chickenPackages_5.chickenEggs.matchable
- chickenPackages_5.chickenEggs.math
- chickenPackages_5.chickenEggs.math-utils
- chickenPackages_5.chickenEggs.mathh
- chickenPackages_5.chickenEggs.matrico
- chickenPackages_5.chickenEggs.md2
- chickenPackages_5.chickenEggs.md5
- chickenPackages_5.chickenEggs.medea
- chickenPackages_5.chickenEggs.memcached
- chickenPackages_5.chickenEggs.memoize
- chickenPackages_5.chickenEggs.memory-mapped-files
- chickenPackages_5.chickenEggs.message-digest
- chickenPackages_5.chickenEggs.message-digest-primitive
- chickenPackages_5.chickenEggs.message-digest-type
- chickenPackages_5.chickenEggs.message-digest-utils
- chickenPackages_5.chickenEggs.messages
- chickenPackages_5.chickenEggs.micro-benchmark
- chickenPackages_5.chickenEggs.micro-stats
- chickenPackages_5.chickenEggs.mini-kanren
- chickenPackages_5.chickenEggs.minissh
- chickenPackages_5.chickenEggs.miscmacros
- chickenPackages_5.chickenEggs.mistie
- chickenPackages_5.chickenEggs.modular-arithmetic
- chickenPackages_5.chickenEggs.module-declarations
- chickenPackages_5.chickenEggs.monad
- chickenPackages_5.chickenEggs.monocypher
- chickenPackages_5.chickenEggs.mosquitto
- chickenPackages_5.chickenEggs.mpd-client
- chickenPackages_5.chickenEggs.lru-cache
- chickenPackages_5.chickenEggs.msgpack
- chickenPackages_5.chickenEggs.multipart-form-data
- chickenPackages_5.chickenEggs.nanograd
- chickenPackages_5.chickenEggs.nanomsg
- chickenPackages_5.chickenEggs.nanosleep
- chickenPackages_5.chickenEggs.natural-sort
- chickenPackages_5.chickenEggs.ncurses
- chickenPackages_5.chickenEggs.nitrate
- chickenPackages_5.chickenEggs.noise
- chickenPackages_5.chickenEggs.npdiff
- chickenPackages_5.chickenEggs.nrepl
- chickenPackages_5.chickenEggs.number-limits
- chickenPackages_5.chickenEggs.oauth
- chickenPackages_5.chickenEggs.oauthtoothy
- chickenPackages_5.chickenEggs.object-evict
- chickenPackages_5.chickenEggs.opencl
- chickenPackages_5.chickenEggs.openssl
- chickenPackages_5.chickenEggs.operations
- chickenPackages_5.chickenEggs.optimism
- chickenPackages_5.chickenEggs.orm
- chickenPackages_5.chickenEggs.orm-db-rqlite
- chickenPackages_5.chickenEggs.orm-db-sqlite
- chickenPackages_5.chickenEggs.packrat
- chickenPackages_5.chickenEggs.pandoc
- chickenPackages_5.chickenEggs.pastiche
- chickenPackages_5.chickenEggs.patch
- chickenPackages_5.chickenEggs.pathname-expand
- chickenPackages_5.chickenEggs.pbkdf2
- chickenPackages_5.chickenEggs.pdf
- chickenPackages_5.chickenEggs.pebble
- chickenPackages_5.chickenEggs.phosphate
- chickenPackages_5.chickenEggs.pigeon-hole
- chickenPackages_5.chickenEggs.pipes
- chickenPackages_5.chickenEggs.pkg-config
- chickenPackages_5.chickenEggs.mpi
- chickenPackages_5.chickenEggs.posix-groups
- chickenPackages_5.chickenEggs.posix-regex
- chickenPackages_5.chickenEggs.posix-shm
- chickenPackages_5.chickenEggs.posix-utils
- chickenPackages_5.chickenEggs.postgresql
- chickenPackages_5.chickenEggs.poule
- chickenPackages_5.chickenEggs.plot
- chickenPackages_5.chickenEggs.premodules
- chickenPackages_5.chickenEggs.preserve
- chickenPackages_5.chickenEggs.procedural-macros
- chickenPackages_5.chickenEggs.procedure-decoration
- chickenPackages_5.chickenEggs.prometheus
- chickenPackages_5.chickenEggs.protobj
- chickenPackages_5.chickenEggs.protobuf
- chickenPackages_5.chickenEggs.prefixes
- chickenPackages_5.chickenEggs.pseudolists
- chickenPackages_5.chickenEggs.pstk
- chickenPackages_5.chickenEggs.pyffi
- chickenPackages_5.chickenEggs.quasiwalk
- chickenPackages_5.chickenEggs.queues
- chickenPackages_5.chickenEggs.pseudo-meta-egg-info
- chickenPackages_5.chickenEggs.r6rs-bytevectors
- chickenPackages_5.chickenEggs.r7rs
- chickenPackages_5.chickenEggs.r7rs-tools
- chickenPackages_5.chickenEggs.rabbit
- chickenPackages_5.chickenEggs.random-mtzig
- chickenPackages_5.chickenEggs.raw
- chickenPackages_5.chickenEggs.qwiki
- chickenPackages_5.chickenEggs.rb-tree
- chickenPackages_5.chickenEggs.rbf
- chickenPackages_5.chickenEggs.record-variants
- chickenPackages_5.chickenEggs.record-vector
- chickenPackages_5.chickenEggs.records
- chickenPackages_5.chickenEggs.redis
- chickenPackages_5.chickenEggs.regex
- chickenPackages_5.chickenEggs.regex-case
- chickenPackages_5.chickenEggs.rest-bind
- chickenPackages_5.chickenEggs.rfc3339
- chickenPackages_5.chickenEggs.ripemd
- chickenPackages_5.chickenEggs.rlimit
- chickenPackages_5.chickenEggs.rocksdb
- chickenPackages_5.chickenEggs.rope
- chickenPackages_5.chickenEggs.rss
- chickenPackages_5.chickenEggs.s11n
- chickenPackages_5.chickenEggs.s48-modules
- chickenPackages_5.chickenEggs.s9fes-char-graphics
- chickenPackages_5.chickenEggs.s9fes-char-graphics-shapes
- chickenPackages_5.chickenEggs.salmonella
- chickenPackages_5.chickenEggs.raylib
- chickenPackages_5.chickenEggs.salmonella-diff
- chickenPackages_5.chickenEggs.salmonella-html-report
- chickenPackages_5.chickenEggs.salmonella-feeds
- chickenPackages_5.chickenEggs.sandbox
- chickenPackages_5.chickenEggs.scan-input-lines
- chickenPackages_5.chickenEggs.schematic
- chickenPackages_5.chickenEggs.schematra
- chickenPackages_5.chickenEggs.schematra-csrf
- chickenPackages_5.chickenEggs.schematra-session
- chickenPackages_5.chickenEggs.scheme-indent
- chickenPackages_5.chickenEggs.scheme2c-compatibility
- chickenPackages_5.chickenEggs.salt
- chickenPackages_5.chickenEggs.scmfmt
- chickenPackages_5.chickenEggs.scsh-process
- chickenPackages_5.chickenEggs.scss
- chickenPackages_5.chickenEggs.sdl-base
- chickenPackages_5.chickenEggs.sdl2
- chickenPackages_5.chickenEggs.sdl2-image
- chickenPackages_5.chickenEggs.sdl2-ttf
- chickenPackages_5.chickenEggs.scm2wiki
- chickenPackages_5.chickenEggs.sendfile
- chickenPackages_5.chickenEggs.sequences
- chickenPackages_5.chickenEggs.sequences-utils
- chickenPackages_5.chickenEggs.server-test
- chickenPackages_5.chickenEggs.sexp-diff
- chickenPackages_5.chickenEggs.sexpc
- chickenPackages_5.chickenEggs.sha1
- chickenPackages_5.chickenEggs.sha2
- chickenPackages_5.chickenEggs.shell
- chickenPackages_5.chickenEggs.shen
- chickenPackages_5.chickenEggs.silex
- chickenPackages_5.chickenEggs.simple-binds
- chickenPackages_5.chickenEggs.simple-cells
- chickenPackages_5.chickenEggs.simple-contracts
- chickenPackages_5.chickenEggs.simple-exceptions
- chickenPackages_5.chickenEggs.simple-logger
- chickenPackages_5.chickenEggs.simple-loops
- chickenPackages_5.chickenEggs.simple-md5
- chickenPackages_5.chickenEggs.simple-sequences
- chickenPackages_5.chickenEggs.simple-sha1
- chickenPackages_5.chickenEggs.simple-tests
- chickenPackages_5.chickenEggs.simple-timer
- chickenPackages_5.chickenEggs.siphash
- chickenPackages_5.chickenEggs.skiplists
- chickenPackages_5.chickenEggs.slib-arraymap
- chickenPackages_5.chickenEggs.slib-charplot
- chickenPackages_5.chickenEggs.slib-compat
- chickenPackages_5.chickenEggs.slice
- chickenPackages_5.chickenEggs.slset
- chickenPackages_5.chickenEggs.smtp
- chickenPackages_5.chickenEggs.snowtar
- chickenPackages_5.chickenEggs.socket
- chickenPackages_5.chickenEggs.soil
- chickenPackages_5.chickenEggs.sparse-vectors
- chickenPackages_5.chickenEggs.spiffy
- chickenPackages_5.chickenEggs.spiffy-cgi-handlers
- chickenPackages_5.chickenEggs.spiffy-cookies
- chickenPackages_5.chickenEggs.spiffy-directory-listing
- chickenPackages_5.chickenEggs.spiffy-request-vars
- chickenPackages_5.chickenEggs.spiffy-sexpr-log
- chickenPackages_5.chickenEggs.spiffy-uri-match
- chickenPackages_5.chickenEggs.semantic-version
- chickenPackages_5.chickenEggs.sql-de-lite
- chickenPackages_5.chickenEggs.sql-null
- chickenPackages_5.chickenEggs.sqlite3
- chickenPackages_5.chickenEggs.srfi-1
- chickenPackages_5.chickenEggs.srfi-101
- chickenPackages_5.chickenEggs.srfi-105
- chickenPackages_5.chickenEggs.srfi-111
- chickenPackages_5.chickenEggs.srfi-113
- chickenPackages_5.chickenEggs.srfi-115
- chickenPackages_5.chickenEggs.srfi-116
- chickenPackages_5.chickenEggs.srfi-117
- chickenPackages_5.chickenEggs.srfi-121
- chickenPackages_5.chickenEggs.srfi-123
- chickenPackages_5.chickenEggs.srfi-127
- chickenPackages_5.chickenEggs.srfi-128
- chickenPackages_5.chickenEggs.srfi-13
- chickenPackages_5.chickenEggs.srfi-130
- chickenPackages_5.chickenEggs.srfi-132
- chickenPackages_5.chickenEggs.srfi-133
- chickenPackages_5.chickenEggs.srfi-134
- chickenPackages_5.chickenEggs.srfi-135
- chickenPackages_5.chickenEggs.srfi-14
- chickenPackages_5.chickenEggs.srfi-141
- chickenPackages_5.chickenEggs.srfi-143
- chickenPackages_5.chickenEggs.srfi-144
- chickenPackages_5.chickenEggs.srfi-145
- chickenPackages_5.chickenEggs.srfi-146
- chickenPackages_5.chickenEggs.srfi-151
- chickenPackages_5.chickenEggs.srfi-152
- chickenPackages_5.chickenEggs.srfi-158
- chickenPackages_5.chickenEggs.srfi-160
- chickenPackages_5.chickenEggs.srfi-170
- chickenPackages_5.chickenEggs.srfi-171
- chickenPackages_5.chickenEggs.srfi-173
- chickenPackages_5.chickenEggs.srfi-174
- chickenPackages_5.chickenEggs.srfi-178
- chickenPackages_5.chickenEggs.srfi-179
- chickenPackages_5.chickenEggs.srfi-18
- chickenPackages_5.chickenEggs.srfi-180
- chickenPackages_5.chickenEggs.srfi-189
- chickenPackages_5.chickenEggs.srfi-19
- chickenPackages_5.chickenEggs.srfi-193
- chickenPackages_5.chickenEggs.srfi-195
- chickenPackages_5.chickenEggs.srfi-196
- chickenPackages_5.chickenEggs.srfi-197
- chickenPackages_5.chickenEggs.srfi-203
- chickenPackages_5.chickenEggs.srfi-207
- chickenPackages_5.chickenEggs.srfi-209
- chickenPackages_5.chickenEggs.srfi-214
- chickenPackages_5.chickenEggs.srfi-216
- chickenPackages_5.chickenEggs.srfi-217
- chickenPackages_5.chickenEggs.srfi-225
- chickenPackages_5.chickenEggs.srfi-227
- chickenPackages_5.chickenEggs.srfi-228
- chickenPackages_5.chickenEggs.srfi-232
- chickenPackages_5.chickenEggs.srfi-25
- chickenPackages_5.chickenEggs.srfi-253
- chickenPackages_5.chickenEggs.srfi-259
- chickenPackages_5.chickenEggs.srfi-29
- chickenPackages_5.chickenEggs.srfi-34
- chickenPackages_5.chickenEggs.srfi-35
- chickenPackages_5.chickenEggs.srfi-37
- chickenPackages_5.chickenEggs.srfi-4-comprehensions
- chickenPackages_5.chickenEggs.srfi-41
- chickenPackages_5.chickenEggs.srfi-42
- chickenPackages_5.chickenEggs.srfi-45
- chickenPackages_5.chickenEggs.srfi-47
- chickenPackages_5.chickenEggs.srfi-5
- chickenPackages_5.chickenEggs.spock
- chickenPackages_5.chickenEggs.srfi-60
- chickenPackages_5.chickenEggs.srfi-63
- chickenPackages_5.chickenEggs.srfi-64
- chickenPackages_5.chickenEggs.srfi-66
- chickenPackages_5.chickenEggs.srfi-69
- chickenPackages_5.chickenEggs.srfi-69-weak
- chickenPackages_5.chickenEggs.srfi-71
- chickenPackages_5.chickenEggs.srfi-74
- chickenPackages_5.chickenEggs.srfi-78
- chickenPackages_5.chickenEggs.srfi-90
- chickenPackages_5.chickenEggs.srfi-94
- chickenPackages_5.chickenEggs.srfi-95
- chickenPackages_5.chickenEggs.srfi-99
- chickenPackages_5.chickenEggs.ssax
- chickenPackages_5.chickenEggs.ssql
- chickenPackages_5.chickenEggs.stack
- chickenPackages_5.chickenEggs.stalin
- chickenPackages_5.chickenEggs.states
- chickenPackages_5.chickenEggs.statistics
- chickenPackages_5.chickenEggs.stb-image
- chickenPackages_5.chickenEggs.stb-image-resize
- chickenPackages_5.chickenEggs.stb-image-write
- chickenPackages_5.chickenEggs.stemmer
- chickenPackages_5.chickenEggs.stfl
- chickenPackages_5.chickenEggs.string-utils
- chickenPackages_5.chickenEggs.strse
- chickenPackages_5.chickenEggs.svgpath
- chickenPackages_5.chickenEggs.svn-client
- chickenPackages_5.chickenEggs.svnwiki-sxml
- chickenPackages_5.chickenEggs.svnwiki2html
- chickenPackages_5.chickenEggs.sxml-modifications
- chickenPackages_5.chickenEggs.sxml-serializer
- chickenPackages_5.chickenEggs.sxml-transforms
- chickenPackages_5.chickenEggs.sxpath
- chickenPackages_5.chickenEggs.symbol-utils
- chickenPackages_5.chickenEggs.synch
- chickenPackages_5.chickenEggs.sysexits
- chickenPackages_5.chickenEggs.system
- chickenPackages_5.chickenEggs.system-information
- chickenPackages_5.chickenEggs.tabular
- chickenPackages_5.chickenEggs.taglib
- chickenPackages_5.chickenEggs.tcp-server
- chickenPackages_5.chickenEggs.tcp6
- chickenPackages_5.chickenEggs.termbox
- chickenPackages_5.chickenEggs.test
- chickenPackages_5.chickenEggs.test-generative
- chickenPackages_5.chickenEggs.test-new-egg
- chickenPackages_5.chickenEggs.test-utils
- chickenPackages_5.chickenEggs.this
- chickenPackages_5.chickenEggs.srfi-51
- chickenPackages_5.chickenEggs.tiger-hash
- chickenPackages_5.chickenEggs.tiny-prolog
- chickenPackages_5.chickenEggs.tokyocabinet
- chickenPackages_5.chickenEggs.toml
- chickenPackages_5.chickenEggs.topham
- chickenPackages_5.chickenEggs.trace
- chickenPackages_5.chickenEggs.transducers
- chickenPackages_5.chickenEggs.transmission
- chickenPackages_5.chickenEggs.traversal
- chickenPackages_5.chickenEggs.tree
- chickenPackages_5.chickenEggs.tree-walkers
- chickenPackages_5.chickenEggs.trie
- chickenPackages_5.chickenEggs.tweetnacl
- chickenPackages_5.chickenEggs.type-extensions
- chickenPackages_5.chickenEggs.typeclass
- chickenPackages_5.chickenEggs.typed-records
- chickenPackages_5.chickenEggs.udp
- chickenPackages_5.chickenEggs.udp6
- chickenPackages_5.chickenEggs.unitconv
- chickenPackages_5.chickenEggs.unitex-named-chars
- chickenPackages_5.chickenEggs.unsafe
- chickenPackages_5.chickenEggs.uri-common
- chickenPackages_5.chickenEggs.uri-generic
- chickenPackages_5.chickenEggs.uri-match
- chickenPackages_5.chickenEggs.utf8
- chickenPackages_5.chickenEggs.uuid
- chickenPackages_5.chickenEggs.uuid-lib
- chickenPackages_5.chickenEggs.vandusen
- chickenPackages_5.chickenEggs.varg
- chickenPackages_5.chickenEggs.vector-lib
- chickenPackages_5.chickenEggs.vectr
- chickenPackages_5.chickenEggs.vlist
- chickenPackages_5.chickenEggs.web-colors
- chickenPackages_5.chickenEggs.with-current-directory
- chickenPackages_5.chickenEggs.ws-client
- chickenPackages_5.chickenEggs.x11-colors
- chickenPackages_5.chickenEggs.xdg-basedir
- chickenPackages_5.chickenEggs.xj
- chickenPackages_5.chickenEggs.xlib
- chickenPackages_5.chickenEggs.xml-rpc
- chickenPackages_5.chickenEggs.yaml
- chickenPackages_5.chickenEggs.yasos
- chickenPackages_5.chickenEggs.z3
- chickenPackages_5.chickenEggs.zlib
- chickenPackages_5.chickenEggs.zmq
- chickenPackages_5.chickenEggs.zshbrev
- chickenPackages_5.chickenEggs.zstd
- chickenPackages_5.chickenEggs.zxcvbn
- egg2nix (chickenPackages_5.egg2nix)
- chickenPackages_6.chicken
- chickenPackages_6.chickenEggs.abbrev
- chickenPackages_6.chickenEggs.abnf
- chickenPackages_6.chickenEggs.address-info
- chickenPackages_6.chickenEggs.advice
- chickenPackages_6.chickenEggs.amb
- chickenPackages_6.chickenEggs.apropos
- chickenPackages_6.chickenEggs.array-morphisms
- chickenPackages_6.chickenEggs.array-morphisms-blas
- chickenPackages_6.chickenEggs.autocompile
- chickenPackages_6.chickenEggs.awful
- chickenPackages_6.chickenEggs.awful-main
- chickenPackages_6.chickenEggs.awful-sse
- chickenPackages_6.chickenEggs.base64
- chickenPackages_6.chickenEggs.bb
- chickenPackages_5.chickenEggs.tick
- chickenPackages_6.chickenEggs.big-chicken
- chickenPackages_6.chickenEggs.bind
- chickenPackages_6.chickenEggs.bitwise-utils
- chickenPackages_6.chickenEggs.blas
- chickenPackages_6.chickenEggs.begin-syntax
- chickenPackages_6.chickenEggs.box
- chickenPackages_6.chickenEggs.breadline
- chickenPackages_6.chickenEggs.brev-separate
- chickenPackages_6.chickenEggs.bvconv
- chickenPackages_6.chickenEggs.byte-sequence
- chickenPackages_6.chickenEggs.bytevector-utils
- chickenPackages_6.chickenEggs.cairo
- chickenPackages_6.chickenEggs.chalk
- chickenPackages_6.chickenEggs.char-set-literals
- chickenPackages_6.chickenEggs.check-errors
- chickenPackages_6.chickenEggs.chibi-app
- chickenPackages_6.chickenEggs.chibi-config
- chickenPackages_6.chickenEggs.chibi-crypto
- chickenPackages_6.chickenEggs.chibi-diff
- chickenPackages_6.chickenEggs.chibi-edit-distance
- chickenPackages_6.chickenEggs.chibi-generic
- chickenPackages_6.chickenEggs.chibi-math
- chickenPackages_6.chickenEggs.chibi-term
- chickenPackages_6.chickenEggs.chicken-blob
- chickenPackages_6.chickenEggs.chicken-doc
- chickenPackages_6.chickenEggs.bloom-filter
- chickenPackages_6.chickenEggs.chicken-update
- chickenPackages_6.chickenEggs.cis
- chickenPackages_6.chickenEggs.clojurian
- chickenPackages_6.chickenEggs.coin-change
- chickenPackages_6.chickenEggs.color
- chickenPackages_6.chickenEggs.colorize
- chickenPackages_6.chickenEggs.commands
- chickenPackages_6.chickenEggs.comparse
- chickenPackages_6.chickenEggs.compile-file
- chickenPackages_6.chickenEggs.condition-utils
- chickenPackages_6.chickenEggs.chicken-doc-html
- chickenPackages_6.chickenEggs.coops
- chickenPackages_6.chickenEggs.coops-utils
- chickenPackages_6.chickenEggs.crunch
- chickenPackages_6.chickenEggs.csm
- chickenPackages_6.chickenEggs.csv-abnf
- chickenPackages_6.chickenEggs.dataframe
- chickenPackages_6.chickenEggs.datatype
- chickenPackages_6.chickenEggs.define-options
- chickenPackages_6.chickenEggs.defstruct
- chickenPackages_6.chickenEggs.digraph
- chickenPackages_6.chickenEggs.disjoint-set
- chickenPackages_6.chickenEggs.doctype
- chickenPackages_6.chickenEggs.dollar
- chickenPackages_6.chickenEggs.dot-locking
- chickenPackages_6.chickenEggs.dotenv
- chickenPackages_6.chickenEggs.dynamic-import
- chickenPackages_6.chickenEggs.edward
- chickenPackages_6.chickenEggs.egg-tarballs
- chickenPackages_6.chickenEggs.ersatz
- chickenPackages_6.chickenEggs.constructive-solid-geometry
- chickenPackages_6.chickenEggs.expand-full
- chickenPackages_6.chickenEggs.ezxdisp
- chickenPackages_6.chickenEggs.espeak
- chickenPackages_6.chickenEggs.fast-generic
- chickenPackages_6.chickenEggs.fcp
- chickenPackages_6.chickenEggs.filepath
- chickenPackages_6.chickenEggs.fmt
- chickenPackages_6.chickenEggs.foreigners
- chickenPackages_6.chickenEggs.format
- chickenPackages_6.chickenEggs.fp
- chickenPackages_6.chickenEggs.fp-utils
- chickenPackages_6.chickenEggs.ftl
- chickenPackages_6.chickenEggs.futures
- chickenPackages_6.chickenEggs.fx-utils
- chickenPackages_6.chickenEggs.genann
- chickenPackages_6.chickenEggs.generalized-arrays
- chickenPackages_6.chickenEggs.getopt-long
- chickenPackages_6.chickenEggs.getopt-utils
- chickenPackages_6.chickenEggs.graph-bfs
- chickenPackages_6.chickenEggs.graph-cycles
- chickenPackages_6.chickenEggs.graph-dfs
- chickenPackages_6.chickenEggs.graph-scc
- chickenPackages_6.chickenEggs.hascheme
- chickenPackages_6.chickenEggs.hash-trie
- chickenPackages_6.chickenEggs.henrietta
- chickenPackages_6.chickenEggs.henrietta-cache
- chickenPackages_6.chickenEggs.henrietta-cache-git
- chickenPackages_6.chickenEggs.hmac
- chickenPackages_6.chickenEggs.html-parser
- chickenPackages_6.chickenEggs.http-client
- chickenPackages_6.chickenEggs.http-session
- chickenPackages_6.chickenEggs.icu
- chickenPackages_6.chickenEggs.input-parse
- chickenPackages_6.chickenEggs.intarweb
- chickenPackages_6.chickenEggs.integer-map
- chickenPackages_6.chickenEggs.internet-message
- chickenPackages_6.chickenEggs.iset
- chickenPackages_6.chickenEggs.json
- chickenPackages_6.chickenEggs.json-abnf
- chickenPackages_6.chickenEggs.json-rpc
- chickenPackages_6.chickenEggs.kd-tree
- chickenPackages_6.chickenEggs.lalr
- chickenPackages_6.chickenEggs.fancypants
- chickenPackages_6.chickenEggs.lazy-ffi
- chickenPackages_6.chickenEggs.lazy-seq
- chickenPackages_6.chickenEggs.leptonic
- chickenPackages_6.chickenEggs.leveldb
- chickenPackages_6.chickenEggs.levenshtein
- chickenPackages_6.chickenEggs.lexgen
- chickenPackages_6.chickenEggs.linenoise
- chickenPackages_6.chickenEggs.list-utils
- chickenPackages_6.chickenEggs.locale
- chickenPackages_6.chickenEggs.lowdown
- chickenPackages_6.chickenEggs.mailbox
- chickenPackages_6.chickenEggs.make
- chickenPackages_6.chickenEggs.manual-labor
- chickenPackages_6.chickenEggs.matchable
- chickenPackages_6.chickenEggs.matchertext
- chickenPackages_6.chickenEggs.math-utils
- chickenPackages_6.chickenEggs.mathh
- chickenPackages_6.chickenEggs.md2
- chickenPackages_6.chickenEggs.md5
- chickenPackages_6.chickenEggs.memcached
- chickenPackages_6.chickenEggs.memoize
- chickenPackages_6.chickenEggs.memory-mapped-files
- chickenPackages_6.chickenEggs.message-digest
- chickenPackages_6.chickenEggs.message-digest-primitive
- chickenPackages_6.chickenEggs.message-digest-type
- chickenPackages_6.chickenEggs.message-digest-utility
- chickenPackages_6.chickenEggs.message-digest-utils
- chickenPackages_6.chickenEggs.micro-benchmark
- chickenPackages_6.chickenEggs.micro-stats
- chickenPackages_6.chickenEggs.mini-kanren
- chickenPackages_6.chickenEggs.miscmacros
- chickenPackages_6.chickenEggs.module-declarations
- chickenPackages_6.chickenEggs.moremacros
- chickenPackages_6.chickenEggs.mpi
- chickenPackages_6.chickenEggs.msgpack
- chickenPackages_6.chickenEggs.lay
- chickenPackages_6.chickenEggs.object-evict
- chickenPackages_6.chickenEggs.openssl
- chickenPackages_6.chickenEggs.optimism
- chickenPackages_6.chickenEggs.packrat
- chickenPackages_6.chickenEggs.patch
- chickenPackages_6.chickenEggs.pbkdf2
- chickenPackages_6.chickenEggs.npdiff
- chickenPackages_6.chickenEggs.posix-groups
- chickenPackages_6.chickenEggs.posix-regex
- chickenPackages_6.chickenEggs.posix-utils
- chickenPackages_6.chickenEggs.postgresql
- chickenPackages_6.chickenEggs.poule
- chickenPackages_6.chickenEggs.prefixes
- chickenPackages_6.chickenEggs.prometheus
- chickenPackages_6.chickenEggs.pserializer
- chickenPackages_6.chickenEggs.pseudo-meta-egg-info
- chickenPackages_6.chickenEggs.quasiwalk
- chickenPackages_6.chickenEggs.queues
- chickenPackages_6.chickenEggs.qwiki
- chickenPackages_6.chickenEggs.r6rs-bytevectors
- chickenPackages_6.chickenEggs.rabbit
- chickenPackages_6.chickenEggs.random-mtzig
- chickenPackages_6.chickenEggs.rb-tree
- chickenPackages_6.chickenEggs.record-variants
- chickenPackages_6.chickenEggs.record-vector
- chickenPackages_6.chickenEggs.records
- chickenPackages_6.chickenEggs.redis
- chickenPackages_6.chickenEggs.regex
- chickenPackages_6.chickenEggs.rfc3339
- chickenPackages_6.chickenEggs.ripemd
- chickenPackages_6.chickenEggs.rss
- chickenPackages_6.chickenEggs.salmonella
- chickenPackages_6.chickenEggs.salmonella-diff
- chickenPackages_6.chickenEggs.salmonella-html-report
- chickenPackages_6.chickenEggs.salt
- chickenPackages_6.chickenEggs.scsh-process
- chickenPackages_6.chickenEggs.sendfile
- chickenPackages_6.chickenEggs.sequences
- chickenPackages_6.chickenEggs.sequences-utils
- chickenPackages_6.chickenEggs.server-test
- chickenPackages_6.chickenEggs.sexp-diff
- chickenPackages_6.chickenEggs.sha1
- chickenPackages_6.chickenEggs.sha2
- chickenPackages_6.chickenEggs.shell
- chickenPackages_6.chickenEggs.silex
- chickenPackages_6.chickenEggs.simple-logger
- chickenPackages_6.chickenEggs.simple-md5
- chickenPackages_6.chickenEggs.simple-sha1
- chickenPackages_6.chickenEggs.slib-arraymap
- chickenPackages_6.chickenEggs.slib-charplot
- chickenPackages_6.chickenEggs.slib-compat
- chickenPackages_6.chickenEggs.slib-wt-tree
- chickenPackages_6.chickenEggs.slset
- chickenPackages_6.chickenEggs.smtp
- chickenPackages_6.chickenEggs.sparse-vectors
- chickenPackages_6.chickenEggs.spiffy
- chickenPackages_6.chickenEggs.spiffy-cookies
- chickenPackages_6.chickenEggs.spiffy-request-vars
- chickenPackages_6.chickenEggs.sql-null
- chickenPackages_6.chickenEggs.srfi-1
- chickenPackages_6.chickenEggs.srfi-105
- chickenPackages_6.chickenEggs.srfi-113
- chickenPackages_6.chickenEggs.srfi-115
- chickenPackages_6.chickenEggs.srfi-116
- chickenPackages_6.chickenEggs.srfi-117
- chickenPackages_6.chickenEggs.srfi-123
- chickenPackages_6.chickenEggs.pebble
- chickenPackages_6.chickenEggs.srfi-127
- chickenPackages_6.chickenEggs.srfi-13
- chickenPackages_6.chickenEggs.srfi-128
- chickenPackages_6.chickenEggs.srfi-133
- chickenPackages_6.chickenEggs.srfi-134
- chickenPackages_6.chickenEggs.srfi-137
- chickenPackages_6.chickenEggs.srfi-14
- chickenPackages_6.chickenEggs.srfi-141
- chickenPackages_6.chickenEggs.srfi-143
- chickenPackages_6.chickenEggs.srfi-144
- chickenPackages_6.chickenEggs.srfi-151
- chickenPackages_6.chickenEggs.srfi-152
- chickenPackages_6.chickenEggs.srfi-158
- chickenPackages_6.chickenEggs.srfi-160
- chickenPackages_6.chickenEggs.srfi-162
- chickenPackages_6.chickenEggs.srfi-178
- chickenPackages_6.chickenEggs.srfi-179
- chickenPackages_6.chickenEggs.srfi-18
- chickenPackages_6.chickenEggs.srfi-180
- chickenPackages_6.chickenEggs.srfi-189
- chickenPackages_6.chickenEggs.srfi-19
- chickenPackages_6.chickenEggs.srfi-196
- chickenPackages_6.chickenEggs.srfi-197
- chickenPackages_6.chickenEggs.srfi-207
- chickenPackages_6.chickenEggs.srfi-209
- chickenPackages_6.chickenEggs.srfi-232
- chickenPackages_6.chickenEggs.srfi-233
- chickenPackages_6.chickenEggs.srfi-253
- chickenPackages_6.chickenEggs.srfi-259
- chickenPackages_6.chickenEggs.srfi-132
- chickenPackages_6.chickenEggs.srfi-271
- chickenPackages_6.chickenEggs.srfi-278
- chickenPackages_6.chickenEggs.srfi-29
- chickenPackages_6.chickenEggs.srfi-34
- chickenPackages_6.chickenEggs.srfi-35
- chickenPackages_6.chickenEggs.srfi-37
- chickenPackages_6.chickenEggs.srfi-38
- chickenPackages_6.chickenEggs.srfi-41
- chickenPackages_6.chickenEggs.srfi-42
- chickenPackages_6.chickenEggs.srfi-48
- chickenPackages_6.chickenEggs.srfi-5
- chickenPackages_6.chickenEggs.srfi-63
- chickenPackages_6.chickenEggs.srfi-64
- chickenPackages_6.chickenEggs.srfi-69
- chickenPackages_6.chickenEggs.srfi-69-weak
- chickenPackages_6.chickenEggs.srfi-78
- chickenPackages_6.chickenEggs.srfi-99
- chickenPackages_6.chickenEggs.ssax
- chickenPackages_6.chickenEggs.stack
- chickenPackages_6.chickenEggs.stalin
- chickenPackages_6.chickenEggs.statistics
- chickenPackages_6.chickenEggs.string-utils
- chickenPackages_6.chickenEggs.stty
- chickenPackages_6.chickenEggs.svn-client
- chickenPackages_6.chickenEggs.svnwiki-sxml
- chickenPackages_6.chickenEggs.svnwiki2html
- chickenPackages_6.chickenEggs.sxml-serializer
- chickenPackages_6.chickenEggs.sxml-transforms
- chickenPackages_6.chickenEggs.sxpath
- chickenPackages_6.chickenEggs.symbol-utils
- chickenPackages_6.chickenEggs.synch
- chickenPackages_6.chickenEggs.tabular
- chickenPackages_6.chickenEggs.tcprepl
- chickenPackages_6.chickenEggs.test
- chickenPackages_6.chickenEggs.test-new-egg
- chickenPackages_6.chickenEggs.test-utils
- chickenPackages_6.chickenEggs.this
- chickenPackages_6.chickenEggs.thread-utils
- chickenPackages_6.chickenEggs.tick
- chickenPackages_6.chickenEggs.tiger-hash
- chickenPackages_6.chickenEggs.timed-resource
- chickenPackages_6.chickenEggs.tiny-prolog
- chickenPackages_6.chickenEggs.totp
- chickenPackages_6.chickenEggs.trace
- chickenPackages_6.chickenEggs.transducers
- chickenPackages_6.chickenEggs.trie
- chickenPackages_6.chickenEggs.typeclass
- chickenPackages_6.chickenEggs.typed-records
- chickenPackages_6.chickenEggs.unitconv
- chickenPackages_6.chickenEggs.uri-common
- chickenPackages_6.chickenEggs.uri-generic
- chickenPackages_6.chickenEggs.uri-match
- chickenPackages_6.chickenEggs.utf8
- chickenPackages_6.chickenEggs.varg
- chickenPackages_6.chickenEggs.vector-lib
- chickenPackages_6.chickenEggs.vlist
- chickenPackages_6.chickenEggs.wl-pprint
- chickenPackages_6.chickenEggs.x11-colors
- chickenPackages_6.chickenEggs.xdg-basedir
- chickenPackages_6.chickenEggs.yasos
- chickenPackages_6.chickenEggs.srfi-27
- nixpkgs-manual

---

Error logs: `aarch64-darwin`

chickenPackages_5.chickenEggs.dust
<pre>	dust.scm:38	  (import74 (chicken io) (chicken process))
	dust.scm:38	  (##core#begin (##core#require extras chicken.io) (##core#require posix chicken.process))
	dust.scm:38	  (##core#require extras chicken.io)
	&lt;syntax&gt;	  (chicken.load#load-unit (##core#quote extras) (##core#quote #f) (##core#quote #f))
	&lt;syntax&gt;	  (##core#quote extras)
	&lt;syntax&gt;	  (##core#quote #f)
	&lt;syntax&gt;	  (##core#quote #f)
	dust.scm:38	  (##core#require posix chicken.process)
	&lt;syntax&gt;	  (chicken.load#load-unit (##core#quote posix) (##core#quote #f) (##core#quote #f))
	&lt;syntax&gt;	  (##core#quote posix)
	&lt;syntax&gt;	  (##core#quote #f)
	&lt;syntax&gt;	  (##core#quote #f)
	&lt;eval&gt;	  (chicken.load#load-unit (##core#quote extras) (##core#quote #f) (##core#quote #f))
	&lt;eval&gt;	  (chicken.load#load-unit (##core#quote posix) (##core#quote #f) (##core#quote #f))	&lt;--

Error: shell command terminated with non-zero exit status 17920: &#x27;/nix/store/w2114khnazlclg59ky5j06k1lq78m6dk-chicken-5.4.0/bin/chicken&#x27; &#x27;dust.scm&#x27; -output-file &#x27;/nix/var/nix/builds/nix-30809-4154361972/dust-0.0.16/dust.c&#x27; &#x27;-setup-mode&#x27; &#x27;-include-path&#x27; &#x27;/nix/var/nix/builds/nix-30809-4154361972/dust-0.0.16&#x27; &#x27;-extend&#x27; &#x27;module-declarations&#x27;

Error: shell command terminated with nonzero exit code
256
&quot;sh /nix/var/nix/builds/nix-30809-4154361972/dust-0.0.16/dust.build.sh&quot;</pre>

chickenPackages_5.chickenEggs.fusion-arrays
<pre>source root is fusion-arrays-1.0
setting SOURCE_DATE_EPOCH to timestamp 964044000 of file &quot;fusion-arrays-1.0/fusion-arrays.scm&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
building fusion-arrays
   /nix/store/w2114khnazlclg59ky5j06k1lq78m6dk-chicken-5.4.0/bin/csc -host -s -c -C -I/nix/var/nix/builds/nix-30809-4154361816/fusion-arrays-1.0 -O2 -d1 /nix/var/nix/builds/nix-30809-4154361816/fusion-arrays-1.0/fft_serial.c -o /nix/var/nix/builds/nix-30809-4154361816/fusion-arrays-1.0/fft_serial.o
/nix/var/nix/builds/nix-30809-4154361816/fusion-arrays-1.0/fft_serial.c:6:11: fatal error: &#x27;omp.h&#x27; file not found
    6 | # include &lt;omp.h&gt;
      |           ^~~~~~~
1 error generated.

Error: shell command terminated with non-zero exit status 256: &#x27;clang&#x27; &#x27;/nix/var/nix/builds/nix-30809-4154361816/fusion-arrays-1.0/fft_serial.c&#x27; -o &#x27;/nix/var/nix/builds/nix-30809-4154361816/fusion-arrays-1.0/fft_serial.o&#x27; -c  &#x27;-fno-strict-aliasing&#x27; &#x27;-fwrapv&#x27; &#x27;-fno-common&#x27; &#x27;-DHAVE_CHICKEN_CONFIG_H&#x27; &#x27;-DC_ENABLE_PTABLES&#x27; &#x27;-Os&#x27; &#x27;-fomit-frame-pointer&#x27; &#x27;-fPIC&#x27; &#x27;-DPIC&#x27; &#x27;-DC_SHARED&#x27; &#x27;-I/nix/var/nix/builds/nix-30809-4154361816/fusion-arrays-1.0&#x27; &#x27;-I/nix/store/w2114khnazlclg59ky5j06k1lq78m6dk-chicken-5.4.0/include/chicken&#x27;

Error: shell command terminated with nonzero exit code
256
&quot;sh /nix/var/nix/builds/nix-30809-4154361816/fusion-arrays-1.0/fusion-arrays.build.sh&quot;</pre>

chickenPackages_5.chickenEggs.hypergiant
<pre>   /nix/store/w2114khnazlclg59ky5j06k1lq78m6dk-chicken-5.4.0/bin/csc -host -D compiling-extension -J -s -regenerate-import-libraries -setup-mode -I /nix/var/nix/builds/nix-30809-4154362043/hypergiant-0.5.3 -C -I/nix/var/nix/builds/nix-30809-4154362043/hypergiant-0.5.3 -O3 -d0 particles.scm -o /nix/var/nix/builds/nix-30809-4154362043/hypergiant-0.5.3/hypergiant-particles.so
Undefined symbols for architecture arm64:
  &quot;_hpsAddNode&quot;, referenced from:
      _hpgAddEmitter in hypergiant-particles.o
  &quot;_hpsCurrentCamera&quot;, referenced from:
      _particleSort in hypergiant-particles.o
  &quot;_hpsFurtherFromCamera&quot;, referenced from:
      _particleSort in hypergiant-particles.o
  &quot;_hpsNodeData&quot;, referenced from:
      _hpgParticlesVisibleNode in hypergiant-particles.o
  &quot;_hpsSetNodeExtension&quot;, referenced from:
      _hpgAddEmitter in hypergiant-particles.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)

Error: shell command terminated with non-zero exit status 256: &#x27;clang&#x27; &#x27;/nix/var/nix/builds/nix-30809-4154362043/hypergiant-0.5.3/hypergiant-particles.o&#x27; -o &#x27;/nix/var/nix/builds/nix-30809-4154362043/hypergiant-0.5.3/hypergiant-particles.so&#x27; &#x27;-headerpad_max_install_names&#x27; &#x27;-bundle&#x27; &#x27;-headerpad_max_install_names&#x27; &#x27;-L/nix/store/m2msjs0xrwq240hplz5hzjnad5hm2qb9-chicken-5.4.0-lib/lib&#x27; -lchicken -lm

Error: shell command terminated with nonzero exit code
256
&quot;sh /nix/var/nix/builds/nix-30809-4154362043/hypergiant-0.5.3/hypergiant.build.sh&quot;</pre>

chickenPackages_5.chickenEggs.libyaml
<pre>   /nix/store/w2114khnazlclg59ky5j06k1lq78m6dk-chicken-5.4.0/bin/csc -setup-mode -s -host -I /nix/var/nix/builds/nix-30809-4154361531/libyaml-2.0.1 -C -I/nix/var/nix/builds/nix-30809-4154361531/libyaml-2.0.1 -C -I./git/github/pantoniou/libfyaml/include/. libfyaml.yaml2ss.import.scm -o /nix/var/nix/builds/nix-30809-4154361531/libyaml-2.0.1/libfyaml.yaml2ss.import.so
   /nix/store/w2114khnazlclg59ky5j06k1lq78m6dk-chicken-5.4.0/bin/csc -host -D compiling-extension -J -s -regenerate-import-libraries -setup-mode -I /nix/var/nix/builds/nix-30809-4154361531/libyaml-2.0.1 -C -I/nix/var/nix/builds/nix-30809-4154361531/libyaml-2.0.1 -C -I./git/github/pantoniou/libfyaml/include/. src/libfyaml/ss2yaml.ss -o /nix/var/nix/builds/nix-30809-4154361531/libyaml-2.0.1/libfyaml.ss2yaml.so
Undefined symbols for architecture arm64:
  &quot;_fy_emit_event_create&quot;, referenced from:
      _stub259 in libfyaml.ss2yaml.o
      _stub268 in libfyaml.ss2yaml.o
      _stub278 in libfyaml.ss2yaml.o
      _stub289 in libfyaml.ss2yaml.o
      _stub300 in libfyaml.ss2yaml.o
      _stub312 in libfyaml.ss2yaml.o
  &quot;_fy_emitter_default_output&quot;, referenced from:
      _stub152 in libfyaml.ss2yaml.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)

Error: shell command terminated with non-zero exit status 256: &#x27;clang&#x27; &#x27;/nix/var/nix/builds/nix-30809-4154361531/libyaml-2.0.1/libfyaml.ss2yaml.o&#x27; -o &#x27;/nix/var/nix/builds/nix-30809-4154361531/libyaml-2.0.1/libfyaml.ss2yaml.so&#x27; &#x27;-headerpad_max_install_names&#x27; &#x27;-bundle&#x27; &#x27;-headerpad_max_install_names&#x27; &#x27;-L/nix/store/m2msjs0xrwq240hplz5hzjnad5hm2qb9-chicken-5.4.0-lib/lib&#x27; -lchicken -lm

Error: shell command terminated with nonzero exit code
256
&quot;sh /nix/var/nix/builds/nix-30809-4154361531/libyaml-2.0.1/libyaml.build.sh&quot;</pre>

chickenPackages_5.chickenEggs.moremacros
<pre>	&lt;syntax&gt;	  (##core#quote data-structures)
	&lt;syntax&gt;	  (##core#quote #f)
	&lt;syntax&gt;	  (##core#quote #f)
	&lt;eval&gt;	  (chicken.load#load-unit (##core#quote data-structures) (##core#quote #f) (##core#quote #f))
	&lt;syntax&gt;	  (import-for-syntax (only (chicken time posix) seconds-&gt;local-time time-&gt;string))
	&lt;syntax&gt;	  (##core#elaborationtimeonly (import20 (only (chicken time posix) seconds-&gt;local-time time-&gt;string)))
	cpp-macros.scm:15	  (import20 (only (chicken time posix) seconds-&gt;local-time time-&gt;string))
	cpp-macros.scm:15	  (##core#begin (##core#require posix chicken.time.posix))
	cpp-macros.scm:15	  (##core#require posix chicken.time.posix)
	&lt;syntax&gt;	  (chicken.load#load-unit (##core#quote posix) (##core#quote #f) (##core#quote #f))
	&lt;syntax&gt;	  (##core#quote posix)
	&lt;syntax&gt;	  (##core#quote #f)
	&lt;syntax&gt;	  (##core#quote #f)
	&lt;eval&gt;	  (chicken.load#load-unit (##core#quote posix) (##core#quote #f) (##core#quote #f))	&lt;--

Error: shell command terminated with non-zero exit status 17920: &#x27;/nix/store/w2114khnazlclg59ky5j06k1lq78m6dk-chicken-5.4.0/bin/chicken&#x27; &#x27;cpp-macros.scm&#x27; -output-file &#x27;/nix/var/nix/builds/nix-30809-4154361736/moremacros-2.5.4/cpp-macros.c&#x27; &#x27;-dynamic&#x27; &#x27;-feature&#x27; &#x27;chicken-compile-shared&#x27; &#x27;-feature&#x27; &#x27;compiling-extension&#x27; &#x27;-emit-all-import-libraries&#x27; &#x27;-regenerate-import-libraries&#x27; &#x27;-setup-mode&#x27; &#x27;-include-path&#x27; &#x27;/nix/var/nix/builds/nix-30809-4154361736/moremacros-2.5.4&#x27; &#x27;-optimize-level&#x27; &#x27;3&#x27; &#x27;-debug-level&#x27; &#x27;1&#x27; &#x27;-strict-types&#x27; &#x27;-no-procedure-checks-for-toplevel-bindings&#x27; &#x27;-no-procedure-checks-for-usual-bindings&#x27; &#x27;-emit-types-file&#x27; &#x27;/nix/var/nix/builds/nix-30809-4154361736/moremacros-2.5.4/cpp-macros.types&#x27;

Error: shell command terminated with nonzero exit code
256
&quot;sh /nix/var/nix/builds/nix-30809-4154361736/moremacros-2.5.4/moremacros.build.sh&quot;</pre>

chickenPackages_5.chickenEggs.sourcehut
<pre>	cli.scm:37	  (import87 (chicken io) (chicken process))
	cli.scm:37	  (##core#begin (##core#require extras chicken.io) (##core#require posix chicken.process))
	cli.scm:37	  (##core#require extras chicken.io)
	&lt;syntax&gt;	  (chicken.load#load-unit (##core#quote extras) (##core#quote #f) (##core#quote #f))
	&lt;syntax&gt;	  (##core#quote extras)
	&lt;syntax&gt;	  (##core#quote #f)
	&lt;syntax&gt;	  (##core#quote #f)
	cli.scm:37	  (##core#require posix chicken.process)
	&lt;syntax&gt;	  (chicken.load#load-unit (##core#quote posix) (##core#quote #f) (##core#quote #f))
	&lt;syntax&gt;	  (##core#quote posix)
	&lt;syntax&gt;	  (##core#quote #f)
	&lt;syntax&gt;	  (##core#quote #f)
	&lt;eval&gt;	  (chicken.load#load-unit (##core#quote extras) (##core#quote #f) (##core#quote #f))
	&lt;eval&gt;	  (chicken.load#load-unit (##core#quote posix) (##core#quote #f) (##core#quote #f))	&lt;--

Error: shell command terminated with non-zero exit status 17920: &#x27;/nix/store/w2114khnazlclg59ky5j06k1lq78m6dk-chicken-5.4.0/bin/chicken&#x27; &#x27;cli.scm&#x27; -output-file &#x27;/nix/var/nix/builds/nix-30809-4154361994/sourcehut-0.3.3/cli.c&#x27; &#x27;-setup-mode&#x27; &#x27;-include-path&#x27; &#x27;/nix/var/nix/builds/nix-30809-4154361994/sourcehut-0.3.3&#x27; &#x27;-extend&#x27; &#x27;module-declarations&#x27;

Error: shell command terminated with nonzero exit code
256
&quot;sh /nix/var/nix/builds/nix-30809-4154361994/sourcehut-0.3.3/sourcehut.build.sh&quot;</pre>

chickenPackages_5.chickenEggs.sq
<pre>	sq.scm:33	  (import93 (chicken io) (chicken process))
	sq.scm:33	  (##core#begin (##core#require extras chicken.io) (##core#require posix chicken.process))
	sq.scm:33	  (##core#require extras chicken.io)
	&lt;syntax&gt;	  (chicken.load#load-unit (##core#quote extras) (##core#quote #f) (##core#quote #f))
	&lt;syntax&gt;	  (##core#quote extras)
	&lt;syntax&gt;	  (##core#quote #f)
	&lt;syntax&gt;	  (##core#quote #f)
	sq.scm:33	  (##core#require posix chicken.process)
	&lt;syntax&gt;	  (chicken.load#load-unit (##core#quote posix) (##core#quote #f) (##core#quote #f))
	&lt;syntax&gt;	  (##core#quote posix)
	&lt;syntax&gt;	  (##core#quote #f)
	&lt;syntax&gt;	  (##core#quote #f)
	&lt;eval&gt;	  (chicken.load#load-unit (##core#quote extras) (##core#quote #f) (##core#quote #f))
	&lt;eval&gt;	  (chicken.load#load-unit (##core#quote posix) (##core#quote #f) (##core#quote #f))	&lt;--

Error: shell command terminated with non-zero exit status 17920: &#x27;/nix/store/w2114khnazlclg59ky5j06k1lq78m6dk-chicken-5.4.0/bin/chicken&#x27; &#x27;sq.scm&#x27; -output-file &#x27;/nix/var/nix/builds/nix-30809-4154361924/sq-0.2/sq.c&#x27; &#x27;-setup-mode&#x27; &#x27;-include-path&#x27; &#x27;/nix/var/nix/builds/nix-30809-4154361924/sq-0.2&#x27; &#x27;-extend&#x27; &#x27;module-declarations&#x27;

Error: shell command terminated with nonzero exit code
256
&quot;sh /nix/var/nix/builds/nix-30809-4154361924/sq-0.2/sq.build.sh&quot;</pre>
