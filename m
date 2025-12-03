From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl: fix build with gcc15
Date: Wed, 03 Dec 2025 05:16:03 +0000
Message-ID: <467137.c3605124262@nixpkgs.nixlore.dev>
In-Reply-To: <467137@nixpkgs.nixlore.dev>
References: <467137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467137#issuecomment-3605124262
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467137`
Commit: `e7e8b6cc33dababfefad8f12cd37c173bba7841b`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- sbclPackages.cl-ana
- sbclPackages.enchant
- sbclPackages.gsll
- sbclPackages.qt-libs

  :white_check_mark: 423 packages built:

- acl2
- acl2-minimal
- clasp-common-lisp
- ecl
- fricas
- maxima
- maxima-ecl
- nyxt
- pgloader
- roswell
- sage
- sageWithDoc
- sbcl (sbcl_2_5_10)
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
- sbclPackages.cl-gtk4_dot_webkit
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
- sbclPackages.cl-webkit2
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
- sbcl_2_5_9
- shen-sbcl
- stumpwm
- wxmaxima

---

Error logs: `x86_64-linux`

sbclPackages.enchant
<pre>;   (CFFI:TRANSLATE-FROM-FOREIGN ENCHANT::DESC
;                                #&lt;CFFI::FOREIGN-STRING-TYPE :UTF-8&gt;)
;
; note: doing SAP to pointer coercion (cost 20)

; ==&gt;
;   (CFFI:TRANSLATE-FROM-FOREIGN ENCHANT::FILE
;                                #&lt;CFFI::FOREIGN-STRING-TYPE :UTF-8&gt;)
;
; note: doing SAP to pointer coercion (cost 20)

; wrote /build/source/enchant-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.034
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
;   printed 7 notes
BUILD FAILED: Unable to load any of the alternatives:
   ((:DEFAULT &quot;libenchant-2&quot;) (:DEFAULT &quot;libenchant&quot;))</pre>

sbclPackages.qt-libs
<pre>
SBCL is free software, provided as is, with absolutely no warranty.
It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
* #&lt;PACKAGE &quot;NIX-CL-USER&quot;&gt;
* #&lt;PACKAGE &quot;NIX-CL-USER&quot;&gt;
* T
* LOAD-SYSTEMS
* ; compiling file &quot;/nix/store/4qgrl1pj4gmfq7j5ivlm80ac5zpwk5vc-source/qt-libs.lisp&quot; (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source/qt-libs-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.022
&gt; Running stage INSTALL-BINARIES for #&lt;QT4 {12038E00C3}&gt;
&gt; Running stage DOWNLOAD-BINARIES for #&lt;QT4 {12038E00C3}&gt;
 -&gt; Downloading https://github.com/Shinmera/qt4/releases/download/qt-libs2.0.1/lin64-qt4.zip to /build/source/qt4/binaries.zip
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
BUILD FAILED: Component :DRAKMA not found</pre>

---

`sbclPackages.antik`, `sbclPackages.qt-libs`, `sbclPackages.enchant` - fail to build on `master`
`sbclPackages.cl-ana`, `sbclPackages.gsll` depend on `sbclPackages.antik`
