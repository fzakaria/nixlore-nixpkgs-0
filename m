From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciidoctor-with-extensions: add 'prawn-gmagick' gem for WebP support
Date: Fri, 22 May 2026 19:16:42 +0000
Message-ID: <522397.c4522043431@nixpkgs.nixlore.dev>
In-Reply-To: <522397@nixpkgs.nixlore.dev>
References: <522397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522397#issuecomment-4522043431
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522397`
Commit: `6d65269a03b9899f748780a82a0d603f884dd79e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tsduck

  :white_check_mark: 1 package built:

- asciidoctor-with-extensions

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tsduck

  :white_check_mark: 1 package built:

- asciidoctor-with-extensions

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- tsduck

  :white_check_mark: 1 package built:

- asciidoctor-with-extensions

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tsduck

  :white_check_mark: 1 package built:

- asciidoctor-with-extensions

---

tsduck
<pre>condition: thread.start()

*** ThreadTest::DeleteWhenTerminated, assertion failure, utestThread.cpp, line 190
condition: thread-&gt;start()

*** ThreadTest::MutexTimeout, assertion failure, utestThread.cpp, line 258
condition: thread.start()

*** ThreadTest::Termination, assertion failure, utestThread.cpp, line 141
condition: thread.start()

*** TSProcessorTest::Processing, incorrect value, utestTSProcessor.cpp, line 230
expected: 5 (&quot;5&quot;)
actual:   1 (&quot;handler1.logs.size()&quot;)

*** FAILURES (6 tests FAILED, 645 passed, 6 assertions FAILED, 31820 passed)

make[2]: *** [Makefile:45: test-shared] Error 1
make[1]: *** [Makefile:42: test] Error 2
make: *** [Makefile:29: test] Error 2</pre>

---

tsduck
<pre>condition: thread.start()

*** ThreadTest::DeleteWhenTerminated, assertion failure, utestThread.cpp, line 190
condition: thread-&gt;start()

*** ThreadTest::MutexTimeout, assertion failure, utestThread.cpp, line 258
condition: thread.start()

*** ThreadTest::Termination, assertion failure, utestThread.cpp, line 141
condition: thread.start()

*** TSProcessorTest::Processing, incorrect value, utestTSProcessor.cpp, line 230
expected: 5 (&quot;5&quot;)
actual:   1 (&quot;handler1.logs.size()&quot;)

*** FAILURES (6 tests FAILED, 645 passed, 6 assertions FAILED, 31820 passed)

make[2]: *** [Makefile:45: test-shared] Error 1
make[1]: *** [Makefile:42: test] Error 2
make: *** [Makefile:29: test] Error 2</pre>

---

tsduck
<pre>  [DEP] tsmux.cpp
  [DEP] tsnet.cpp
  [DEP] tsprofiling.cpp
make[2]: *** No rule to make target &#x27;/nix/var/nix/builds/nix-89947-241484650/source/bin/release-x86_64-darwin01/libtsduck.dylib&#x27;, needed by &#x27;/nix/var/nix/builds/nix-89947-241484650/source/bin/release-x86_64-darwin01/tsmux&#x27;.  Stop.
make[2]: *** Waiting for unfinished jobs....
  [CXX] tsmux.cpp
In file included from tsmux.cpp:12:
In file included from /nix/var/nix/builds/nix-89947-241484650/source/src/libtsduck/plugins/apps/tsMuxer.h:15:
In file included from /nix/var/nix/builds/nix-89947-241484650/source/src/libtsduck/plugins/infra/tsPluginEventHandlerRegistry.h:15:
In file included from /nix/var/nix/builds/nix-89947-241484650/source/src/libtsduck/plugins/plugins/tsPlugin.h:18:
/nix/var/nix/builds/nix-89947-241484650/source/src/libtsduck/dtv/transport/tsTSPacketMetadata.h:371:26: error: bit-field &#x27;_pad1&#x27; of type &#x27;unsigned int&#x27; has a different storage size than the preceding bit-field (4 vs 1 bytes) and will not be packed under the Microsoft ABI [-Werror,-Wms-bitfield-padding]
  371 |         unsigned int     _pad1 : 4;             // Padding to next byte.
      |                          ^
/nix/var/nix/builds/nix-89947-241484650/source/src/libtsduck/dtv/transport/tsTSPacketMetadata.h:368:26: note: preceding bit-field &#x27;_nullified&#x27; declared here with type &#x27;bool&#x27;
  368 |         bool             _nullified : 1;        // Packet was explicitly turned into a null packet by a plugin.
      |                          ^
1 error generated.
make[2]: *** [../../Makefile.inc:66: /nix/var/nix/builds/nix-89947-241484650/source/bin/release-x86_64-darwin01/objs-utils/tsmux.o] Error 1
make[1]: *** [Makefile:14: default] Error 2
make: *** [Makefile:18: default] Error 2</pre>

---

tsduck
<pre>  [DEP] tsmux.cpp
  [DEP] tsnet.cpp
  [DEP] tsprofiling.cpp
make[2]: *** No rule to make target &#x27;/nix/var/nix/builds/nix-89966-169956866/source/bin/release-arm-darwin01/libtsduck.dylib&#x27;, needed by &#x27;/nix/var/nix/builds/nix-89966-169956866/source/bin/release-arm-darwin01/tsmux&#x27;.  Stop.
make[2]: *** Waiting for unfinished jobs....
  [CXX] tsmux.cpp
In file included from tsmux.cpp:12:
In file included from /nix/var/nix/builds/nix-89966-169956866/source/src/libtsduck/plugins/apps/tsMuxer.h:15:
In file included from /nix/var/nix/builds/nix-89966-169956866/source/src/libtsduck/plugins/infra/tsPluginEventHandlerRegistry.h:15:
In file included from /nix/var/nix/builds/nix-89966-169956866/source/src/libtsduck/plugins/plugins/tsPlugin.h:18:
/nix/var/nix/builds/nix-89966-169956866/source/src/libtsduck/dtv/transport/tsTSPacketMetadata.h:371:26: error: bit-field &#x27;_pad1&#x27; of type &#x27;unsigned int&#x27; has a different storage size than the preceding bit-field (4 vs 1 bytes) and will not be packed under the Microsoft ABI [-Werror,-Wms-bitfield-padding]
  371 |         unsigned int     _pad1 : 4;             // Padding to next byte.
      |                          ^
/nix/var/nix/builds/nix-89966-169956866/source/src/libtsduck/dtv/transport/tsTSPacketMetadata.h:368:26: note: preceding bit-field &#x27;_nullified&#x27; declared here with type &#x27;bool&#x27;
  368 |         bool             _nullified : 1;        // Packet was explicitly turned into a null packet by a plugin.
      |                          ^
1 error generated.
make[2]: *** [../../Makefile.inc:66: /nix/var/nix/builds/nix-89966-169956866/source/bin/release-arm-darwin01/objs-utils/tsmux.o] Error 1
make[1]: *** [Makefile:14: default] Error 2
make: *** [Makefile:18: default] Error 2</pre>
