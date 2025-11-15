From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: set minimum macOS version to 10.12 on x86_64-darwin
Date: Sat, 15 Nov 2025 11:23:14 +0000
Message-ID: <461787.c3536384827@nixpkgs.nixlore.dev>
In-Reply-To: <461787@nixpkgs.nixlore.dev>
References: <461787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461787#issuecomment-3536384827
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461787`
Commit: `45dfb4e9d4b85130b5347e994c0ab01025a367d0`

---
### `aarch64-darwin`

  :x: 14 packages failed to build:

- acl2
- sbclPackages.cl-ana
- sbclPackages.cl-fuse
- sbclPackages.cl-fuse-meta-fs
- sbclPackages.cl-gtk2-gdk
- sbclPackages.cl-gtk2-glib
- sbclPackages.cl-gtk2-pango
- sbclPackages.cl-liballegro-nuklear
- sbclPackages.cl-notify
- sbclPackages.cl-rsvg2
- sbclPackages.enchant
- sbclPackages.gsll
- sbclPackages.qt-libs
- sbclPackages.query-fs

  :white_check_mark: 403 packages built:

- acl2-minimal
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
- sbclPackages.cl-fuzz
- sbclPackages.cl-geometry
- sbclPackages.cl-gobject-introspection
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
- sbclPackages.cl-libuv
- sbclPackages.cl-libxml2
- sbclPackages.cl-libyaml
- sbclPackages.cl-locale
- sbclPackages.cl-markup
- sbclPackages.cl-mustache
- sbclPackages.cl-mysql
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

Error logs: `aarch64-darwin`

acl2
<pre>   | ; (EV-REC *RETURN-LAST-ARG3* ...) took
   | ; 9.43 seconds realtime, 7.66 seconds runtime
   | ; (1,031,416,240 bytes allocated).
   | ACL2 !&gt;Bye.
   | Exit code from ACL2 is 0
   | examples.cert seems to be missing

**CERTIFICATION FAILED** for /nix/store/rcav1b06890n4nd6vyfq1sgllfi8fcw7-acl2-8.6/share/acl2/books/projects/smtlink/examples/examples.lisp

make: *** [/nix/store/rcav1b06890n4nd6vyfq1sgllfi8fcw7-acl2-8.6/share/acl2/books/build/make_cert:116: projects/smtlink/examples/examples.cert] Error 1
make: *** Waiting for unfinished jobs....
Built /nix/store/rcav1b06890n4nd6vyfq1sgllfi8fcw7-acl2-8.6/share/acl2/books/projects/numbers/support/pratt.cert (6.174s) at 15-Nov-2025 11:04:47.939
Built /nix/store/rcav1b06890n4nd6vyfq1sgllfi8fcw7-acl2-8.6/share/acl2/books/projects/pfcs/parser-interface.cert (10.276s) at 15-Nov-2025 11:04:48.054
Built /nix/store/rcav1b06890n4nd6vyfq1sgllfi8fcw7-acl2-8.6/share/acl2/books/projects/aleobft/static/property-validator-anchors-of-next-event.cert (4.204s) at 15-Nov-2025 11:04:48.678
Built /nix/store/rcav1b06890n4nd6vyfq1sgllfi8fcw7-acl2-8.6/share/acl2/books/kestrel/jvm/intern-table.cert (1.441s) at 15-Nov-2025 11:04:48.819
Built /nix/store/rcav1b06890n4nd6vyfq1sgllfi8fcw7-acl2-8.6/share/acl2/books/projects/aleobft/static/invariant-committed-redundant.cert (4.117s) at 15-Nov-2025 11:04:48.941
Built /nix/store/rcav1b06890n4nd6vyfq1sgllfi8fcw7-acl2-8.6/share/acl2/books/centaur/vl/mlib/allnames.cert (69.828s) at 15-Nov-2025 11:04:50.171
Built /nix/store/rcav1b06890n4nd6vyfq1sgllfi8fcw7-acl2-8.6/share/acl2/books/kestrel/axe/rules3.cert (103.579s) at 15-Nov-2025 11:06:28.749
Built /nix/store/rcav1b06890n4nd6vyfq1sgllfi8fcw7-acl2-8.6/share/acl2/books/demos/ppr1-experiments-thm-1-ppr1.cert (917.193s) at 15-Nov-2025 11:11:27.984
Built /nix/store/rcav1b06890n4nd6vyfq1sgllfi8fcw7-acl2-8.6/share/acl2/books/workshops/2011/krug-et-al/support/MinVisor/setup-nested-page-tables.cert (1446.460s) at 15-Nov-2025 11:22:30.361</pre>

sbclPackages.cl-gtk2-glib
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
This is SBCL 2.5.9, an implementation of ANSI Common Lisp.
More information about SBCL is available at &lt;http://www.sbcl.org/&gt;.

SBCL is free software, provided as is, with absolutely no warranty.
It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
* #&lt;PACKAGE &quot;NIX-CL-USER&quot;&gt;
* #&lt;PACKAGE &quot;NIX-CL-USER&quot;&gt;
* T
* LOAD-SYSTEMS
* ; compiling file &quot;/nix/store/cl8k72q4g25qamhhw4gm7sdfi587dnj2-source/glib/glib.lisp&quot; (written 01 JAN 1970 12:00:01 AM):
; compilation aborted after 0:00:00.033
;
; compilation unit aborted
;   caught 2 fatal ERROR conditions
BUILD FAILED: Can not define &#x27;gsize&#x27;, unknown CPU architecture (known are x86 and x86-64)</pre>

sbclPackages.cl-notify
<pre>It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
* #&lt;PACKAGE &quot;NIX-CL-USER&quot;&gt;
* #&lt;PACKAGE &quot;NIX-CL-USER&quot;&gt;
* T
* LOAD-SYSTEMS
* ; compiling file &quot;/nix/store/h2jlj1wx164kpnl0260zvwyl4ki1jjxh-source/package.lisp&quot; (written 01 JAN 1970 12:00:01 AM):

; wrote /nix/var/nix/builds/nix-83881-4108817794/source/package-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.005
; compiling file &quot;/nix/store/h2jlj1wx164kpnl0260zvwyl4ki1jjxh-source/bindings.lisp&quot; (written 01 JAN 1970 12:00:01 AM):

; wrote /nix/var/nix/builds/nix-83881-4108817794/source/bindings-tmpAAURSO1.fasl
; compilation finished in 0:00:00.046
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
BUILD FAILED: Unable to load any of the alternatives:
   (&quot;libnotify.so.1&quot; &quot;libnotify.so&quot;)</pre>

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

; wrote /nix/var/nix/builds/nix-83881-4108817803/source/enchant-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.413
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
;   printed 7 notes
BUILD FAILED: Unable to load any of the alternatives:
   ((:DEFAULT &quot;libenchant-2&quot;) (:DEFAULT &quot;libenchant&quot;))</pre>

sbclPackages.qt-libs
<pre>More information about SBCL is available at &lt;http://www.sbcl.org/&gt;.

SBCL is free software, provided as is, with absolutely no warranty.
It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
* #&lt;PACKAGE &quot;NIX-CL-USER&quot;&gt;
* #&lt;PACKAGE &quot;NIX-CL-USER&quot;&gt;
* T
* LOAD-SYSTEMS
* ; compiling file &quot;/nix/store/4qgrl1pj4gmfq7j5ivlm80ac5zpwk5vc-source/qt-libs.lisp&quot; (written 01 JAN 1970 12:00:01 AM):

; wrote /nix/var/nix/builds/nix-83881-4108817839/source/qt-libs-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.075
&gt; Running stage INSTALL-BINARIES for #&lt;QT4 {7007644F13}&gt;
&gt; Running stage DOWNLOAD-BINARIES for #&lt;QT4 {7007644F13}&gt;
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
BUILD FAILED: This architecture is unsupported.</pre>
