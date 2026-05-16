From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_duckdb: init at 1.1.1
Date: Sat, 16 May 2026 18:16:33 +0000
Message-ID: <520706.c4467722481@nixpkgs.nixlore.dev>
In-Reply-To: <520706@nixpkgs.nixlore.dev>
References: <520706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520706#issuecomment-4467722481
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520706`
Commit: `bfbe1f39f07eed48b8fb443d2f60cafb41395646`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- postgresql14Packages.pg_duckdb
- postgresql15Packages.pg_duckdb
- postgresql16Packages.pg_duckdb
- postgresqlPackages.pg_duckdb (postgresql17Packages.pg_duckdb)

  :white_check_mark: 1 package built:

- postgresql18Packages.pg_duckdb

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- postgresql14Packages.pg_duckdb
- postgresql15Packages.pg_duckdb
- postgresql16Packages.pg_duckdb
- postgresqlPackages.pg_duckdb (postgresql17Packages.pg_duckdb)

  :white_check_mark: 1 package built:

- postgresql18Packages.pg_duckdb

---
### `x86_64-darwin`

  :x: 5 packages failed to build:

- postgresql14Packages.pg_duckdb
- postgresql15Packages.pg_duckdb
- postgresql16Packages.pg_duckdb
- postgresqlPackages.pg_duckdb (postgresql17Packages.pg_duckdb)
- postgresql18Packages.pg_duckdb

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- postgresql14Packages.pg_duckdb
- postgresql15Packages.pg_duckdb
- postgresql16Packages.pg_duckdb
- postgresqlPackages.pg_duckdb (postgresql17Packages.pg_duckdb)
- postgresql18Packages.pg_duckdb

---

Error logs: `x86_64-linux`

postgresql14Packages.pg_duckdb
<pre>CMake Warning at CMakeLists.txt:1341 (message):
  Extension &#x27;httpfs&#x27; has a vcpkg.json, but build was not run with VCPKG.  If
  build fails, check out VCPKG build instructions in
  &#x27;duckdb/extension/README.md&#x27; or try manually installing the dependencies in
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/vcpkg.json

-- Found OpenSSL: /nix/store/wbyqkb1vpm41s4jb8pv0i9h4jv08xdrv-openssl-3.6.1/lib/libcrypto.so (found version &quot;3.6.1&quot;)
CMake Error at /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find CURL (missing: CURL_LIBRARY CURL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FindCURL.cmake:284 (find_package_handle_standard_args)
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/CMakeLists.txt:18 (find_package)

-- Configuring incomplete, errors occurred!
make[1]: *** [Makefile:340: release] Error 1
make[1]: Leaving directory &#x27;/build/source/third_party/duckdb&#x27;
make: *** [Makefile:130: third_party/duckdb/build/release/libduckdb_bundle.a] Error 2</pre>

---

Error logs: `aarch64-linux`

postgresql14Packages.pg_duckdb
<pre>CMake Warning at CMakeLists.txt:1341 (message):
  Extension &#x27;httpfs&#x27; has a vcpkg.json, but build was not run with VCPKG.  If
  build fails, check out VCPKG build instructions in
  &#x27;duckdb/extension/README.md&#x27; or try manually installing the dependencies in
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/vcpkg.json

-- Found OpenSSL: /nix/store/kwclb3j7xwxl2fm8f2x9xxr32qn0f5jq-openssl-3.6.1/lib/libcrypto.so (found version &quot;3.6.1&quot;)
CMake Error at /nix/store/726yh2ybv8zsap087dkknrznqynhcv99-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find CURL (missing: CURL_LIBRARY CURL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/726yh2ybv8zsap087dkknrznqynhcv99-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/726yh2ybv8zsap087dkknrznqynhcv99-cmake-4.1.2/share/cmake-4.1/Modules/FindCURL.cmake:284 (find_package_handle_standard_args)
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/CMakeLists.txt:18 (find_package)

-- Configuring incomplete, errors occurred!
make[1]: *** [Makefile:340: release] Error 1
make[1]: Leaving directory &#x27;/build/source/third_party/duckdb&#x27;
make: *** [Makefile:130: third_party/duckdb/build/release/libduckdb_bundle.a] Error 2</pre>

---

Error logs: `x86_64-darwin`

postgresql14Packages.pg_duckdb
<pre>CMake Warning at CMakeLists.txt:1341 (message):
  Extension &#x27;httpfs&#x27; has a vcpkg.json, but build was not run with VCPKG.  If
  build fails, check out VCPKG build instructions in
  &#x27;duckdb/extension/README.md&#x27; or try manually installing the dependencies in
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/vcpkg.json

-- Found OpenSSL: /nix/store/9f336l78npy4ipqkyw4wfc3h158mxmzl-openssl-3.6.1/lib/libcrypto.dylib (found version &quot;3.6.1&quot;)
CMake Error at /nix/store/xk7jw17nw5yfwwzr1r777p44sxgdrkhk-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find CURL (missing: CURL_LIBRARY CURL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/xk7jw17nw5yfwwzr1r777p44sxgdrkhk-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/xk7jw17nw5yfwwzr1r777p44sxgdrkhk-cmake-4.1.2/share/cmake-4.1/Modules/FindCURL.cmake:284 (find_package_handle_standard_args)
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/CMakeLists.txt:18 (find_package)

-- Configuring incomplete, errors occurred!
make[1]: *** [Makefile:340: release] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-74032-3052407089/source/third_party/duckdb&#x27;
make: *** [Makefile:130: third_party/duckdb/build/release/libduckdb_bundle.a] Error 2</pre>

postgresql15Packages.pg_duckdb
<pre>CMake Warning at CMakeLists.txt:1341 (message):
  Extension &#x27;httpfs&#x27; has a vcpkg.json, but build was not run with VCPKG.  If
  build fails, check out VCPKG build instructions in
  &#x27;duckdb/extension/README.md&#x27; or try manually installing the dependencies in
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/vcpkg.json

-- Found OpenSSL: /nix/store/9f336l78npy4ipqkyw4wfc3h158mxmzl-openssl-3.6.1/lib/libcrypto.dylib (found version &quot;3.6.1&quot;)
CMake Error at /nix/store/xk7jw17nw5yfwwzr1r777p44sxgdrkhk-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find CURL (missing: CURL_LIBRARY CURL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/xk7jw17nw5yfwwzr1r777p44sxgdrkhk-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/xk7jw17nw5yfwwzr1r777p44sxgdrkhk-cmake-4.1.2/share/cmake-4.1/Modules/FindCURL.cmake:284 (find_package_handle_standard_args)
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/CMakeLists.txt:18 (find_package)

-- Configuring incomplete, errors occurred!
make[1]: *** [Makefile:340: release] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-74024-2383899906/source/third_party/duckdb&#x27;
make: *** [Makefile:130: third_party/duckdb/build/release/libduckdb_bundle.a] Error 2</pre>

postgresql16Packages.pg_duckdb
<pre>CMake Warning at CMakeLists.txt:1341 (message):
  Extension &#x27;httpfs&#x27; has a vcpkg.json, but build was not run with VCPKG.  If
  build fails, check out VCPKG build instructions in
  &#x27;duckdb/extension/README.md&#x27; or try manually installing the dependencies in
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/vcpkg.json

-- Found OpenSSL: /nix/store/9f336l78npy4ipqkyw4wfc3h158mxmzl-openssl-3.6.1/lib/libcrypto.dylib (found version &quot;3.6.1&quot;)
CMake Error at /nix/store/xk7jw17nw5yfwwzr1r777p44sxgdrkhk-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find CURL (missing: CURL_LIBRARY CURL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/xk7jw17nw5yfwwzr1r777p44sxgdrkhk-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/xk7jw17nw5yfwwzr1r777p44sxgdrkhk-cmake-4.1.2/share/cmake-4.1/Modules/FindCURL.cmake:284 (find_package_handle_standard_args)
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/CMakeLists.txt:18 (find_package)

-- Configuring incomplete, errors occurred!
make[1]: *** [Makefile:340: release] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-74081-2104896505/source/third_party/duckdb&#x27;
make: *** [Makefile:130: third_party/duckdb/build/release/libduckdb_bundle.a] Error 2</pre>

postgresqlPackages.pg_duckdb
<pre>CMake Warning at CMakeLists.txt:1341 (message):
  Extension &#x27;httpfs&#x27; has a vcpkg.json, but build was not run with VCPKG.  If
  build fails, check out VCPKG build instructions in
  &#x27;duckdb/extension/README.md&#x27; or try manually installing the dependencies in
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/vcpkg.json

-- Found OpenSSL: /nix/store/9f336l78npy4ipqkyw4wfc3h158mxmzl-openssl-3.6.1/lib/libcrypto.dylib (found version &quot;3.6.1&quot;)
CMake Error at /nix/store/xk7jw17nw5yfwwzr1r777p44sxgdrkhk-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find CURL (missing: CURL_LIBRARY CURL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/xk7jw17nw5yfwwzr1r777p44sxgdrkhk-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/xk7jw17nw5yfwwzr1r777p44sxgdrkhk-cmake-4.1.2/share/cmake-4.1/Modules/FindCURL.cmake:284 (find_package_handle_standard_args)
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/CMakeLists.txt:18 (find_package)

-- Configuring incomplete, errors occurred!
make[1]: *** [Makefile:340: release] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-74079-3445077682/source/third_party/duckdb&#x27;
make: *** [Makefile:130: third_party/duckdb/build/release/libduckdb_bundle.a] Error 2</pre>

postgresql18Packages.pg_duckdb
<pre>      duckdb_httplib_openssl::SSLClient::~SSLClient() in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
      duckdb_httplib_openssl::SSLClient::shutdown_ssl(duckdb_httplib_openssl::ClientImpl::Socket&amp;, bool) in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
      ssl_st* duckdb_httplib_openssl::detail::ssl_new&lt;duckdb_httplib_openssl::SSLClient::initialize_ssl(duckdb_httplib_openssl::ClientImpl::Socket&amp;, duckdb_httplib_openssl::Error&amp;)::&#x27;lambda&#x27;(ssl_st*), duckdb_httplib_openssl::SSLClient::initialize_ssl(duckdb_httplib_openssl::ClientImpl::Socket&amp;, duckdb_httplib_openssl::Error&amp;)::&#x27;lambda0&#x27;(ssl_st*)&gt;(int, ssl_ctx_st*, std::__1::mutex&amp;, duckdb_httplib_openssl::SSLClient::initialize_ssl(duckdb_httplib_openssl::ClientImpl::Socket&amp;, duckdb_httplib_openssl::Error&amp;)::&#x27;lambda&#x27;(ssl_st*), duckdb_httplib_openssl::SSLClient::initialize_ssl(duckdb_httplib_openssl::ClientImpl::Socket&amp;, duckdb_httplib_openssl::Error&amp;)::&#x27;lambda0&#x27;(ssl_st*)) in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
  &quot;_SSL_write&quot;, referenced from:
      duckdb_httplib_openssl::detail::SSLSocketStream::write(char const*, unsigned long) in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
  &quot;_TLS_client_method&quot;, referenced from:
      duckdb_httplib_openssl::SSLClient::SSLClient(std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;, int, std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;, std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;) in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
  &quot;_X509_NAME_get_text_by_NID&quot;, referenced from:
      duckdb_httplib_openssl::SSLClient::initialize_ssl(duckdb_httplib_openssl::ClientImpl::Socket&amp;, duckdb_httplib_openssl::Error&amp;)::&#x27;lambda&#x27;(ssl_st*)::operator()(ssl_st*) const in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
  &quot;_X509_STORE_free&quot;, referenced from:
      duckdb_httplib_openssl::ClientImpl::redirect(duckdb_httplib_openssl::Request&amp;, duckdb_httplib_openssl::Response&amp;, duckdb_httplib_openssl::Error&amp;) in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
  &quot;_X509_free&quot;, referenced from:
      duckdb_httplib_openssl::SSLClient::initialize_ssl(duckdb_httplib_openssl::ClientImpl::Socket&amp;, duckdb_httplib_openssl::Error&amp;)::&#x27;lambda&#x27;(ssl_st*)::operator()(ssl_st*) const in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
  &quot;_X509_get_ext_d2i&quot;, referenced from:
      duckdb_httplib_openssl::SSLClient::verify_host_with_subject_alt_name(x509_st*) const in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
  &quot;_X509_get_subject_name&quot;, referenced from:
      duckdb_httplib_openssl::SSLClient::initialize_ssl(duckdb_httplib_openssl::ClientImpl::Socket&amp;, duckdb_httplib_openssl::Error&amp;)::&#x27;lambda&#x27;(ssl_st*)::operator()(ssl_st*) const in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [/nix/store/hl7fy2fw7bbsw8rrxp612n0xcinqcipi-postgresql-18.4-dev/lib/pgxs/src/makefiles/../../src/Makefile.shlib:261: pg_duckdb.dylib] Error 1</pre>

---

Error logs: `aarch64-darwin`

postgresql14Packages.pg_duckdb
<pre>CMake Warning at CMakeLists.txt:1341 (message):
  Extension &#x27;httpfs&#x27; has a vcpkg.json, but build was not run with VCPKG.  If
  build fails, check out VCPKG build instructions in
  &#x27;duckdb/extension/README.md&#x27; or try manually installing the dependencies in
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/vcpkg.json

-- Found OpenSSL: /nix/store/ykkcc3jfp3hhxgvvgji9bkrl174ynldj-openssl-3.6.1/lib/libcrypto.dylib (found version &quot;3.6.1&quot;)
CMake Error at /nix/store/gsslmqvsx6ad8ba1b44a1qy2as37fwcn-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find CURL (missing: CURL_LIBRARY CURL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/gsslmqvsx6ad8ba1b44a1qy2as37fwcn-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/gsslmqvsx6ad8ba1b44a1qy2as37fwcn-cmake-4.1.2/share/cmake-4.1/Modules/FindCURL.cmake:284 (find_package_handle_standard_args)
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/CMakeLists.txt:18 (find_package)

-- Configuring incomplete, errors occurred!
make[1]: *** [Makefile:340: release] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-74025-1254168898/source/third_party/duckdb&#x27;
make: *** [Makefile:130: third_party/duckdb/build/release/libduckdb_bundle.a] Error 2</pre>

postgresql15Packages.pg_duckdb
<pre>CMake Warning at CMakeLists.txt:1341 (message):
  Extension &#x27;httpfs&#x27; has a vcpkg.json, but build was not run with VCPKG.  If
  build fails, check out VCPKG build instructions in
  &#x27;duckdb/extension/README.md&#x27; or try manually installing the dependencies in
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/vcpkg.json

-- Found OpenSSL: /nix/store/ykkcc3jfp3hhxgvvgji9bkrl174ynldj-openssl-3.6.1/lib/libcrypto.dylib (found version &quot;3.6.1&quot;)
CMake Error at /nix/store/gsslmqvsx6ad8ba1b44a1qy2as37fwcn-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find CURL (missing: CURL_LIBRARY CURL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/gsslmqvsx6ad8ba1b44a1qy2as37fwcn-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/gsslmqvsx6ad8ba1b44a1qy2as37fwcn-cmake-4.1.2/share/cmake-4.1/Modules/FindCURL.cmake:284 (find_package_handle_standard_args)
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/CMakeLists.txt:18 (find_package)

-- Configuring incomplete, errors occurred!
make[1]: *** [Makefile:340: release] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-73994-196555237/source/third_party/duckdb&#x27;
make: *** [Makefile:130: third_party/duckdb/build/release/libduckdb_bundle.a] Error 2</pre>

postgresql16Packages.pg_duckdb
<pre>CMake Warning at CMakeLists.txt:1341 (message):
  Extension &#x27;httpfs&#x27; has a vcpkg.json, but build was not run with VCPKG.  If
  build fails, check out VCPKG build instructions in
  &#x27;duckdb/extension/README.md&#x27; or try manually installing the dependencies in
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/vcpkg.json

-- Found OpenSSL: /nix/store/ykkcc3jfp3hhxgvvgji9bkrl174ynldj-openssl-3.6.1/lib/libcrypto.dylib (found version &quot;3.6.1&quot;)
CMake Error at /nix/store/gsslmqvsx6ad8ba1b44a1qy2as37fwcn-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find CURL (missing: CURL_LIBRARY CURL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/gsslmqvsx6ad8ba1b44a1qy2as37fwcn-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/gsslmqvsx6ad8ba1b44a1qy2as37fwcn-cmake-4.1.2/share/cmake-4.1/Modules/FindCURL.cmake:284 (find_package_handle_standard_args)
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/CMakeLists.txt:18 (find_package)

-- Configuring incomplete, errors occurred!
make[1]: *** [Makefile:340: release] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-73991-2517175538/source/third_party/duckdb&#x27;
make: *** [Makefile:130: third_party/duckdb/build/release/libduckdb_bundle.a] Error 2</pre>

postgresqlPackages.pg_duckdb
<pre>CMake Warning at CMakeLists.txt:1341 (message):
  Extension &#x27;httpfs&#x27; has a vcpkg.json, but build was not run with VCPKG.  If
  build fails, check out VCPKG build instructions in
  &#x27;duckdb/extension/README.md&#x27; or try manually installing the dependencies in
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/vcpkg.json

-- Found OpenSSL: /nix/store/ykkcc3jfp3hhxgvvgji9bkrl174ynldj-openssl-3.6.1/lib/libcrypto.dylib (found version &quot;3.6.1&quot;)
CMake Error at /nix/store/gsslmqvsx6ad8ba1b44a1qy2as37fwcn-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find CURL (missing: CURL_LIBRARY CURL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/gsslmqvsx6ad8ba1b44a1qy2as37fwcn-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/gsslmqvsx6ad8ba1b44a1qy2as37fwcn-cmake-4.1.2/share/cmake-4.1/Modules/FindCURL.cmake:284 (find_package_handle_standard_args)
  /nix/store/cw3n2lwzjfhnpr70gh6qjvf9l50dym6k-source/CMakeLists.txt:18 (find_package)

-- Configuring incomplete, errors occurred!
make[1]: *** [Makefile:340: release] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-73993-86551220/source/third_party/duckdb&#x27;
make: *** [Makefile:130: third_party/duckdb/build/release/libduckdb_bundle.a] Error 2</pre>

postgresql18Packages.pg_duckdb
<pre>      duckdb_httplib_openssl::SSLClient::shutdown_ssl(duckdb_httplib_openssl::ClientImpl::Socket&amp;, bool) in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
      duckdb_httplib_openssl::SSLClient::~SSLClient() in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
      ssl_st* duckdb_httplib_openssl::detail::ssl_new&lt;duckdb_httplib_openssl::SSLClient::initialize_ssl(duckdb_httplib_openssl::ClientImpl::Socket&amp;, duckdb_httplib_openssl::Error&amp;)::&#x27;lambda&#x27;(ssl_st*), duckdb_httplib_openssl::SSLClient::initialize_ssl(duckdb_httplib_openssl::ClientImpl::Socket&amp;, duckdb_httplib_openssl::Error&amp;)::&#x27;lambda0&#x27;(ssl_st*)&gt;(int, ssl_ctx_st*, std::__1::mutex&amp;, duckdb_httplib_openssl::SSLClient::initialize_ssl(duckdb_httplib_openssl::ClientImpl::Socket&amp;, duckdb_httplib_openssl::Error&amp;)::&#x27;lambda&#x27;(ssl_st*), duckdb_httplib_openssl::SSLClient::initialize_ssl(duckdb_httplib_openssl::ClientImpl::Socket&amp;, duckdb_httplib_openssl::Error&amp;)::&#x27;lambda0&#x27;(ssl_st*)) in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
  &quot;_SSL_write&quot;, referenced from:
      duckdb_httplib_openssl::detail::SSLSocketStream::write(char const*, unsigned long) in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
  &quot;_TLS_client_method&quot;, referenced from:
      duckdb_httplib_openssl::SSLClient::SSLClient(std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;, int, std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;, std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;) in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
  &quot;_X509_NAME_get_text_by_NID&quot;, referenced from:
      duckdb_httplib_openssl::SSLClient::initialize_ssl(duckdb_httplib_openssl::ClientImpl::Socket&amp;, duckdb_httplib_openssl::Error&amp;)::&#x27;lambda&#x27;(ssl_st*)::operator()(ssl_st*) const in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
  &quot;_X509_STORE_free&quot;, referenced from:
      duckdb_httplib_openssl::ClientImpl::redirect(duckdb_httplib_openssl::Request&amp;, duckdb_httplib_openssl::Response&amp;, duckdb_httplib_openssl::Error&amp;) in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
  &quot;_X509_free&quot;, referenced from:
      duckdb_httplib_openssl::SSLClient::initialize_ssl(duckdb_httplib_openssl::ClientImpl::Socket&amp;, duckdb_httplib_openssl::Error&amp;)::&#x27;lambda&#x27;(ssl_st*)::operator()(ssl_st*) const in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
  &quot;_X509_get_ext_d2i&quot;, referenced from:
      duckdb_httplib_openssl::SSLClient::verify_host_with_subject_alt_name(x509_st*) const in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
  &quot;_X509_get_subject_name&quot;, referenced from:
      duckdb_httplib_openssl::SSLClient::initialize_ssl(duckdb_httplib_openssl::ClientImpl::Socket&amp;, duckdb_httplib_openssl::Error&amp;)::&#x27;lambda&#x27;(ssl_st*)::operator()(ssl_st*) const in libduckdb_bundle.a(httpfs_httplib_client.cpp.o)
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [/nix/store/7ax1d7fbz7g5vprw3457mxsg79dy0aiz-postgresql-18.4-dev/lib/pgxs/src/makefiles/../../src/Makefile.shlib:261: pg_duckdb.dylib] Error 1</pre>
