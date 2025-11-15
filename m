From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: set minimum macOS version to 10.12 on x86_64-darwin
Date: Sat, 15 Nov 2025 07:57:10 +0000
Message-ID: <461787.c3536179794@nixpkgs.nixlore.dev>
In-Reply-To: <461787@nixpkgs.nixlore.dev>
References: <461787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461787#issuecomment-3536179794
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461787`
Commit: [`45dfb4e9d4b85130b5347e994c0ab01025a367d0`](https://github.com/NixOS/nixpkgs/commit/45dfb4e9d4b85130b5347e994c0ab01025a367d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45dfb4e9d4b85130b5347e994c0ab01025a367d0..pull/461787/head))
Merge: [`53fe043f0ec1f83ec563ca45d26357d0803717e0`](https://github.com/NixOS/nixpkgs/commit/53fe043f0ec1f83ec563ca45d26357d0803717e0)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19385590418

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 418 packages failed to build:

- acl2
- acl2-minimal
- clasp-common-lisp
- maxima
- pgloader
- roswell
- sbcl (sbcl_2_5_9)
- sbclPackages.access
- sbclPackages.acclimation
- sbclPackages.agutil
- sbclPackages.alexandria
- sbclPackages.anaphora
- sbclPackages.arnesi
- sbclPackages.array-operations
- sbclPackages.array-utils
- sbclPackages.arrows
- sbclPackages.asdf-package-system
- sbclPackages.asdf-system-connections
- sbclPackages.babel
- sbclPackages.binomial-heap
- sbclPackages.binpack
- sbclPackages.blackbird
- sbclPackages.bordeaux-threads
- sbclPackages.buildnode
- sbclPackages.buildnode-xhtml
- sbclPackages.calispel
- sbclPackages.cephes
- sbclPackages.cffi
- sbclPackages.cffi-grovel
- sbclPackages.cffi-toolchain
- sbclPackages.cffi-uffi-compat
- sbclPackages.chanl
- sbclPackages.check-it
- sbclPackages.chipz
- sbclPackages.chunga
- sbclPackages.circular-streams
- sbclPackages.cl-aa
- sbclPackages.cl-ana
- sbclPackages.cl-annot
- sbclPackages.cl-anonfun
- sbclPackages.cl-ansi-text
- sbclPackages.cl-async
- sbclPackages.cl-async-base
- sbclPackages.cl-async-repl
- sbclPackages.cl-async-ssl
- sbclPackages.cl-async-util
- sbclPackages.cl-avro
- sbclPackages.cl-base64
- sbclPackages.cl-cairo2
- sbclPackages.cl-cairo2-xlib
- sbclPackages.cl-cffi-gtk
- sbclPackages.cl-cffi-gtk-cairo
- sbclPackages.cl-cffi-gtk-gdk
- sbclPackages.cl-cffi-gtk-gdk-pixbuf
- sbclPackages.cl-cffi-gtk-gio
- sbclPackages.cl-cffi-gtk-glib
- sbclPackages.cl-cffi-gtk-gobject
- sbclPackages.cl-cffi-gtk-pango
- sbclPackages.cl-change-case
- sbclPackages.cl-cli
- sbclPackages.cl-colors
- sbclPackages.cl-colors2
- sbclPackages.cl-containers
- sbclPackages.cl-cookie
- sbclPackages.cl-css
- sbclPackages.cl-csv
- sbclPackages.cl-cuda
- sbclPackages.cl-custom-hash-table
- sbclPackages.cl-dbi
- sbclPackages.cl-difflib
- sbclPackages.cl-digraph
- sbclPackages.cl-dot
- sbclPackages.cl-emb
- sbclPackages.cl-environments
- sbclPackages.cl-fad
- sbclPackages.cl-form-types
- sbclPackages.cl-freetype2
- sbclPackages.cl-fuse
- sbclPackages.cl-fuse-meta-fs
- sbclPackages.cl-fuzz
- sbclPackages.cl-geometry
- sbclPackages.cl-gobject-introspection
- sbclPackages.cl-gtk2-gdk
- sbclPackages.cl-gtk2-glib
- sbclPackages.cl-gtk2-pango
- sbclPackages.cl-gtk4
- sbclPackages.cl-gtk4_dot_adw
- sbclPackages.cl-heap
- sbclPackages.cl-hooks
- sbclPackages.cl-html-diff
- sbclPackages.cl-html-parse
- sbclPackages.cl-html5-parser
- sbclPackages.cl-interpol
- sbclPackages.cl-jpeg
- sbclPackages.cl-json
- sbclPackages.cl-l10n
- sbclPackages.cl-l10n-cldr
- sbclPackages.cl-liballegro-nuklear
- sbclPackages.cl-libuv
- sbclPackages.cl-libxml2
- sbclPackages.cl-libyaml
- sbclPackages.cl-locale
- sbclPackages.cl-markup
- sbclPackages.cl-mustache
- sbclPackages.cl-mysql
- sbclPackages.cl-notify
- sbclPackages.cl-pango
- sbclPackages.cl-paths
- sbclPackages.cl-paths-ttf
- sbclPackages.cl-pattern
- sbclPackages.cl-pdf
- sbclPackages.cl-postgres
- sbclPackages.cl-postgres_plus_local-time
- sbclPackages.cl-ppcre
- sbclPackages.cl-ppcre-template
- sbclPackages.cl-ppcre-unicode
- sbclPackages.cl-prevalence
- sbclPackages.cl-qprint
- sbclPackages.cl-qrencode
- sbclPackages.cl-readline
- sbclPackages.cl-reexport
- sbclPackages.cl-rsvg2
- sbclPackages.cl-sat
- sbclPackages.cl-sat_dot_glucose
- sbclPackages.cl-sat_dot_minisat
- sbclPackages.cl-shellwords
- sbclPackages.cl-slice
- sbclPackages.cl-smt-lib
- sbclPackages.cl-smtp
- sbclPackages.cl-speedy-queue
- sbclPackages.cl-store
- sbclPackages.cl-svg
- sbclPackages.cl-syntax
- sbclPackages.cl-syntax-annot
- sbclPackages.cl-syntax-anonfun
- sbclPackages.cl-syntax-markup
- sbclPackages.cl-syslog
- sbclPackages.cl-test-more
- sbclPackages.cl-typesetting
- sbclPackages.cl-unicode
- sbclPackages.cl-unification
- sbclPackages.cl-utilities
- sbclPackages.cl-vectors
- sbclPackages.cl-who
- sbclPackages.cl-xmlspam
- sbclPackages.cl_plus_ssl
- sbclPackages.clack
- sbclPackages.clack-socket
- sbclPackages.classowary
- sbclPackages.clfswm
- sbclPackages.closer-mop
- sbclPackages.closure-common
- sbclPackages.closure-html
- sbclPackages.clsql
- sbclPackages.clsql-postgresql
- sbclPackages.clsql-postgresql-socket
- sbclPackages.clsql-sqlite3
- sbclPackages.clsql-uffi
- sbclPackages.clss
- sbclPackages.cluffer
- sbclPackages.clump
- sbclPackages.clump-2-3-tree
- sbclPackages.clump-binary-tree
- sbclPackages.clunit
- sbclPackages.clunit2
- sbclPackages.clx
- sbclPackages.clx-truetype
- sbclPackages.coalton (sbclPackages.quil-coalton, sbclPackages.thih-coalton)
- sbclPackages.collectors
- sbclPackages.colorize
- sbclPackages.jzon (sbclPackages.com_dot_inuoe_dot_jzon)
- sbclPackages.command-line-arguments
- sbclPackages.css-lite
- sbclPackages.css-selectors
- sbclPackages.css-selectors-simple-tree
- sbclPackages.css-selectors-stp
- sbclPackages.cxml
- sbclPackages.cxml-stp
- sbclPackages.data-table
- sbclPackages.dbd-mysql
- sbclPackages.dbd-postgres
- sbclPackages.dbd-sqlite3
- sbclPackages.dbi
- sbclPackages.dbi-test
- sbclPackages.dbus
- sbclPackages.defclass-std
- sbclPackages.dexador
- sbclPackages.dissect
- sbclPackages.djula
- sbclPackages.do-urlencode
- sbclPackages.documentation-utils
- sbclPackages.drakma
- sbclPackages.eager-future2
- sbclPackages.enchant
- sbclPackages.esrap
- sbclPackages.esrap-peg
- sbclPackages.external-program
- sbclPackages.facts
- sbclPackages.fare-csv
- sbclPackages.fare-mop
- sbclPackages.fare-quasiquote
- sbclPackages.fare-quasiquote-extras
- sbclPackages.fare-quasiquote-optima
- sbclPackages.fare-quasiquote-readtable
- sbclPackages.fare-utils
- sbclPackages.fast-http
- sbclPackages.fast-io
- sbclPackages.fiasco
- sbclPackages.file-attributes
- sbclPackages.fiveam
- sbclPackages.flexi-streams
- sbclPackages.float-features
- sbclPackages.flow
- sbclPackages.fn
- sbclPackages.form-fiddle
- sbclPackages.fset
- sbclPackages.generic-cl
- sbclPackages.gettext
- sbclPackages.global-vars
- sbclPackages.glsl-docs
- sbclPackages.glsl-spec
- sbclPackages.glsl-symbols
- sbclPackages.gsll
- sbclPackages.heap
- sbclPackages.html-encode
- sbclPackages.http-body
- sbclPackages.hu_dot_dwim_dot_asdf
- sbclPackages.hu_dot_dwim_dot_common
- sbclPackages.hu_dot_dwim_dot_common-lisp
- sbclPackages.hu_dot_dwim_dot_def
- sbclPackages.hu_dot_dwim_dot_def_plus_swank
- sbclPackages.hu_dot_dwim_dot_defclass-star
- sbclPackages.hu_dot_dwim_dot_stefil
- sbclPackages.hu_dot_dwim_dot_stefil_plus_hu_dot_dwim_dot_def
- sbclPackages.hu_dot_dwim_dot_stefil_plus_hu_dot_dwim_dot_def_plus_swank
- sbclPackages.hu_dot_dwim_dot_stefil_plus_swank
- sbclPackages.hunchensocket
- sbclPackages.hunchentoot
- sbclPackages.idna
- sbclPackages.ieee-floats
- sbclPackages.inferior-shell
- sbclPackages.introspect-environment
- sbclPackages.iolib
- sbclPackages.iolib_dot_asdf
- sbclPackages.iolib_dot_base
- sbclPackages.iolib_dot_common-lisp
- sbclPackages.iolib_dot_conf
- sbclPackages.ironclad
- sbclPackages.iterate
- sbclPackages.jonathan
- sbclPackages.jpl-queues
- sbclPackages.jpl-util
- sbclPackages.jsown
- sbclPackages.kmrcl
- sbclPackages.kons-9
- sbclPackages.lack
- sbclPackages.lack-component
- sbclPackages.lack-middleware-backtrace
- sbclPackages.lack-util
- sbclPackages.lambda-fiddle
- sbclPackages.legit
- sbclPackages.lessp
- sbclPackages.let-plus
- sbclPackages.lev
- sbclPackages.lfarm-client
- sbclPackages.lfarm-common
- sbclPackages.lfarm-server
- sbclPackages.lfarm-ssl
- sbclPackages.lift
- sbclPackages.lisp-binary
- sbclPackages.lisp-namespace
- sbclPackages.lisp-unit
- sbclPackages.lisp-unit2
- sbclPackages.lla
- sbclPackages.local-time
- sbclPackages.log4cl
- sbclPackages.lparallel
- sbclPackages.lquery
- sbclPackages.ltk
- sbclPackages.magicl
- sbclPackages.marshal
- sbclPackages.mathkit
- sbclPackages.md5
- sbclPackages.metabang-bind
- sbclPackages.metatilities-base
- sbclPackages.mgl
- sbclPackages.mgl-mat
- sbclPackages.mgl-pax
- sbclPackages.minheap
- sbclPackages.misc-extensions
- sbclPackages.mk-string-metrics
- sbclPackages.mmap
- sbclPackages.moptilities
- sbclPackages.more-conditions
- sbclPackages.mt19937
- sbclPackages.named-readtables
- sbclPackages.nbd
- sbclPackages.net-telent-date
- sbclPackages.net_dot_didierverna_dot_asdf-flv
- sbclPackages.nibbles
- sbclPackages.optima
- sbclPackages.osicat
- sbclPackages.parachute
- sbclPackages.parenscript
- sbclPackages.parse-declarations-1_dot_0
- sbclPackages.parse-float
- sbclPackages.parse-number
- sbclPackages.parseq
- sbclPackages.parser-combinators
- sbclPackages.parser_dot_common-rules
- sbclPackages.pcall
- sbclPackages.pcall-queue
- sbclPackages.physical-quantities
- sbclPackages.plump
- sbclPackages.polyclot
- sbclPackages.postmodern
- sbclPackages.proc-parse
- sbclPackages.prove
- sbclPackages.prove-asdf
- sbclPackages.ptester
- sbclPackages.puri
- sbclPackages.pythonic-string-reader
- sbclPackages.pzmq
- sbclPackages.pzmq-compat
- sbclPackages.pzmq-examples
- sbclPackages.pzmq-test
- sbclPackages.qlot-cli
- sbclPackages.qt-libs
- sbclPackages.quasiquote-2_dot_0
- sbclPackages.query-fs
- sbclPackages.quri
- sbclPackages.rfc2388
- sbclPackages.rollback
- sbclPackages.rove
- sbclPackages.rt
- sbclPackages.s-sql
- sbclPackages.s-sysdeps
- sbclPackages.s-xml
- sbclPackages.salza2
- sbclPackages.serapeum
- sbclPackages.simple-date
- sbclPackages.simple-date-time
- sbclPackages.simple-inferiors
- sbclPackages.simple-tasks
- sbclPackages.slynk
- sbclPackages.smart-buffer
- sbclPackages.smug
- sbclPackages.spinneret
- sbclPackages.split-sequence
- sbclPackages.sqlite
- sbclPackages.static-dispatch
- sbclPackages.static-vectors
- sbclPackages.stefil
- sbclPackages.str
- sbclPackages.string-case
- stumpwm-unwrapped (sbclPackages.stumpwm)
- sbclPackages.swank
- sbclPackages.swap-bytes
- sbclPackages.sycamore
- sbclPackages.symbol-munger
- sbclPackages.trees
- sbclPackages.trivia
- sbclPackages.trivia_dot_balland2006
- sbclPackages.trivia_dot_level0
- sbclPackages.trivia_dot_level1
- sbclPackages.trivia_dot_level2
- sbclPackages.trivia_dot_quasiquote
- sbclPackages.trivia_dot_trivial
- sbclPackages.trivial-arguments
- sbclPackages.trivial-backtrace
- sbclPackages.trivial-clipboard
- sbclPackages.trivial-cltl2
- sbclPackages.trivial-features
- sbclPackages.trivial-file-size
- sbclPackages.trivial-garbage
- sbclPackages.trivial-gray-streams
- sbclPackages.trivial-indent
- sbclPackages.trivial-macroexpand-all
- sbclPackages.trivial-main-thread
- sbclPackages.trivial-mimes
- sbclPackages.trivial-package-local-nicknames
- sbclPackages.trivial-package-manager
- sbclPackages.trivial-shell
- sbclPackages.trivial-types
- sbclPackages.trivial-utf-8
- sbclPackages.trivial-with-current-source-form
- sbclPackages.type-i
- sbclPackages.uax-15
- sbclPackages.uffi
- sbclPackages.unit-test
- sbclPackages.unix-options
- sbclPackages.unix-opts
- sbclPackages.usocket
- sbclPackages.usocket-server
- sbclPackages.utilities_dot_print-items
- sbclPackages.utilities_dot_print-tree
- sbclPackages.uuid
- sbclPackages.varjo
- sbclPackages.vas-string-metrics
- sbclPackages.vecto
- sbclPackages.vom
- sbclPackages.wild-package-inferred-system
- sbclPackages.woo
- sbclPackages.wookie
- sbclPackages.xembed
- sbclPackages.xkeyboard
- sbclPackages.xml_dot_location
- sbclPackages.xmls
- sbclPackages.xpath
- sbclPackages.xsubseq
- sbclPackages.yacc
- sbclPackages.yason
- sbclPackages.zpb-ttf
- sbclPackages.zpng
- sbcl_2_4_6
- sbcl_2_5_7
- shen-sbcl
- stumpwm

---

Error logs: `x86_64-darwin`

sbcl
<pre>SBCL is free software, provided as is, with absolutely no warranty.
It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
Initial page table:
  Gen#    Raw  Boxed  Mixed   Cons   Code  Total
Small objects (in MiB):
     6      0      0     12      3     13     30
Large objects:
     6      0      0      0      0      0      0
CORRUPTION WARNING in SBCL pid 90038 pthread 0x104d5d200:
Memory fault at 0x7001f384a0000000 (pc=0x7001f384a0000000, fp=0x4deffd0, sp=0x4deffc8) pthread 0x104d5d200
The integrity of this image is possibly compromised.
Exiting.
Welcome to LDB, a low-level debugger for the Lisp runtime environment.
Error opening /dev/tty: Device not configured
ldb&gt;
real	0m0.510s
user	0m0.151s
sys	0m0.072s</pre>

sbcl_2_4_6
<pre>1 warning generated.
clang -g -Wall -Wundef -Wsign-compare -Wpointer-arith -O3 -g -Wall -fdollars-in-identifiers -mmacosx-version-min=10.12 -D_DARWIN_USE_64_BIT_INODE -arch x86_64 -fno-omit-frame-pointer -I.  -c -o x86-64-assem.o x86-64-assem.S
x86-64-assem.S:125:1: error: non-private labels cannot appear between .cfi_startproc / .cfi_endproc pairs
_call_into_lisp_first_time_:
^
x86-64-assem.S:124:2: error: previous .cfi_startproc was here
 .cfi_startproc
 ^
x86-64-assem.S:147:1: error: non-private labels cannot appear between .cfi_startproc / .cfi_endproc pairs
_call_into_lisp_:
^
x86-64-assem.S:134:2: error: previous .cfi_startproc was here
 .cfi_startproc
 ^
make: *** [&lt;builtin&gt;: x86-64-assem.o] Error 1
make: Leaving directory &#x27;/nix/build/nix-13438-739403327/sbcl-2.4.6/src/runtime&#x27;

real	1m23.382s
user	0m34.502s
sys	0m4.298s</pre>

sbcl_2_5_7
<pre>SBCL is free software, provided as is, with absolutely no warranty.
It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
Initial page table:
  Gen#    Raw  Boxed  Mixed   Cons   Code  Total
Small objects (in MiB):
     6      0      0     12      3     13     30
Large objects:
     6      0      0      0      0      0      0
CORRUPTION WARNING in SBCL pid 90584 pthread 0x1027cd200:
Memory fault at 0xffffffffff000000 (pc=0xffffffffff000000, fp=0x2be7fd8, sp=0x2be7fd0) pthread 0x1027cd200
The integrity of this image is possibly compromised.
Exiting.
Welcome to LDB, a low-level debugger for the Lisp runtime environment.
Error opening /dev/tty: Device not configured
ldb&gt;
real	0m0.581s
user	0m0.192s
sys	0m0.101s</pre>
