From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: set __structuredAttrs and strictDeps
Date: Sun, 26 Apr 2026 15:07:03 +0000
Message-ID: <511170.c4322321964@nixpkgs.nixlore.dev>
In-Reply-To: <511170@nixpkgs.nixlore.dev>
References: <511170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511170#issuecomment-4322321964
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511170`
Commit: `608d9feb412b4f4ce02bfeba765d61eee88d1369`

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- acl2
- acl2-minimal
- roswell
- sbclPackages.cephes
- sbclPackages.cl-gtk2-gdk
- sbclPackages.cl-gtk2-glib
- sbclPackages.cl-gtk2-pango
- sbclPackages.cl-gtk4_dot_webkit
- sbclPackages.cl-rsvg2
- sbclPackages.cl-smtp
- sbclPackages.enchant
- sbclPackages.qt-libs

  :white_check_mark: 409 packages built:

- fricas
- maxima
- nyxt
- pgloader
- sbcl (sbcl_2_6_3)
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
- sbclPackages.cl-sat
- sbclPackages.cl-sat_dot_glucose
- sbclPackages.cl-sat_dot_minisat
- sbclPackages.cl-shellwords
- sbclPackages.cl-slice
- sbclPackages.cl-smt-lib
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
- sbcl_2_6_1
- shen-sbcl
- stumpwm
- wxmaxima

---

Error logs: `aarch64-linux`

acl2
<pre>  4:            Ignore error and continue loading file &quot;/nix/store/qmw0pqxgbxhfcyv3zz7b7rzpzrg9r49c-acl2-8.6/share/acl2/acl2-init.lisp&quot;.
  5:            Abort loading file &quot;/nix/store/qmw0pqxgbxhfcyv3zz7b7rzpzrg9r49c-acl2-8.6/share/acl2/acl2-init.lisp&quot;.
  6:            Retry EVAL of current toplevel form.
  7:            Ignore error and continue loading file &quot;/nix/store/qmw0pqxgbxhfcyv3zz7b7rzpzrg9r49c-acl2-8.6/share/acl2/init.lisp&quot;.
  8:            Abort loading file &quot;/nix/store/qmw0pqxgbxhfcyv3zz7b7rzpzrg9r49c-acl2-8.6/share/acl2/init.lisp&quot;.
  9:            Exit debugger, returning to top level.

(SB-INT:SIMPLE-EVAL-IN-LEXENV (ERROR &quot;This Lisp is unsuitable for ACL2, because it failed ~%a check that ~
          floating-point overflow causes an error.&quot;) #&lt;NULL-LEXENV&gt;)
0]
T
* make[3]: Entering directory &#x27;/nix/store/qmw0pqxgbxhfcyv3zz7b7rzpzrg9r49c-acl2-8.6/share/acl2&#x27;
Compile FAILED: file acl2-status.txt is missing.
make[3]: *** [GNUmakefile:410: check_compile_ok] Error 1
make[3]: Leaving directory &#x27;/nix/store/qmw0pqxgbxhfcyv3zz7b7rzpzrg9r49c-acl2-8.6/share/acl2&#x27;
make[2]: *** [GNUmakefile:471: compile] Error 2
make[2]: Leaving directory &#x27;/nix/store/qmw0pqxgbxhfcyv3zz7b7rzpzrg9r49c-acl2-8.6/share/acl2&#x27;
make[1]: *** [GNUmakefile:457: full] Error 2
make[1]: Leaving directory &#x27;/nix/store/qmw0pqxgbxhfcyv3zz7b7rzpzrg9r49c-acl2-8.6/share/acl2&#x27;
make: *** [GNUmakefile:727: large] Error 2</pre>

acl2-minimal
<pre>  4:            Ignore error and continue loading file &quot;/nix/store/i1h7lbwv68bh8p1256mwjalcnmzq2c2l-acl2-8.6/share/acl2/acl2-init.lisp&quot;.
  5:            Abort loading file &quot;/nix/store/i1h7lbwv68bh8p1256mwjalcnmzq2c2l-acl2-8.6/share/acl2/acl2-init.lisp&quot;.
  6:            Retry EVAL of current toplevel form.
  7:            Ignore error and continue loading file &quot;/nix/store/i1h7lbwv68bh8p1256mwjalcnmzq2c2l-acl2-8.6/share/acl2/init.lisp&quot;.
  8:            Abort loading file &quot;/nix/store/i1h7lbwv68bh8p1256mwjalcnmzq2c2l-acl2-8.6/share/acl2/init.lisp&quot;.
  9:            Exit debugger, returning to top level.

(SB-INT:SIMPLE-EVAL-IN-LEXENV (ERROR &quot;This Lisp is unsuitable for ACL2, because it failed ~%a check that ~
          floating-point overflow causes an error.&quot;) #&lt;NULL-LEXENV&gt;)
0]
T
* make[3]: Entering directory &#x27;/nix/store/i1h7lbwv68bh8p1256mwjalcnmzq2c2l-acl2-8.6/share/acl2&#x27;
Compile FAILED: file acl2-status.txt is missing.
make[3]: *** [GNUmakefile:410: check_compile_ok] Error 1
make[3]: Leaving directory &#x27;/nix/store/i1h7lbwv68bh8p1256mwjalcnmzq2c2l-acl2-8.6/share/acl2&#x27;
make[2]: *** [GNUmakefile:471: compile] Error 2
make[2]: Leaving directory &#x27;/nix/store/i1h7lbwv68bh8p1256mwjalcnmzq2c2l-acl2-8.6/share/acl2&#x27;
make[1]: *** [GNUmakefile:457: full] Error 2
make[1]: Leaving directory &#x27;/nix/store/i1h7lbwv68bh8p1256mwjalcnmzq2c2l-acl2-8.6/share/acl2&#x27;
make: *** [GNUmakefile:727: large] Error 2</pre>

roswell
<pre>gcc -DHAVE_CONFIG_H -I. -I..      -c -o util-cmdline.o util-cmdline.c
gcc -DHAVE_CONFIG_H -I. -I..      -c -o proc-opt.o proc-opt.c
gcc -DHAVE_CONFIG_H -I. -I..      -c -o manual.o manual.c
gcc -DHAVE_CONFIG_H -I. -I..      -c -o manual_windows.o manual_windows.c
gcc -DHAVE_CONFIG_H -I. -I..      -c -o cmd-internal.o cmd-internal.c
gcc -DHAVE_CONFIG_H -I. -I..      -c -o cmd-script.o cmd-script.c
gcc -DHAVE_CONFIG_H -I. -I..      -c -o cmd-run.o cmd-run.c
cmd-run.c: In function &#x27;register_cmd_run&#x27;:
cmd-run.c:256:3: error: too many arguments to function &#x27;register_runtime_options&#x27;; expected 0, have 1
  256 |   register_runtime_options(&amp;run);
      |   ^~~~~~~~~~~~~~~~~~~~~~~~ ~~~~
In file included from cmd-run.c:2:
cmd-run.h:27:13: note: declared here
   27 | extern LVal register_runtime_options();
      |             ^~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [Makefile:521: cmd-run.o] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:620: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:443: all] Error 2</pre>

sbclPackages.cl-gtk2-glib
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
This is SBCL 2.6.3, an implementation of ANSI Common Lisp.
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
; compilation aborted after 0:00:00.020
;
; compilation unit aborted
;   caught 2 fatal ERROR conditions
BUILD FAILED: Can not define &#x27;gsize&#x27;, unknown CPU architecture (known are x86 and x86-64)</pre>

sbclPackages.cl-gtk4_dot_webkit
<pre>; ==&gt;
;   (EVAL-WHEN (:COMPILE-TOPLEVEL)
;     (SB-C:%COMPILER-DEFUN
;      &#x27;WEBKIT::WEB-EXTENSION-MATCH-PATTERN-REGISTER-CUSTOM-URL-SCHEME T NIL NIL))
;
; caught COMMON-LISP:WARNING:
;   Duplicate definition for WEB-EXTENSION-MATCH-PATTERN-REGISTER-CUSTOM-URL-SCHEME
;   found in one file.
;   See also:
;     The ANSI Standard, Section 3.2.2.3

; wrote /build/source/webkit-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.792
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
;   caught 1 WARNING condition
BUILD FAILED: COMPILE-FILE-ERROR while
              compiling #&lt;CL-SOURCE-FILE &quot;cl-gtk4.webkit&quot; &quot;webkit&quot;&gt;</pre>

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
; compilation finished in 0:00:00.088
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

; wrote /build/source/qt-libs-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.064
&gt; Running stage INSTALL-BINARIES for #&lt;QT4 {100482F2B3}&gt;
&gt; Running stage DOWNLOAD-BINARIES for #&lt;QT4 {100482F2B3}&gt;
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
BUILD FAILED: This architecture is unsupported.</pre>
