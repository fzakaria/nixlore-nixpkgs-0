From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libewf: add lib, dev & man outputs
Date: Wed, 21 Jan 2026 14:56:55 +0000
Message-ID: <482257.c3778566695@nixpkgs.nixlore.dev>
In-Reply-To: <482257@nixpkgs.nixlore.dev>
References: <482257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482257#issuecomment-3778566695
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482257`
Commit: [`d4d6af7c78524e641c03604d061a8d50bd80e725`](https://github.com/NixOS/nixpkgs/commit/d4d6af7c78524e641c03604d061a8d50bd80e725) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4d6af7c78524e641c03604d061a8d50bd80e725..pull/482257/head))
Merge: [`7c3bcd5b4ccf40b9df47f5fec174111252455b69`](https://github.com/NixOS/nixpkgs/commit/7c3bcd5b4ccf40b9df47f5fec174111252455b69)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21209778187

---
### `x86_64-linux`

  :x: 1 package failed to build:

- bulk_extractor

  :white_check_mark: 27 packages built:

- apkleaks
- apkleaks.dist
- autopsy
- binwalk
- cutter
- rizinPlugins.jsdec (cutterPlugins.jsdec)
- cutterPlugins.rz-ghidra
- diffoscope
- diffoscope.dist
- diffoscope.man
- ghidra-extensions.ghidraninja-ghidra-scripts
- iaito
- jadx
- libewf
- libewf.dev
- libewf.lib
- libewf.man
- python313Packages.r2pipe
- python313Packages.r2pipe.dist
- python314Packages.r2pipe
- python314Packages.r2pipe.dist
- quark-engine
- quark-engine.dist
- radare2
- rizin
- rizinPlugins.rz-ghidra
- sleuthkit

---

Error logs: `x86_64-linux`

bulk_extractor
<pre>exif_entry.h:6:1: note: &#x27;uint16_t&#x27; is defined in header &#x27;&lt;cstdint&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;cstdint&gt;&#x27;
    5 | #include &lt;memory&gt;
  +++ |+#include &lt;cstdint&gt;
    6 |
exif_entry.h:18:24: error: expected &#x27;)&#x27; before &#x27;ifd_type_&#x27;
   18 |     exif_entry(uint16_t ifd_type_, const std::string &amp;name_, const std::string &amp;value_);
      |               ~        ^~~~~~~~~~
      |                        )
g++ -std=gnu++17  -DHAVE_CONFIG_H -I. -I..  -DNOMINMAX -I/nix/store/55fckh05snmnaynvf505apr655y68nzc-icu4c-76.1-dev/include -I/nix/store/vv1q0ipzmw3z24z6sywaismha4k2lh55-re2-2025-08-12-dev/include -I/nix/store/xqzlrylbrpvhpx422zgssjknf8p0xajh-abseil-cpp-20250814.1/include -pthread  -I../src/be20_api -I../src/be20_api/utfcpp/source -DUTC_OFFSET=+0000   -MD -O2 -O3 -Wall -Wcast-align -Wdisabled-optimization -Weffc++ -Wfloat-equal -Wmissing-noreturn -Wmultichar -Woverloaded-virtual -Wpointer-arith -Wredundant-decls -Wshadow -Wsign-promo -Wwrite-strings -fPIC -g  -c -o exif_entry.o exif_entry.cpp
make[2]: *** [Makefile:1530: exif_reader.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from exif_entry.cpp:21:
be20_api/utils.h: In function &#x27;std::string subprocess_call(const char*)&#x27;:
be20_api/utils.h:183:44: warning: ignoring attributes on template argument &#x27;int (*)(FILE*)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wignored-attributes-Wignored-attributes8;;]
  183 |     std::unique_ptr&lt;FILE, decltype(&amp;pclose)&gt; pipe(popen(cmd, &quot;r&quot;), pclose);
      |                                            ^
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:533: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:473: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- bulk_extractor

  :white_check_mark: 23 packages built:

- apkleaks
- apkleaks.dist
- binwalk
- cutter
- rizinPlugins.jsdec (cutterPlugins.jsdec)
- cutterPlugins.rz-ghidra
- ghidra-extensions.ghidraninja-ghidra-scripts
- iaito
- jadx
- libewf
- libewf.dev
- libewf.lib
- libewf.man
- python313Packages.r2pipe
- python313Packages.r2pipe.dist
- python314Packages.r2pipe
- python314Packages.r2pipe.dist
- quark-engine
- quark-engine.dist
- radare2
- rizin
- rizinPlugins.rz-ghidra
- sleuthkit

---

Error logs: `aarch64-linux`

bulk_extractor
<pre>g++ -std=gnu++17  -DHAVE_CONFIG_H -I. -I..  -DNOMINMAX -I/nix/store/8cwf1djy7s1g1wmkxbdahflgcz5s9hkl-abseil-cpp-20250814.1/include -I/nix/store/ij9r7kr53zfp882d78avm6md6kzn7s40-icu4c-76.1-dev/include -I/nix/store/mzcdnpn4ayh2zmafn5dvbaihd19si6ya-re2-2025-08-12-dev/include -pthread  -I../src/be20_api -I../src/be20_api/utfcpp/source -DUTC_OFFSET=+0000   -MD -O2 -O3 -Wall -Wcast-align -Wdisabled-optimization -Weffc++ -Wfloat-equal -Wmissing-noreturn -Wmultichar -Woverloaded-virtual -Wpointer-arith -Wredundant-decls -Wshadow -Wsign-promo -Wwrite-strings -fPIC -g  -c -o exif_reader.o exif_reader.cpp
In file included from exif_reader.h:19,
                 from exif_reader.cpp:17:
exif_entry.h:15:11: error: &#x27;uint16_t&#x27; does not name a type
   15 |     const uint16_t ifd_type {};
      |           ^~~~~~~~
exif_entry.h:6:1: note: &#x27;uint16_t&#x27; is defined in header &#x27;&lt;cstdint&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;cstdint&gt;&#x27;
    5 | #include &lt;memory&gt;
  +++ |+#include &lt;cstdint&gt;
    6 |
exif_entry.h:18:24: error: expected &#x27;)&#x27; before &#x27;ifd_type_&#x27;
   18 |     exif_entry(uint16_t ifd_type_, const std::string &amp;name_, const std::string &amp;value_);
      |               ~        ^~~~~~~~~~
      |                        )
make[2]: *** [Makefile:1530: exif_reader.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:533: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:473: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- apkleaks
- apkleaks.dist
- jadx
- quark-engine
- quark-engine.dist

  :white_check_mark: 18 packages built:

- autopsy
- binwalk
- bulk_extractor
- cutter
- rizinPlugins.jsdec (cutterPlugins.jsdec)
- ghidra-extensions.ghidraninja-ghidra-scripts
- libewf
- libewf.dev
- libewf.lib
- libewf.man
- python313Packages.r2pipe
- python313Packages.r2pipe.dist
- python314Packages.r2pipe
- python314Packages.r2pipe.dist
- radare2
- rizin
- rizinPlugins.rz-ghidra
- sleuthkit

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- apkleaks
- apkleaks.dist
- jadx

  :white_check_mark: 22 packages built:

- binwalk
- bulk_extractor
- cutter
- rizinPlugins.jsdec (cutterPlugins.jsdec)
- diffoscope
- diffoscope.dist
- diffoscope.man
- ghidra-extensions.ghidraninja-ghidra-scripts
- libewf
- libewf.dev
- libewf.lib
- libewf.man
- python313Packages.r2pipe
- python313Packages.r2pipe.dist
- python314Packages.r2pipe
- python314Packages.r2pipe.dist
- quark-engine
- quark-engine.dist
- radare2
- rizin
- rizinPlugins.rz-ghidra
- sleuthkit

---

Error logs: `aarch64-darwin`

jadx
<pre>2026-01-21T13:19:50.976+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [e56cbdba-b27f-42f6-881c-867ec27fa280 port:49207, addresses:[localhost/127.0.0.1]].
2026-01-21T13:19:50.979+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Wed Jan 21 13:19:50 UTC 2026, with address: [e56cbdba-b27f-42f6-881c-867ec27fa280 port:49207, addresses:[localhost/127.0.0.1]]
2026-01-21T13:19:50.980+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [e56cbdba-b27f-42f6-881c-867ec27fa280 port:49207, addresses:[localhost/127.0.0.1]]
2026-01-21T13:19:50.980+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=ff6cc9e7-fd2f-4259-bdf7-796e91c17846,javaHome=/nix/store/dqjjg2zpsnsbcms3lhxw0rfbv959mmq5-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3062-943201700/tmp.EY7wt0MIWq/daemon,pid=23533,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3062-943201700/tmp.TI4IGFMG1Y/keystore,-Djavax.net.ssl.trustStorePassword=FPNIEW23H75J6KA5,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-21T13:19:50.980+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [e56cbdba-b27f-42f6-881c-867ec27fa280 port:49207, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=ff6cc9e7-fd2f-4259-bdf7-796e91c17846,javaHome=/nix/store/dqjjg2zpsnsbcms3lhxw0rfbv959mmq5-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3062-943201700/tmp.EY7wt0MIWq/daemon,pid=23533,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3062-943201700/tmp.TI4IGFMG1Y/keystore,-Djavax.net.ssl.trustStorePassword=FPNIEW23H75J6KA5,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-21T13:19:50.996+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-21T13:19:50.998+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-21T13:19:50.999+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-21T13:19:51.000+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-21T13:19:51.001+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-21T13:19:51.002+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-21T13:19:51.003+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-01-21T13:19:51.004+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
