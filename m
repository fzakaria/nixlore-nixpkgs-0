From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgloader: Downgrade sbcl to 2.4.6 to fix build
Date: Wed, 04 Mar 2026 14:55:02 +0000
Message-ID: <496575.c3998065856@nixpkgs.nixlore.dev>
In-Reply-To: <496575@nixpkgs.nixlore.dev>
References: <496575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496575#issuecomment-3998065856
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496575`
Commit: `776527cee7a9832f617d4b44212a20b39bcf286f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pgloader

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pgloader

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- pgloader

---

Error logs: `x86_64-linux`

pgloader
<pre>
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/lfl18hrw95zx3fvmqcncq97jffn2zcnw-pgloader-bundle-3.6.9.tgz
unpacking source archive /nix/store/aw12fi241r4yx5b22wzdxk4dqxaibpys-source
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1666615423 of file "./pgloader-bundle-3.6.9/local-projects/qmynd/tests/qtest.lisp"
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
~/pgloader-bundle-3.6.9 ~
mkdir -p bin
sbcl --noinform --no-sysinit --no-userinit --load bundle.lisp                           \
             --eval '(asdf:load-system :buildapp)'                    \
             --eval '(buildapp:build-buildapp "bin/buildapp")'                  \
             --eval '(quit)'
; compiling file "/build/pgloader-bundle-3.6.9/software/buildapp-1.5.6/package.lisp" (written 24 OCT 2022 12:43:33 PM):

; wrote /build/.cache/common-lisp/sbcl-2.4.6-linux-x64/build/pgloader-bundle-3.6.9/software/buildapp-1.5.6/package-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.012
; compiling file "/build/pgloader-bundle-3.6.9/software/buildapp-1.5.6/utils.lisp" (written 24 OCT 2022 12:43:33 PM):

; wrote /build/.cache/common-lisp/sbcl-2.4.6-linux-x64/build/pgloader-bundle-3.6.9/software/buildapp-1.5.6/utils-tmpAAURSO1.fasl
; compilation finished in 0:00:00.056
; compiling file "/build/pgloader-bundle-3.6.9/software/buildapp-1.5.6/asdf-files.lisp" (written 24 OCT 2022 12:43:33 PM):

; wrote /build/.cache/common-lisp/sbcl-2.4.6-linux-x64/build/pgloader-bundle-3.6.9/software/buildapp-1.5.6/asdf-files-tmp5GEXGEG5.fasl
; compilation finished in 0:00:00.004
; compiling file "/build/pgloader-bundle-3.6.9/software/buildapp-1.5.6/dumper.lisp" (written 24 OCT 2022 12:43:33 PM):

; file: /build/pgloader-bundle-3.6.9/software/buildapp-1.5.6/dumper.lisp
; in: DEFUN DISPATCHED-ENTRY-FORM
;     (MACROEXPAND-1 (BUILDAPP::QUIT 1))
;
; note: The first argument never returns a value.

;     (LIST
;      `(FORMAT *ERROR-OUTPUT* "Unknown dispatch name '~A', quitting~%"
;               BUILDAPP::BINARY-NAME)
;      (MACROEXPAND-1 (BUILDAPP::QUIT 1)))
;
; note: deleting unreachable code

; wrote /build/.cache/common-lisp/sbcl-2.4.6-linux-x64/build/pgloader-bundle-3.6.9/software/buildapp-1.5.6/dumper-tmpAR3FSGEY.fasl
; compilation finished in 0:00:00.024
; compiling file "/build/pgloader-bundle-3.6.9/software/buildapp-1.5.6/command-line.lisp" (written 24 OCT 2022 12:43:33 PM):

; wrote /build/.cache/common-lisp/sbcl-2.4.6-linux-x64/build/pgloader-bundle-3.6.9/software/buildapp-1.5.6/command-line-tmpJAIDFZTC.fasl
; compilation finished in 0:00:00.044
; compiling file "/build/pgloader-bundle-3.6.9/software/buildapp-1.5.6/buildapp.lisp" (written 24 OCT 2022 12:43:33 PM):

; file: /build/pgloader-bundle-3.6.9/software/buildapp-1.5.6/buildapp.lisp
; in: DEFUN COMMAND-LINE-DEBUGGER
;     (BUILDAPP::BACKTRACE-AS-LIST)
;
; caught STYLE-WARNING:
;   The function SB-DEBUG:BACKTRACE-AS-LIST has been deprecated as of SBCL version 1.2.15.
;
;   Use SB-DEBUG:LIST-BACKTRACE instead.
;
;   In future SBCL versions SB-DEBUG:BACKTRACE-AS-LIST will signal a full warning
;   at compile-time.
;   See also:
;     The SBCL Manual, Node "Deprecation Conditions"

; wrote /build/.cache/common-lisp/sbcl-2.4.6-linux-x64/build/pgloader-bundle-3.6.9/software/buildapp-1.5.6/buildapp-tmp8V3J6PE9.fasl
; compilation finished in 0:00:00.036
WARNING:
   Lisp compilation had style-warnings while
   compiling #<CL-SOURCE-FILE "buildapp" "buildapp">
; While loading COMMAND-LINE-DEBUGGER:
WARNING:
   The function SB-DEBUG:BACKTRACE-AS-LIST has been deprecated as of SBCL version 1.2.15.

Use SB-DEBUG:LIST-BACKTRACE instead.

In future SBCL versions SB-DEBUG:BACKTRACE-AS-LIST will signal a full warning
at compile-time.
See also:
  The SBCL Manual, Node "Deprecation Conditions"
;
; compilation unit finished
;   caught 1 STYLE-WARNING condition
;   printed 2 notes
;; loading system "buildapp"
bin/buildapp      --logfile /tmp/pgloader-bundle-build.log     \
                         --require sb-posix --require sb-bsd-sockets --require sb-rotate-byte                             \
                         --sbcl sbcl                                 \
                         --asdf-tree .                                \
                         --load-system cffi                           \
                         --load-system cl+ssl                         \
                         --load-system mssql                          \
                         --load local-projects/pgloader-3.6.9/src/hooks.lisp              \
                         --load-system pgloader                    \
                         --eval '(setf pgloader.params::*version-string* "3.6.9")' \
                         --entry pgloader:main                        \
                         --dynamic-space-size 16384              \
                         --compress-core                         \
                         --output bin/pgloader.tmp
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-aclrepl - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-aclrepl.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-aclrepl/sb-aclrepl.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-bsd-sockets - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-bsd-sockets.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-bsd-sockets/sb-bsd-sockets.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-capstone - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-capstone.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-capstone/sb-capstone.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-cltl2 - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-cltl2.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-cltl2/sb-cltl2.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-concurrency - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-concurrency.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-concurrency/sb-concurrency.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-cover - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-cover.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-cover/sb-cover.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-executable - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-executable.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-executable/sb-executable.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-gmp - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-gmp.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-gmp/sb-gmp.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-grovel - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-grovel.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-grovel/sb-grovel.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-introspect - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-introspect.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-introspect/sb-introspect.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-md5 - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-md5.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-md5/sb-md5.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-mpfr - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-mpfr.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-mpfr/sb-mpfr.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-perf - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-perf.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-perf/sb-perf.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-posix - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-posix.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-posix/sb-posix.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-queue - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-queue.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-queue/sb-queue.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-rotate-byte - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-rotate-byte.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-rotate-byte/sb-rotate-byte.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-rt - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-rt.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-rt/sb-rt.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-simd - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-simd.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-simd/sb-simd.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-simple-streams - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-simple-streams.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-simple-streams/sb-simple-streams.asd"
WARNING:
   In source-registry entry /nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl// found several entries for sb-sprof - picking #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-sprof.asd" over #P"/nix/store/wsc7v1ib9ki9v4gzm3wqr1hlklgmcrv8-sbcl-2.4.6/lib/sbcl/contrib/sb-sprof/sb-sprof.asd"
;; loading system "cffi"
;; loading system "cl+ssl"
;; loading system "mssql"
;; loading file #P"/build/pgloader-bundle-3.6.9/local-projects/pgloader-3.6.9/src/hooks.lisp"
;; loading system "pgloader"
Heap exhausted during allocation: 0 bytes available, 16 requested.
  Gen#    Raw  Boxed  Mixed   Cons   Code  Total
Small objects (in MiB):
     0      0      0      0     36      0     36
     1      0      0     23      5      0     28
     2      0      0    195     47      0    243
     3      1      2    462    127      4    598
     6      0      5      2      3     12     24
Large objects:
     1      0      0      0      0      0      0
     2      0      0      7      0      0      7
     3      0      0     13      0      0     14
     5      0      0      0      0      0      0
     6      0      0      0      0      0      0
GC control variables:
   *GC-INHIBIT* = false
   *GC-PENDING* = false
   *STOP-FOR-GC-PENDING* = false
Collection trigger variables:
   dynamic_space_size = 1073741824
   bytes_allocated = 993923408
   auto_gc_trigger = 1009201667
   bytes_consed_between_gcs = 53687091
fatal error encountered in SBCL pid 65 tid 65:
Heap exhausted, game over.

   0: fp=0x7ffffb93cfa0 pc=0x555555578f6a Foreign function (null)
   1: fp=0x7ffffb93d0a0 pc=0x555555579148 Foreign function (null)
   2: fp=0x7ffffb93d0d0 pc=0x5555555695e3 Foreign function gc_heap_exhausted_error_or_lose
   3: fp=0x7ffffb93d130 pc=0x5555555998fe Foreign function (null)
   4: fp=0x7ffffb93d508 pc=0x50100fff 100
   5: fp=0x7ffffb93d550 pc=0x1000b48d1c SB-REGALLOC::VERTICES-BEST-COLOR/SINGLE-COLOR
   6: fp=0x7ffffb93d588 pc=0x1000b49678 SB-REGALLOC::FIND-VERTEX-COLOR
   7: fp=0x7ffffb93d5b0 pc=0x1000b49cd3 (FLET SB-REGALLOC::COLOR-VERTICES :IN SB-REGALLOC::COLOR-INTERFERENCE-GRAPH)
   8: fp=0x7ffffb93d5d8 pc=0x1000b49c80 SB-REGALLOC::COLOR-INTERFERENCE-GRAPH
   9: fp=0x7ffffb93d610 pc=0x1000b49f53 SB-REGALLOC::ITERATE-COLOR
  10: fp=0x7ffffb93d688 pc=0x1000b4a45d SB-REGALLOC::PACK-ITERATIVE
  11: fp=0x7ffffb93d738 pc=0x1000b43a65 SB-REGALLOC::PACK
  12: fp=0x7ffffb93d7a0 pc=0x10005f5735 SB-C::%COMPILE-COMPONENT
  13: fp=0x7ffffb93d7c0 pc=0x10005f65cd SB-C::COMPILE-COMPONENT
  14: fp=0x7ffffb93d808 pc=0x100060d3c7 SB-C::COMPILE-TOPLEVEL
  15: fp=0x7ffffb93d830 pc=0x1000608f1e SB-C::CONVERT-AND-MAYBE-COMPILE
  16: fp=0x7ffffb93d8a8 pc=0x100060ac63 SB-C::PROCESS-TOPLEVEL-FORM
  17: fp=0x7ffffb93d8d8 pc=0x100060947d SB-C::PROCESS-TOPLEVEL-PROGN
  18: fp=0x7ffffb93d950 pc=0x100060adf9 SB-C::PROCESS-TOPLEVEL-FORM
  19: fp=0x7ffffb93d9c8 pc=0x100060ad4f SB-C::PROCESS-TOPLEVEL-FORM
  20: fp=0x7ffffb93da98 pc=0x100060f70c (LAMBDA (SB-KERNEL::FORM &KEY :CURRENT-INDEX &ALLOW-OTHER-KEYS) :IN SB-C::SUB-COMPILE-FILE)
  21: fp=0x7ffffb93db48 pc=0x100060855e SB-C::%DO-FORMS-FROM-INFO
  22: fp=0x7ffffb93dc08 pc=0x100060f2a3 (LAMBDA () :IN SB-C::SUB-COMPILE-FILE)
  23: fp=0x7ffffb93dcb0 pc=0x10005f29e1 (FLET SB-C::WITH-IT :IN SB-C::%WITH-COMPILATION-UNIT)
  24: fp=0x7ffffb93de00 pc=0x100060eb10 SB-C::SUB-COMPILE-FILE
  25: fp=0x7ffffb93df40 pc=0x1000610c5d COMPILE-FILE
  26: fp=0x7ffffb93dfc0 pc=0x1003273112 UIOP/UTILITY::CALL-WITH-MUFFLED-CONDITIONS
  27: fp=0x7ffffb93dff0 pc=0x100341bb2c UIOP/PATHNAME::CALL-WITH-ENOUGH-PATHNAME
  28: fp=0x7ffffb93e0d8 pc=0x1003a29302 UIOP/LISP-BUILD::COMPILE-FILE*
  29: fp=0x7ffffb93e128 pc=0x1002a45645 ASDF/LISP-ACTION::PERFORM-LISP-COMPILATION
  30: fp=0x7ffffb93e170 pc=0x1001edec01 (SB-PCL::EMF ASDF/ACTION::PERFORM)
  31: fp=0x7ffffb93e1f0 pc=0x10028fdc61 (LAMBDA () :IN ASDF/ACTION::CALL-WHILE-VISITING-ACTION)
  32: fp=0x7ffffb93e3d8 pc=0x1002a40b88 (SB-PCL::FAST-METHOD ASDF/ACTION::PERFORM-WITH-RESTARTS :AROUND (T T))
  33: fp=0x7ffffb93e410 pc=0x1002f3911d (SB-PCL::FAST-METHOD ASDF/PLAN::PERFORM-PLAN (T))
  34: fp=0x7ffffb93e4e8 pc=0x10005f282e (FLET SB-C::WITH-IT :IN SB-C::%WITH-COMPILATION-UNIT)
  35: fp=0x7ffffb93e528 pc=0x1002f38b86 (SB-PCL::FAST-METHOD ASDF/PLAN::PERFORM-PLAN :AROUND (T))
  36: fp=0x7ffffb93e570 pc=0x1002f3ce8e (SB-PCL::FAST-METHOD ASDF/OPERATE::OPERATE (ASDF/OPERATION::OPERATION ASDF/COMPONENT::COMPONENT))
  37: fp=0x7ffffb93e5c8 pc=0x1001d99f54 (SB-PCL::EMF ASDF/OPERATE::OPERATE)
  38: fp=0x7ffffb93e690 pc=0x1002f3c2f8 (LAMBDA () :IN ASDF/OPERATE::OPERATE)
  39: fp=0x7ffffb93e758 pc=0x1002f3bdc7 (SB-PCL::FAST-METHOD ASDF/OPERATE::OPERATE :AROUND (T T))
  40: fp=0x7ffffb93e7b0 pc=0x1001d99f54 (SB-PCL::EMF ASDF/OPERATE::OPERATE)
  41: fp=0x7ffffb93e878 pc=0x1002f3c2f8 (LAMBDA () :IN ASDF/OPERATE::OPERATE)
  42: fp=0x7ffffb93e940 pc=0x1002f3bdc7 (SB-PCL::FAST-METHOD ASDF/OPERATE::OPERATE :AROUND (T T))
  43: fp=0x7ffffb93eb68 pc=0x100251106a ASDF/SESSION::CALL-WITH-ASDF-SESSION
  44: fp=0x7ffffb93ec30 pc=0x1002f3c6ef (LAMBDA () :IN ASDF/OPERATE::OPERATE)
  45: fp=0x7ffffb93ee58 pc=0x100251106a ASDF/SESSION::CALL-WITH-ASDF-SESSION
  46: fp=0x7ffffb93ef20 pc=0x1002f3bdc7 (SB-PCL::FAST-METHOD ASDF/OPERATE::OPERATE :AROUND (T T))
  47: fp=0x7ffffb93ef80 pc=0x10038f48d8 DUMPER123::LOAD-SYSTEM
  48: fp=0x7ffffb93efa0 pc=0x10038f5b23 (LAMBDA () :IN "/build/pgloader-bundle-3.6.9/dumper-2SKVI5f7.lisp")
  49: fp=0x7ffffb93f068 pc=0x1000bb6a8c SB-INT::SIMPLE-EVAL-IN-LEXENV
  50: fp=0x7ffffb93f090 pc=0x1000bb7c99 SB-EXT::EVAL-TLF
  51: fp=0x7ffffb93f2e8 pc=0x1000d3406a (LABELS SB-FASL::EVAL-FORM :IN SB-INT::LOAD-AS-SOURCE)
  52: fp=0x7ffffb93f400 pc=0x1000d339b5 (LAMBDA (SB-KERNEL::FORM &KEY :CURRENT-INDEX &ALLOW-OTHER-KEYS) :IN SB-INT::LOAD-AS-SOURCE)
  53: fp=0x7ffffb93f4b0 pc=0x100060855e SB-C::%DO-FORMS-FROM-INFO
  54: fp=0x7ffffb93f6c0 pc=0x1000d332a2 SB-INT::LOAD-AS-SOURCE
  55: fp=0x7ffffb93f7d8 pc=0x1000d35d87 (LABELS SB-FASL::LOAD-STREAM-1 :IN LOAD)
  56: fp=0x7ffffb93f870 pc=0x1000d346d4 SB-FASL::CALL-WITH-LOAD-BINDINGS
  57: fp=0x7ffffb93f980 pc=0x1000d35815 LOAD
  58: fp=0x7ffffb93fb90 pc=0x1000bba5aa SB-IMPL::PROCESS-EVAL/LOAD-OPTIONS
  59: fp=0x7ffffb93fdd8 pc=0x1000bbc860 SB-IMPL::TOPLEVEL-INIT
  60: fp=0x7ffffb93fe70 pc=0x10017f9651 (FLET SB-UNIX::BODY :IN SB-IMPL::START-LISP)
  61: fp=0x7ffffb93ff30 pc=0x10017f944f (FLET "WITHOUT-INTERRUPTS-BODY-3" :IN SB-IMPL::START-LISP)
  62: fp=0x7ffffb93ffc8 pc=0x10017f9278 SB-IMPL::%START-LISP
make: *** [Makefile:47: bin/pgloader] Error 1

</pre>
