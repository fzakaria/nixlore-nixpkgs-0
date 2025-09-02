From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add uutils-coreutils stdenv (rebased)
Date: Tue, 02 Sep 2025 02:33:28 +0000
Message-ID: <439351.c3243599097@nixpkgs.nixlore.dev>
In-Reply-To: <439351@nixpkgs.nixlore.dev>
References: <439351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439351#issuecomment-3243599097
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439351 --package pkgsUutils.chicken --package pkgsUutils.dash --package pkgsUutils.emacs --package pkgsUutils.screen --package pkgsUutils.nawk --package pkgsUutils.gawk --package pkgsUutils.ghc --package pkgsUutils.vim --package pkgsUutils.git --package pkgsUutils.gnumake --package pkgsUutils.bash --package pkgsUutils.sbcl --package pkgsUutils.ripgrep --package pkgsUutils.openjdk --package pkgsUutils.tcl --package pkgsUutils.go --package pkgsUutils.python3 --package pkgsUutils.tinycc --package pkgsUutils.julia --package pkgsUutils.tmux --package pkgsUutils.pforth --package pkgsUutils.htop --package pkgsUutils.fish --package pkgsUutils.gnu-coreutils --package pkgsUutils.the-powder-toy --package pkgsUutils.uutils-coreutils --package pkgsUutils.rustc --package pkgsUutils.chez --package pkgsUutils.cmake --package pkgsUutils.guile --package pkgsUutils.gnupg --package pkgsUutils.binutils-unwrapped`
Commit: `ed5b87a9021b51b004f4cb394980b6d4c4ffe969`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- pkgsUutils.emacs
- pkgsUutils.fish
- pkgsUutils.fish.doc (pkgsUutils.fish.doc.doc)
- pkgsUutils.julia
- pkgsUutils.sbcl
- pkgsUutils.screen
- pkgsUutils.the-powder-toy

  :white_check_mark: 61 packages built:

- pkgsUutils.bash
- pkgsUutils.bash.debug (pkgsUutils.bash.debug.debug, pkgsUutils.bash.debug.dev, pkgsUutils.bash.debug.doc, pkgsUutils.bash.debug.info, pkgsUutils.bash.debug.man)
- pkgsUutils.bash.dev (pkgsUutils.bash.dev.debug, pkgsUutils.bash.dev.dev, pkgsUutils.bash.dev.doc, pkgsUutils.bash.dev.info, pkgsUutils.bash.dev.man)
- pkgsUutils.bash.doc (pkgsUutils.bash.doc.debug, pkgsUutils.bash.doc.dev, pkgsUutils.bash.doc.doc, pkgsUutils.bash.doc.info, pkgsUutils.bash.doc.man)
- pkgsUutils.bash.info (pkgsUutils.bash.info.debug, pkgsUutils.bash.info.dev, pkgsUutils.bash.info.doc, pkgsUutils.bash.info.info, pkgsUutils.bash.info.man)
- pkgsUutils.bash.man (pkgsUutils.bash.man.debug, pkgsUutils.bash.man.dev, pkgsUutils.bash.man.doc, pkgsUutils.bash.man.info, pkgsUutils.bash.man.man)
- pkgsUutils.binutils-unwrapped
- pkgsUutils.binutils-unwrapped.dev (pkgsUutils.binutils-unwrapped.dev.dev, pkgsUutils.binutils-unwrapped.dev.info, pkgsUutils.binutils-unwrapped.dev.lib, pkgsUutils.binutils-unwrapped.dev.man)
- pkgsUutils.binutils-unwrapped.info (pkgsUutils.binutils-unwrapped.info.dev, pkgsUutils.binutils-unwrapped.info.info, pkgsUutils.binutils-unwrapped.info.lib, pkgsUutils.binutils-unwrapped.info.man)
- pkgsUutils.binutils-unwrapped.lib (pkgsUutils.binutils-unwrapped.lib.dev, pkgsUutils.binutils-unwrapped.lib.info, pkgsUutils.binutils-unwrapped.lib.lib, pkgsUutils.binutils-unwrapped.lib.man)
- pkgsUutils.binutils-unwrapped.man (pkgsUutils.binutils-unwrapped.man.dev, pkgsUutils.binutils-unwrapped.man.info, pkgsUutils.binutils-unwrapped.man.lib, pkgsUutils.binutils-unwrapped.man.man)
- pkgsUutils.chez
- pkgsUutils.chicken
- pkgsUutils.cmake
- pkgsUutils.cmake.debug (pkgsUutils.cmake.debug.debug)
- pkgsUutils.dash
- pkgsUutils.gawk
- pkgsUutils.gawk.info (pkgsUutils.gawk.info.info, pkgsUutils.gawk.info.man)
- pkgsUutils.gawk.man (pkgsUutils.gawk.man.info, pkgsUutils.gawk.man.man)
- pkgsUutils.ghc
- pkgsUutils.ghc.doc (pkgsUutils.ghc.doc.doc)
- pkgsUutils.git
- pkgsUutils.git.debug (pkgsUutils.git.debug.debug, pkgsUutils.git.debug.doc)
- pkgsUutils.git.doc (pkgsUutils.git.doc.debug, pkgsUutils.git.doc.doc)
- pkgsUutils.gnu-coreutils
- pkgsUutils.gnu-coreutils.debug (pkgsUutils.gnu-coreutils.debug.debug, pkgsUutils.gnu-coreutils.debug.info)
- pkgsUutils.gnu-coreutils.info (pkgsUutils.gnu-coreutils.info.debug, pkgsUutils.gnu-coreutils.info.info)
- pkgsUutils.gnumake
- pkgsUutils.gnumake.debug (pkgsUutils.gnumake.debug.debug, pkgsUutils.gnumake.debug.info, pkgsUutils.gnumake.debug.man)
- pkgsUutils.gnumake.info (pkgsUutils.gnumake.info.debug, pkgsUutils.gnumake.info.info, pkgsUutils.gnumake.info.man)
- pkgsUutils.gnumake.man (pkgsUutils.gnumake.man.debug, pkgsUutils.gnumake.man.info, pkgsUutils.gnumake.man.man)
- pkgsUutils.gnupg
- pkgsUutils.go
- pkgsUutils.guile
- pkgsUutils.guile.dev (pkgsUutils.guile.dev.dev, pkgsUutils.guile.dev.info)
- pkgsUutils.guile.info (pkgsUutils.guile.info.dev, pkgsUutils.guile.info.info)
- pkgsUutils.htop
- pkgsUutils.nawk
- pkgsUutils.nawk.man (pkgsUutils.nawk.man.man)
- pkgsUutils.openjdk
- pkgsUutils.openjdk.debug (pkgsUutils.openjdk.debug.debug)
- pkgsUutils.pforth
- pkgsUutils.python3
- pkgsUutils.python3.debug (pkgsUutils.python3.debug.debug)
- pkgsUutils.ripgrep
- pkgsUutils.rustc
- pkgsUutils.rustc.doc (pkgsUutils.rustc.doc.doc, pkgsUutils.rustc.doc.man)
- pkgsUutils.rustc.man (pkgsUutils.rustc.man.doc, pkgsUutils.rustc.man.man)
- pkgsUutils.tcl
- pkgsUutils.tcl.man (pkgsUutils.tcl.man.man)
- pkgsUutils.tinycc
- pkgsUutils.tinycc.dev (pkgsUutils.tinycc.dev.dev, pkgsUutils.tinycc.dev.doc, pkgsUutils.tinycc.dev.info, pkgsUutils.tinycc.dev.lib, pkgsUutils.tinycc.dev.man)
- pkgsUutils.tinycc.doc (pkgsUutils.tinycc.doc.dev, pkgsUutils.tinycc.doc.doc, pkgsUutils.tinycc.doc.info, pkgsUutils.tinycc.doc.lib, pkgsUutils.tinycc.doc.man)
- pkgsUutils.tinycc.info (pkgsUutils.tinycc.info.dev, pkgsUutils.tinycc.info.doc, pkgsUutils.tinycc.info.info, pkgsUutils.tinycc.info.lib, pkgsUutils.tinycc.info.man)
- pkgsUutils.tinycc.lib (pkgsUutils.tinycc.lib.dev, pkgsUutils.tinycc.lib.doc, pkgsUutils.tinycc.lib.info, pkgsUutils.tinycc.lib.lib, pkgsUutils.tinycc.lib.man)
- pkgsUutils.tinycc.man (pkgsUutils.tinycc.man.dev, pkgsUutils.tinycc.man.doc, pkgsUutils.tinycc.man.info, pkgsUutils.tinycc.man.lib, pkgsUutils.tinycc.man.man)
- pkgsUutils.tmux
- pkgsUutils.tmux.man (pkgsUutils.tmux.man.man)
- pkgsUutils.uutils-coreutils
- pkgsUutils.vim
- pkgsUutils.vim.xxd (pkgsUutils.vim.xxd.xxd)

---

Error logs: `x86_64-linux`

pkgsUutils.fish
<pre>	125 - tmux-abbr.fish (Skipped)
	126 - tmux-autosuggestion.fish (Skipped)
	127 - tmux-bind.fish (Skipped)
	128 - tmux-bind2.fish (Skipped)
	129 - tmux-commandline.fish (Skipped)
	130 - tmux-complete.fish (Skipped)
	131 - tmux-complete2.fish (Skipped)
	132 - tmux-history-search.fish (Skipped)
	133 - tmux-job.fish (Skipped)
	134 - tmux-multiline-prompt.fish (Skipped)
	135 - tmux-prompt.fish (Skipped)
	136 - tmux-signal.fish (Skipped)
	137 - tmux-transient.fish (Skipped)

The following tests FAILED:
	 35 - default-setup-path.fish (Failed)
Errors while running CTest
FAILED: [code=8] CMakeFiles/fish_run_tests /build/source/build/CMakeFiles/fish_run_tests
cd /build/source/build &amp;&amp; env FISH_FORCE_COLOR=1 FISH_SOURCE_DIR=/build/source /nix/store/c34yrdmwsbv3hj76r1wp9idc4ws14x1g-cmake-3.31.7/bin/ctest --force-new-ctest-process --output-on-failure --progress
ninja: build stopped: subcommand failed.</pre>

pkgsUutils.julia
<pre>      libngtcp2_crypto_boringssl: no (CFLAGS=&#x27;&#x27; LIBS=&#x27;&#x27;)
      libnghttp3:     no (CFLAGS=&#x27;&#x27; LIBS=&#x27;&#x27;)
      libbpf:         no (CFLAGS=&#x27;&#x27; LIBS=&#x27;&#x27;)
      Libevent(SSL):  no (CFLAGS=&#x27;&#x27; LIBS=&#x27;&#x27;)
      Jansson:        no (CFLAGS=&#x27;&#x27; LIBS=&#x27;&#x27;)
      Jemalloc:       no (CFLAGS=&#x27;&#x27; LIBS=&#x27;&#x27;)
      Zlib:           no (CFLAGS=&#x27;&#x27; LIBS=&#x27;&#x27;)
      Systemd:        no (CFLAGS=&#x27;&#x27; LIBS=&#x27;&#x27;)
    Third-party:
      http-parser:    no
      MRuby:          no (CFLAGS=&#x27;&#x27; LIBS=&#x27;&#x27;)
      Neverbleed:     no
    Features:
      Applications:   no
      HPACK tools:    no
      Examples:       no
      Threading:      yes
      HTTP/3 (EXPERIMENTAL): no

make: *** [Makefile:79: julia-deps] Error 2</pre>

pkgsUutils.sbcl
<pre> 1174 | static void CPU_SPLIT raise_survivors(void) {
      |                       ^~~~~~~~~~~~~~~
mark-region.c:1048:23: error: the call requires &#x27;ifunc&#x27;, which is not supported by this target
 1048 | static void CPU_SPLIT scavenge_root_gens_worker(void) {
      |                       ^~~~~~~~~~~~~~~~~~~~~~~~~
mark-region.c:790:13: error: the call requires &#x27;ifunc&#x27;, which is not supported by this target
  790 | static void sweep_small_page(page_index_t p) {
      |             ^~~~~~~~~~~~~~~~
mark-region.c:780:21: error: the call requires &#x27;ifunc&#x27;, which is not supported by this target
  780 | static page_bytes_t count_dead_bytes(page_index_t p) {
      |                     ^~~~~~~~~~~~~~~~
mark-region.c:331:6: error: the call requires &#x27;ifunc&#x27;, which is not supported by this target
  331 | void mr_update_closed_region(struct alloc_region *region, generation_index_t gen) {
      |      ^~~~~~~~~~~~~~~~~~~~~~~
make: *** [&lt;builtin&gt;: mark-region.o] Error 1
make: Leaving directory &#x27;/build/sbcl-2.5.7/src/runtime&#x27;

real	0m13.308s
user	0m9.323s
sys	0m3.708s</pre>

pkgsUutils.screen
<pre>gcc -c -iquote. -DSCREENENCODINGS=&#x27;&quot;/nix/store/cji7yvzrxgbb5invdikxz9krl4yx7xfb-screen-5.0.1/share/screen/utf8encodings&quot;&#x27; -DBUILD_DATE=&#x27;&quot;2025-05-15 15:05:07&quot;&#x27; -g -O2 -Wall -Wextra -std=c17 tty.c -o tty.o
gcc -c -iquote. -DSCREENENCODINGS=&#x27;&quot;/nix/store/cji7yvzrxgbb5invdikxz9krl4yx7xfb-screen-5.0.1/share/screen/utf8encodings&quot;&#x27; -DBUILD_DATE=&#x27;&quot;2025-05-15 15:05:07&quot;&#x27; -g -O2 -Wall -Wextra -std=c17 utmp.c -o utmp.o
gcc -c -iquote. -DSCREENENCODINGS=&#x27;&quot;/nix/store/cji7yvzrxgbb5invdikxz9krl4yx7xfb-screen-5.0.1/share/screen/utf8encodings&quot;&#x27; -DBUILD_DATE=&#x27;&quot;2025-05-15 15:05:07&quot;&#x27; -g -O2 -Wall -Wextra -std=c17 viewport.c -o viewport.o
gcc -c -iquote. -DSCREENENCODINGS=&#x27;&quot;/nix/store/cji7yvzrxgbb5invdikxz9krl4yx7xfb-screen-5.0.1/share/screen/utf8encodings&quot;&#x27; -DBUILD_DATE=&#x27;&quot;2025-05-15 15:05:07&quot;&#x27; -g -O2 -Wall -Wextra -std=c17 window.c -o window.o
gcc -c -iquote. -DSCREENENCODINGS=&#x27;&quot;/nix/store/cji7yvzrxgbb5invdikxz9krl4yx7xfb-screen-5.0.1/share/screen/utf8encodings&quot;&#x27; -DBUILD_DATE=&#x27;&quot;2025-05-15 15:05:07&quot;&#x27; -g -O2 -Wall -Wextra -std=c17 winmsg.c -o winmsg.o
gcc -c -iquote. -DSCREENENCODINGS=&#x27;&quot;/nix/store/cji7yvzrxgbb5invdikxz9krl4yx7xfb-screen-5.0.1/share/screen/utf8encodings&quot;&#x27; -DBUILD_DATE=&#x27;&quot;2025-05-15 15:05:07&quot;&#x27; -g -O2 -Wall -Wextra -std=c17 winmsgbuf.c -o winmsgbuf.o
gcc -c -iquote. -DSCREENENCODINGS=&#x27;&quot;/nix/store/cji7yvzrxgbb5invdikxz9krl4yx7xfb-screen-5.0.1/share/screen/utf8encodings&quot;&#x27; -DBUILD_DATE=&#x27;&quot;2025-05-15 15:05:07&quot;&#x27; -g -O2 -Wall -Wextra -std=c17 winmsgcond.c -o winmsgcond.o
gcc  -o screen screen.o acls.o ansi.o attacher.o backtick.o canvas.o comm.o display.o encoding.o fileio.o help.o input.o kmapdef.o layer.o layout.o list_display.o list_generic.o list_license.o list_window.o logfile.o mark.o misc.o process.o pty.o resize.o sched.o search.o socket.o telnet.o term.o termcap.o tty.o utmp.o viewport.o window.o winmsg.o winmsgbuf.o winmsgcond.o -lncursesw  -lpam
buildPhase completed in 2 minutes 33 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
check flags: SHELL=/nix/store/nbzx54fqb6wc3imv8r7qhjhh2nyahbh8-bash-5.3p3/bin/bash VERBOSE=y check
gcc -c -iquote. -DSCREENENCODINGS=&#x27;&quot;/nix/store/cji7yvzrxgbb5invdikxz9krl4yx7xfb-screen-5.0.1/share/screen/utf8encodings&quot;&#x27; -DBUILD_DATE=&#x27;&quot;2025-05-15 15:05:07&quot;&#x27; -g -O2 -Wall -Wextra -std=c17 tests/mallocmock.c -o tests/mallocmock.o
gcc -iquote. -DSCREENENCODINGS=&#x27;&quot;/nix/store/cji7yvzrxgbb5invdikxz9krl4yx7xfb-screen-5.0.1/share/screen/utf8encodings&quot;&#x27; -DBUILD_DATE=&#x27;&quot;2025-05-15 15:05:07&quot;&#x27; -g -O2 -Wall -Wextra -std=c17 tests/test-winmsgbuf.c -o tests/test-winmsgbuf winmsgbuf.o tests/mallocmock.o
/nix/store/zranh8558yfwn4m7mcqgmh55jxbbxf44-binutils-2.44/bin/ld: tests/mallocmock.o: in function `malloc&#x27;:
/build/screen-5.0.1/tests/mallocmock.c:45:(.text+0x17): undefined reference to `__libc_malloc&#x27;
/nix/store/zranh8558yfwn4m7mcqgmh55jxbbxf44-binutils-2.44/bin/ld: tests/mallocmock.o: in function `realloc&#x27;:
/build/screen-5.0.1/tests/mallocmock.c:54:(.text+0x47): undefined reference to `__libc_realloc&#x27;
collect2: error: ld returned 1 exit status
make: *** [Makefile:77: tests/test-winmsgbuf] Error 1</pre>
