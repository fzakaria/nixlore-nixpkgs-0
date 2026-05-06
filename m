From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hiredis: 1.2.0 -> 1.3.0, adopt
Date: Wed, 06 May 2026 19:54:24 +0000
Message-ID: <517392.c4391553505@nixpkgs.nixlore.dev>
In-Reply-To: <517392@nixpkgs.nixlore.dev>
References: <517392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517392#issuecomment-4391553505
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517392`
Commit: [`1bb4c6be164ea1aa78987c7bf41605508a95d553`](https://github.com/NixOS/nixpkgs/commit/1bb4c6be164ea1aa78987c7bf41605508a95d553) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1bb4c6be164ea1aa78987c7bf41605508a95d553..pull/517392/head))
Merge: [`ce1d1a460c30990b1e3b8197c4e0927cb40c23ca`](https://github.com/NixOS/nixpkgs/commit/ce1d1a460c30990b1e3b8197c4e0927cb40c23ca)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/25455136506

---
### `x86_64-linux`

  :x: 1 package failed to build:

- libjson-rpc-cpp

  :white_check_mark: 34 packages built:

- alive2
- ccache
- ccache.man
- ccacheStdenv
- ccacheWrapper
- collectd
- gawk-with-extensions
- gawkextlib.redis
- gvm-libs
- hiredis
- luanti
- luanti-server
- ntopng
- ollama-vulkan
- opensmtpd-table-redis
- openvas-scanner
- php82Extensions.relay
- php83Extensions.relay
- phpExtensions.relay (php84Extensions.relay)
- php85Extensions.relay
- postgresql14Packages.pg-gvm
- postgresql15Packages.pg-gvm
- postgresql16Packages.pg-gvm
- postgresqlPackages.pg-gvm (postgresql17Packages.pg-gvm)
- postgresql18Packages.pg-gvm
- redis-plus-plus
- rsyslog
- suricata
- syslogng
- syslogng.man
- unbound-full
- unbound-full.lib
- unbound-full.man
- webdis

---

Error logs: `x86_64-linux`

libjson-rpc-cpp
<pre>[ 38%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/client/pyclientstubgenerator.cpp.o
[ 39%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/codegenerator.cpp.o
[ 41%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/helper/cpphelper.cpp.o
[ 42%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/server/cppserverstubgenerator.cpp.o
[ 43%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/stubgenerator.cpp.o
[ 45%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/stubgeneratorfactory.cpp.o
[ 46%] Linking CXX shared library ../../lib/libjsonrpccpp-stub.so
[ 46%] Built target libjsonrpcstub
[ 46%] Built target manpage
[ 47%] Building CXX object src/stubgenerator/CMakeFiles/jsonrpcstub.dir/main.cpp.o
[ 49%] Linking CXX executable ../../bin/jsonrpcstub
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: ../../lib/libjsonrpccpp-common.so.1.4.1: undefined reference to `Json::Value::operator[](char const*)&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: ../../lib/libjsonrpccpp-common.so.1.4.1: undefined reference to `Json::Value::isMember(char const*) const&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: ../../lib/libjsonrpccpp-common.so.1.4.1: undefined reference to `Json::Value::operator[](std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt; const&amp;) const&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: ../../lib/libjsonrpccpp-common.so.1.4.1: undefined reference to `Json::Value::isMember(std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt; const&amp;) const&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: ../../lib/libjsonrpccpp-common.so.1.4.1: undefined reference to `Json::Value::operator[](std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt; const&amp;)&#x27;
collect2: error: ld returned 1 exit status
make[2]: *** [src/stubgenerator/CMakeFiles/jsonrpcstub.dir/build.make:105: bin/jsonrpcstub] Error 1
make[1]: *** [CMakeFiles/Makefile2:402: src/stubgenerator/CMakeFiles/jsonrpcstub.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- libjson-rpc-cpp

  :white_check_mark: 34 packages built:

- alive2
- ccache
- ccache.man
- ccacheStdenv
- ccacheWrapper
- collectd
- gawk-with-extensions
- gawkextlib.redis
- gvm-libs
- hiredis
- luanti
- luanti-server
- ntopng
- ollama-vulkan
- opensmtpd-table-redis
- openvas-scanner
- php82Extensions.relay
- php83Extensions.relay
- phpExtensions.relay (php84Extensions.relay)
- php85Extensions.relay
- postgresql14Packages.pg-gvm
- postgresql15Packages.pg-gvm
- postgresql16Packages.pg-gvm
- postgresqlPackages.pg-gvm (postgresql17Packages.pg-gvm)
- postgresql18Packages.pg-gvm
- redis-plus-plus
- rsyslog
- suricata
- syslogng
- syslogng.man
- unbound-full
- unbound-full.lib
- unbound-full.man
- webdis

---

Error logs: `aarch64-linux`

libjson-rpc-cpp
<pre>[ 38%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/client/pyclientstubgenerator.cpp.o
[ 39%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/codegenerator.cpp.o
[ 41%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/helper/cpphelper.cpp.o
[ 42%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/server/cppserverstubgenerator.cpp.o
[ 43%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/stubgenerator.cpp.o
[ 45%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/stubgeneratorfactory.cpp.o
[ 46%] Linking CXX shared library ../../lib/libjsonrpccpp-stub.so
[ 46%] Built target libjsonrpcstub
[ 46%] Built target manpage
[ 47%] Building CXX object src/stubgenerator/CMakeFiles/jsonrpcstub.dir/main.cpp.o
[ 49%] Linking CXX executable ../../bin/jsonrpcstub
/nix/store/lp42hn5ax7xf2j5vlyfggjrj9hdmddpi-binutils-2.46/bin/ld.bfd: ../../lib/libjsonrpccpp-common.so.1.4.1: undefined reference to `Json::Value::operator[](char const*)&#x27;
/nix/store/lp42hn5ax7xf2j5vlyfggjrj9hdmddpi-binutils-2.46/bin/ld.bfd: ../../lib/libjsonrpccpp-common.so.1.4.1: undefined reference to `Json::Value::isMember(char const*) const&#x27;
/nix/store/lp42hn5ax7xf2j5vlyfggjrj9hdmddpi-binutils-2.46/bin/ld.bfd: ../../lib/libjsonrpccpp-common.so.1.4.1: undefined reference to `Json::Value::operator[](std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt; const&amp;) const&#x27;
/nix/store/lp42hn5ax7xf2j5vlyfggjrj9hdmddpi-binutils-2.46/bin/ld.bfd: ../../lib/libjsonrpccpp-common.so.1.4.1: undefined reference to `Json::Value::isMember(std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt; const&amp;) const&#x27;
/nix/store/lp42hn5ax7xf2j5vlyfggjrj9hdmddpi-binutils-2.46/bin/ld.bfd: ../../lib/libjsonrpccpp-common.so.1.4.1: undefined reference to `Json::Value::operator[](std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt; const&amp;)&#x27;
collect2: error: ld returned 1 exit status
make[2]: *** [src/stubgenerator/CMakeFiles/jsonrpcstub.dir/build.make:105: bin/jsonrpcstub] Error 1
make[1]: *** [CMakeFiles/Makefile2:402: src/stubgenerator/CMakeFiles/jsonrpcstub.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- alive2
- ccache
- ccache.man
- ccacheStdenv
- ccacheWrapper
- gawk-with-extensions
- gawkextlib.redis
- hiredis
- luanti
- luanti-server
- redis-plus-plus
- webdis

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 16 packages built:

- alive2
- ccache
- ccache.man
- ccacheStdenv
- ccacheWrapper
- gawk-with-extensions
- gawkextlib.redis
- hiredis
- luanti
- luanti-server
- php82Extensions.relay
- php83Extensions.relay
- phpExtensions.relay (php84Extensions.relay)
- php85Extensions.relay
- redis-plus-plus
- webdis
