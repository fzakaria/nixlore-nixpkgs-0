From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Fri, 21 Aug 2026 16:00:47 +0000
Message-ID: <539937.c5372245135@nixpkgs.nixlore.dev>
In-Reply-To: <539937@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#issuecomment-5372245135
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539937`
Commit: `7e0314e1abd6ebdf3b3e9c3faec0d1f11bc25acf`

---
### `aarch64-darwin`

  :x: 7 packages failed to build:

- alire
- gnat13Packages.gnatprove
- gnat14Packages.gnatcoll-cpp
- gnat14Packages.gnatcoll-python3
- gnatPackages.gnatcoll-cpp (gnat15Packages.gnatcoll-cpp)
- gnat16Packages.gnatcoll-cpp
- gnat16Packages.gpr2

  :white_check_mark: 86 packages built:

- eepers
- ghdl (ghdl-llvm-jit)
- ghdl-llvm
- gnat (gnat15, gnat15Packages.gnat, gnatPackages.gnat)
- gnat13 (gnat13Packages.gnat)
- gnat13Packages.gnatcoll-core
- gnat13Packages.gnatcoll-cpp
- gnat13Packages.gnatcoll-db2ada
- gnat13Packages.gnatcoll-gmp
- gnat13Packages.gnatcoll-iconv
- gnat13Packages.gnatcoll-lzma
- gnat13Packages.gnatcoll-omp
- gnat13Packages.gnatcoll-postgres
- gnat13Packages.gnatcoll-python3
- gnat13Packages.gnatcoll-readline
- gnat13Packages.gnatcoll-sql
- gnat13Packages.gnatcoll-sqlite
- gnat13Packages.gnatcoll-syslog
- gnat13Packages.gnatcoll-xref
- gnat13Packages.gnatcoll-zlib
- gnat13Packages.gnatinspect
- gnat13Packages.gprbuild
- gnat13Packages.gprbuild-boot
- gnat13Packages.xmlada
- gnat14 (gnat14Packages.gnat)
- gnat14Packages.gnatcoll-core
- gnat14Packages.gnatcoll-db2ada
- gnat14Packages.gnatcoll-gmp
- gnat14Packages.gnatcoll-iconv
- gnat14Packages.gnatcoll-lzma
- gnat14Packages.gnatcoll-omp
- gnat14Packages.gnatcoll-postgres
- gnat14Packages.gnatcoll-readline
- gnat14Packages.gnatcoll-sql
- gnat14Packages.gnatcoll-sqlite
- gnat14Packages.gnatcoll-syslog
- gnat14Packages.gnatcoll-xref
- gnat14Packages.gnatcoll-zlib
- gnat14Packages.gnatinspect
- gnat14Packages.gnatprove
- gnat14Packages.gpr2
- gnat14Packages.gprbuild
- gnat14Packages.gprbuild-boot
- gnat14Packages.xmlada
- gnatPackages.gnatcoll-core (gnat15Packages.gnatcoll-core)
- gnatPackages.gnatcoll-db2ada (gnat15Packages.gnatcoll-db2ada)
- gnatPackages.gnatcoll-gmp (gnat15Packages.gnatcoll-gmp)
- gnatPackages.gnatcoll-iconv (gnat15Packages.gnatcoll-iconv)
- gnatPackages.gnatcoll-lzma (gnat15Packages.gnatcoll-lzma)
- gnatPackages.gnatcoll-omp (gnat15Packages.gnatcoll-omp)
- gnatPackages.gnatcoll-postgres (gnat15Packages.gnatcoll-postgres)
- gnatPackages.gnatcoll-python3 (gnat15Packages.gnatcoll-python3)
- gnatPackages.gnatcoll-readline (gnat15Packages.gnatcoll-readline)
- gnatPackages.gnatcoll-sql (gnat15Packages.gnatcoll-sql)
- gnatPackages.gnatcoll-sqlite (gnat15Packages.gnatcoll-sqlite)
- gnatPackages.gnatcoll-syslog (gnat15Packages.gnatcoll-syslog)
- gnatPackages.gnatcoll-xref (gnat15Packages.gnatcoll-xref)
- gnatPackages.gnatcoll-zlib (gnat15Packages.gnatcoll-zlib)
- gnatPackages.gnatinspect (gnat15Packages.gnatinspect)
- gnatprove (gnatPackages.gnatprove)
- gnatPackages.gpr2 (gnat15Packages.gpr2)
- gprbuild (gnatPackages.gprbuild)
- gnatPackages.gprbuild-boot (gnat15Packages.gprbuild-boot)
- gnatPackages.xmlada (gnat15Packages.xmlada)
- gnat16 (gnat16Packages.gnat)
- gnat16Packages.gnatcoll-core
- gnat16Packages.gnatcoll-db2ada
- gnat16Packages.gnatcoll-gmp
- gnat16Packages.gnatcoll-iconv
- gnat16Packages.gnatcoll-lzma
- gnat16Packages.gnatcoll-omp
- gnat16Packages.gnatcoll-postgres
- gnat16Packages.gnatcoll-python3
- gnat16Packages.gnatcoll-readline
- gnat16Packages.gnatcoll-sql
- gnat16Packages.gnatcoll-sqlite
- gnat16Packages.gnatcoll-syslog
- gnat16Packages.gnatcoll-xref
- gnat16Packages.gnatcoll-zlib
- gnat16Packages.gnatinspect
- gnat16Packages.gprbuild
- gnat16Packages.gprbuild-boot
- gnat16Packages.xmlada
- python313Packages.myhdl
- python314Packages.myhdl
- yosys-ghdl

---

Error logs: `aarch64-darwin`

alire
<pre>gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/ix3dk0mn56lddmm8h4lmrj004g69ivjw-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/ix3dk0mn56lddmm8h4lmrj004g69ivjw-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/krrky3xvfcdsbz2x377j48bdgp9dyk7g-gprbuild-25.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gprbuild-25.0.0&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/krrky3xvfcdsbz2x377j48bdgp9dyk7g-gprbuild-25.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gprbuild-25.0.0&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/5ahi4999k3gc6yd5bqizn14l7dnb0bf1-xmlada-25.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xmlada-25.0.0&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/5ahi4999k3gc6yd5bqizn14l7dnb0bf1-xmlada-25.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xmlada-25.0.0&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/kgsj106kmqmp2kk2m2vxrjkfaggvb66p-libcxx-21.1.6+apple-sdk-26.5=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-21.1.6+apple-sdk-26.5&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/kgsj106kmqmp2kk2m2vxrjkfaggvb66p-libcxx-21.1.6+apple-sdk-26.5=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-21.1.6+apple-sdk-26.5&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/a31lrq1g54hblcf7wil1cw5jdn8qi52j-compiler-rt-libc-21.1.8-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-compiler-rt-libc-21.1.8-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/a31lrq1g54hblcf7wil1cw5jdn8qi52j-compiler-rt-libc-21.1.8-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-compiler-rt-libc-21.1.8-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/7783lm2vxch7v4v5pmlifkp91qdqdq6d-libiconv-115.100.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libiconv-115.100.1-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/7783lm2vxch7v4v5pmlifkp91qdqdq6d-libiconv-115.100.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libiconv-115.100.1-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/rdhs8xjmdjqdylx2z04dvk2xrr9rxx5r-libresolv-96-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-96-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/rdhs8xjmdjqdylx2z04dvk2xrr9rxx5r-libresolv-96-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-96-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/ix3dk0mn56lddmm8h4lmrj004g69ivjw-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/ix3dk0mn56lddmm8h4lmrj004g69ivjw-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada

   compilation of denc__unix.cpp failed

gprbuild: *** compilation phase failed</pre>

gnat13Packages.gnatprove
<pre>   [Ada]          flow_generated_globals-ali_serialization.ads
   [Ada]          flow_generated_globals-phase_2-read.adb
   [Ada]          flow_generated_globals-phase_2-traversal.adb
   [Ada]          flow_generated_globals-phase_2-visibility.adb
   [Ada]          spark2014vsn.adb
   [Ada]          why-atree-properties.ads
   [Ada]          gnat2why-expr-loops-exits.adb
   [Ada]          gnat2why-expr-loops-inv.adb
   [Ada]          ce_interval_sets.adb
   [Ada]          ce_pretty_printing.adb
   [Ada]          flow-control_flow_graph-utility.adb
ce_parsing.adb:894:22: warning: in instantiation at line 381 [-gnatw.a]
ce_parsing.adb:894:22: warning: assertion will fail at run time [-gnatw.a]

   compilation of ce_parsing.adb failed

gprbuild: *** compilation phase failed
make[1]: *** [Makefile:75: build] Error 4
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-67673-1138474201/source/gnat2why&#x27;
make: *** [Makefile:134: gnat2why] Error 2</pre>

gnat14Packages.gnatcoll-cpp
<pre>gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/26j67sjp463nn0spd0smcgclicigkcks-xmlada-25.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xmlada-25.0.0&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/kmq6qdcg0yq6r4awf02dgq003n42r6zk-python3-3.14.7=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-python3-3.14.7&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/kmq6qdcg0yq6r4awf02dgq003n42r6zk-python3-3.14.7=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-python3-3.14.7&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/kgsj106kmqmp2kk2m2vxrjkfaggvb66p-libcxx-21.1.6+apple-sdk-26.5=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-21.1.6+apple-sdk-26.5&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/kgsj106kmqmp2kk2m2vxrjkfaggvb66p-libcxx-21.1.6+apple-sdk-26.5=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-21.1.6+apple-sdk-26.5&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/a31lrq1g54hblcf7wil1cw5jdn8qi52j-compiler-rt-libc-21.1.8-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-compiler-rt-libc-21.1.8-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/a31lrq1g54hblcf7wil1cw5jdn8qi52j-compiler-rt-libc-21.1.8-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-compiler-rt-libc-21.1.8-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/dnxaylpcq2j6h9gmxq1089brj8iy2p51-gnatcoll-core-25.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gnatcoll-core-25.0.0&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/dnxaylpcq2j6h9gmxq1089brj8iy2p51-gnatcoll-core-25.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gnatcoll-core-25.0.0&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/7783lm2vxch7v4v5pmlifkp91qdqdq6d-libiconv-115.100.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libiconv-115.100.1-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/7783lm2vxch7v4v5pmlifkp91qdqdq6d-libiconv-115.100.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libiconv-115.100.1-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/rdhs8xjmdjqdylx2z04dvk2xrr9rxx5r-libresolv-96-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-96-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/rdhs8xjmdjqdylx2z04dvk2xrr9rxx5r-libresolv-96-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-96-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/ix3dk0mn56lddmm8h4lmrj004g69ivjw-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/ix3dk0mn56lddmm8h4lmrj004g69ivjw-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada

   compilation of cpp_string_support.cpp failed

gprbuild: *** compilation phase failed
process failed with status: 4</pre>

gnat14Packages.gnatcoll-python3
<pre>gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/kgsj106kmqmp2kk2m2vxrjkfaggvb66p-libcxx-21.1.6+apple-sdk-26.5=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-21.1.6+apple-sdk-26.5&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/kgsj106kmqmp2kk2m2vxrjkfaggvb66p-libcxx-21.1.6+apple-sdk-26.5=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-21.1.6+apple-sdk-26.5&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/a31lrq1g54hblcf7wil1cw5jdn8qi52j-compiler-rt-libc-21.1.8-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-compiler-rt-libc-21.1.8-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/a31lrq1g54hblcf7wil1cw5jdn8qi52j-compiler-rt-libc-21.1.8-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-compiler-rt-libc-21.1.8-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/dnxaylpcq2j6h9gmxq1089brj8iy2p51-gnatcoll-core-25.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gnatcoll-core-25.0.0&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/dnxaylpcq2j6h9gmxq1089brj8iy2p51-gnatcoll-core-25.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gnatcoll-core-25.0.0&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/kd3vcijfw3rsdr5lmara6sz1bjks08b4-ncurses-6.6-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/kd3vcijfw3rsdr5lmara6sz1bjks08b4-ncurses-6.6-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/7783lm2vxch7v4v5pmlifkp91qdqdq6d-libiconv-115.100.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libiconv-115.100.1-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/7783lm2vxch7v4v5pmlifkp91qdqdq6d-libiconv-115.100.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libiconv-115.100.1-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/rdhs8xjmdjqdylx2z04dvk2xrr9rxx5r-libresolv-96-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-96-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/rdhs8xjmdjqdylx2z04dvk2xrr9rxx5r-libresolv-96-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-96-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/ix3dk0mn56lddmm8h4lmrj004g69ivjw-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/ix3dk0mn56lddmm8h4lmrj004g69ivjw-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnatcoll-scripts-python.adb:2236:46: warning: &quot;Errors&quot; modified by call, but value overwritten at line 2245 [-gnatwm]

   compilation of python_support.c failed

gprbuild: *** compilation phase failed
process failed with status: 4</pre>

gnatPackages.gnatcoll-cpp
<pre>gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/5ahi4999k3gc6yd5bqizn14l7dnb0bf1-xmlada-25.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xmlada-25.0.0&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/kmq6qdcg0yq6r4awf02dgq003n42r6zk-python3-3.14.7=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-python3-3.14.7&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/kmq6qdcg0yq6r4awf02dgq003n42r6zk-python3-3.14.7=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-python3-3.14.7&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/kgsj106kmqmp2kk2m2vxrjkfaggvb66p-libcxx-21.1.6+apple-sdk-26.5=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-21.1.6+apple-sdk-26.5&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/kgsj106kmqmp2kk2m2vxrjkfaggvb66p-libcxx-21.1.6+apple-sdk-26.5=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-21.1.6+apple-sdk-26.5&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/a31lrq1g54hblcf7wil1cw5jdn8qi52j-compiler-rt-libc-21.1.8-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-compiler-rt-libc-21.1.8-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/a31lrq1g54hblcf7wil1cw5jdn8qi52j-compiler-rt-libc-21.1.8-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-compiler-rt-libc-21.1.8-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/9pccsybhqpxqlh31dc5899gspds5fn9b-gnatcoll-core-25.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gnatcoll-core-25.0.0&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/9pccsybhqpxqlh31dc5899gspds5fn9b-gnatcoll-core-25.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gnatcoll-core-25.0.0&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/7783lm2vxch7v4v5pmlifkp91qdqdq6d-libiconv-115.100.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libiconv-115.100.1-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/7783lm2vxch7v4v5pmlifkp91qdqdq6d-libiconv-115.100.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libiconv-115.100.1-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/rdhs8xjmdjqdylx2z04dvk2xrr9rxx5r-libresolv-96-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-96-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/rdhs8xjmdjqdylx2z04dvk2xrr9rxx5r-libresolv-96-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-96-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/ix3dk0mn56lddmm8h4lmrj004g69ivjw-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/ix3dk0mn56lddmm8h4lmrj004g69ivjw-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada

   compilation of cpp_string_support.cpp failed

gprbuild: *** compilation phase failed
process failed with status: 4</pre>

gnat16Packages.gnatcoll-cpp
<pre>gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/7783lm2vxch7v4v5pmlifkp91qdqdq6d-libiconv-115.100.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libiconv-115.100.1-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/rdhs8xjmdjqdylx2z04dvk2xrr9rxx5r-libresolv-96-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-96-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/rdhs8xjmdjqdylx2z04dvk2xrr9rxx5r-libresolv-96-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-96-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/ix3dk0mn56lddmm8h4lmrj004g69ivjw-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/ix3dk0mn56lddmm8h4lmrj004g69ivjw-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
In file included from /nix/store/bdrp7mv5ymp7845bhrz9r07gwrm5wz5d-gnat-16.2.0/include/c++/16.2.0/ext/string_conversions.h:45,
                 from /nix/store/bdrp7mv5ymp7845bhrz9r07gwrm5wz5d-gnat-16.2.0/include/c++/16.2.0/bits/basic_string.h:4499,
                 from /nix/store/bdrp7mv5ymp7845bhrz9r07gwrm5wz5d-gnat-16.2.0/include/c++/16.2.0/string:58,
                 from /nix/var/nix/builds/nix-67673-1138474199/source/cpp/cpp_string_support.cpp:27:
/nix/store/bdrp7mv5ymp7845bhrz9r07gwrm5wz5d-gnat-16.2.0/include/c++/16.2.0/cstdlib:147:11: error: &#x27;at_quick_exit&#x27; has not been declared in &#x27;::&#x27;
  147 |   using ::at_quick_exit;
      |           ^~~~~~~~~~~~~
/nix/store/bdrp7mv5ymp7845bhrz9r07gwrm5wz5d-gnat-16.2.0/include/c++/16.2.0/cstdlib:170:11: error: &#x27;quick_exit&#x27; has not been declared in &#x27;::&#x27;
  170 |   using ::quick_exit;
      |           ^~~~~~~~~~

   compilation of cpp_string_support.cpp failed

gprbuild: *** compilation phase failed
process failed with status: 4</pre>

gnat16Packages.gpr2
<pre>gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/c0h7j9y5867dcsva5zqff1jqs2aqsvlq-gnatcoll-core-25.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gnatcoll-core-25.0.0&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/c0h7j9y5867dcsva5zqff1jqs2aqsvlq-gnatcoll-core-25.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gnatcoll-core-25.0.0&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/na6wrkix3va55lgxzfm9yqmzdd8h8v9v-gmp-with-cxx-6.3.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gmp-with-cxx-6.3.0-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/na6wrkix3va55lgxzfm9yqmzdd8h8v9v-gmp-with-cxx-6.3.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gmp-with-cxx-6.3.0-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/0nbkqc51ws9h66s8yw7igy5rgpr4idvi-gnatcoll-iconv-25.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gnatcoll-iconv-25.0.0&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/0nbkqc51ws9h66s8yw7igy5rgpr4idvi-gnatcoll-iconv-25.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gnatcoll-iconv-25.0.0&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/7783lm2vxch7v4v5pmlifkp91qdqdq6d-libiconv-115.100.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libiconv-115.100.1-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/7783lm2vxch7v4v5pmlifkp91qdqdq6d-libiconv-115.100.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libiconv-115.100.1-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/rdhs8xjmdjqdylx2z04dvk2xrr9rxx5r-libresolv-96-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-96-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/rdhs8xjmdjqdylx2z04dvk2xrr9rxx5r-libresolv-96-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-96-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/ix3dk0mn56lddmm8h4lmrj004g69ivjw-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada
gnat1: warning: command-line option &#x27;-fmacro-prefix-map=/nix/store/ix3dk0mn56lddmm8h4lmrj004g69ivjw-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev&#x27; is valid for C/C++/ObjC/ObjC++ but not for Ada

   compilation of gpr2-kb-embedded.adb failed
   compilation of gpr2-project_parser-registry.adb failed
   compilation of gpr2-project_parser-create.adb failed
   compilation of gpr2-pack_internal.ads failed

gprbuild: *** compilation phase failed
make: *** [Makefile:177: build-lib-static] Error 4</pre>
