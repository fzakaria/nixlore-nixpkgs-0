From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_duckdb: init at 1.1.1
Date: Sat, 16 May 2026 07:48:21 +0000
Message-ID: <520706.r4303273527@nixpkgs.nixlore.dev>
In-Reply-To: <520706@nixpkgs.nixlore.dev>
References: <520706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520706#pullrequestreview-4303273527
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520706`
Commit: `064b5685a716fdb96e524286cda85d184ab5a830`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- postgresql14Packages.pg_duckdb
- postgresql15Packages.pg_duckdb
- postgresql16Packages.pg_duckdb
- postgresqlPackages.pg_duckdb (postgresql17Packages.pg_duckdb)
- postgresql18Packages.pg_duckdb

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- postgresql14Packages.pg_duckdb
- postgresql15Packages.pg_duckdb
- postgresql16Packages.pg_duckdb
- postgresqlPackages.pg_duckdb (postgresql17Packages.pg_duckdb)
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

Error logs: `x86_64-darwin`

postgresql14Packages.pg_duckdb
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/kp2wdj875lc66gwi0ncn180nf1ml34r2-source
source root is source
unpackPhase completed in 32 seconds
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
/nix/store/nvgn6v26gyn9nv7vcawg2w4drrr7pjx6-stdenv-darwin/setup: line 272: /tmp/duckdb-httpfs.cmake: Permission denied</pre>

postgresql15Packages.pg_duckdb
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/kp2wdj875lc66gwi0ncn180nf1ml34r2-source
source root is source
unpackPhase completed in 33 seconds
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
/nix/store/nvgn6v26gyn9nv7vcawg2w4drrr7pjx6-stdenv-darwin/setup: line 272: /tmp/duckdb-httpfs.cmake: Permission denied</pre>

---

Error logs: `aarch64-darwin`

postgresql14Packages.pg_duckdb
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/kp2wdj875lc66gwi0ncn180nf1ml34r2-source
source root is source
unpackPhase completed in 30 seconds
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
/nix/store/5qpb391n5rpgdi95j6sczjsplkkgw2v1-stdenv-darwin/setup: line 272: /tmp/duckdb-httpfs.cmake: Permission denied</pre>

postgresql15Packages.pg_duckdb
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
make: *** [/nix/store/s2ay0xw5kysfi2gnzyslnfrv5gzcvdg3-postgresql-15.18-dev/lib/pgxs/src/makefiles/../../src/Makefile.shlib:293: pg_duckdb.so] Error 1</pre>

postgresql16Packages.pg_duckdb
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/kp2wdj875lc66gwi0ncn180nf1ml34r2-source
source root is source
unpackPhase completed in 31 seconds
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
/nix/store/5qpb391n5rpgdi95j6sczjsplkkgw2v1-stdenv-darwin/setup: line 272: /tmp/duckdb-httpfs.cmake: Permission denied</pre>

postgresqlPackages.pg_duckdb
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/kp2wdj875lc66gwi0ncn180nf1ml34r2-source
source root is source
unpackPhase completed in 32 seconds
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
/nix/store/5qpb391n5rpgdi95j6sczjsplkkgw2v1-stdenv-darwin/setup: line 272: /tmp/duckdb-httpfs.cmake: Permission denied</pre>

postgresql18Packages.pg_duckdb
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/kp2wdj875lc66gwi0ncn180nf1ml34r2-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
/nix/store/5qpb391n5rpgdi95j6sczjsplkkgw2v1-stdenv-darwin/setup: line 272: /tmp/duckdb-httpfs.cmake: Permission denied</pre>
