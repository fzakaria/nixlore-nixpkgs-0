From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] civetweb: 1.15 -> 1.16, apply patch for CVE-2025-55763
Date: Wed, 08 Oct 2025 01:16:32 +0000
Message-ID: <449178.c3379239905@nixpkgs.nixlore.dev>
In-Reply-To: <449178@nixpkgs.nixlore.dev>
References: <449178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449178#issuecomment-3379239905
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449178`
Commit: [`0e976d12b6751929b04a971d932d77047baf2115`](https://github.com/NixOS/nixpkgs/commit/0e976d12b6751929b04a971d932d77047baf2115) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e976d12b6751929b04a971d932d77047baf2115..pull/449178/head))
Merge: [`be3ddb6be230ac31a7aafcc4e450e147b4311e91`](https://github.com/NixOS/nixpkgs/commit/be3ddb6be230ac31a7aafcc4e450e147b4311e91)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/18329632849

---
### `x86_64-linux`

  :x: 1 package failed to build:

- proxysql

  :white_check_mark: 18 packages built:

- civetweb
- civetweb.dev
- hydra
- hydra.doc
- luanti
- luanti-server
- opentelemetry-cpp
- opentelemetry-cpp.dev
- orthanc
- orthanc-framework
- orthanc-plugin-dicomweb
- orthanc.dev
- orthanc.doc
- prometheus-cpp
- prometheus-cpp.dev
- saunafs
- saunafs.dev
- saunafs.man

---

Error logs: `x86_64-linux`

proxysql
<pre>  CC       libcurl_la-uint-table.lo
  CC       libcurl_la-url.lo
  CC       libcurl_la-urlapi.lo
  CC       libcurl_la-version.lo
  CC       libcurl_la-ws.lo
ws.c: In function &#x27;ws_enc_write_head&#x27;:
ws.c:836:3: error: &#x27;result&#x27; undeclared (first use in this function)
  836 |   result = Curl_rand(data, (unsigned char *)&amp;enc-&gt;mask, sizeof(enc-&gt;mask));
      |   ^~~~~~
ws.c:836:3: note: each undeclared identifier is reported only once for each function it appears in
make[4]: *** [Makefile:3308: libcurl_la-ws.lo] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: Leaving directory &#x27;/build/source/deps/curl/curl/lib&#x27;
make[3]: *** [Makefile:1671: all] Error 2
make[3]: Leaving directory &#x27;/build/source/deps/curl/curl/lib&#x27;
make[2]: *** [Makefile:627: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/source/deps/curl/curl&#x27;
make[1]: *** [Makefile:115: curl/curl/lib/.libs/libcurl.a] Error 2
make[1]: Leaving directory &#x27;/build/source/deps&#x27;
make: *** [Makefile:261: build_deps_default] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- proxysql

  :white_check_mark: 18 packages built:

- civetweb
- civetweb.dev
- hydra
- hydra.doc
- luanti
- luanti-server
- opentelemetry-cpp
- opentelemetry-cpp.dev
- orthanc
- orthanc-framework
- orthanc-plugin-dicomweb
- orthanc.dev
- orthanc.doc
- prometheus-cpp
- prometheus-cpp.dev
- saunafs
- saunafs.dev
- saunafs.man

---

Error logs: `aarch64-linux`

proxysql
<pre>  CC       libcurl_la-uint-table.lo
  CC       libcurl_la-url.lo
  CC       libcurl_la-urlapi.lo
  CC       libcurl_la-version.lo
  CC       libcurl_la-ws.lo
ws.c: In function &#x27;ws_enc_write_head&#x27;:
ws.c:836:3: error: &#x27;result&#x27; undeclared (first use in this function)
  836 |   result = Curl_rand(data, (unsigned char *)&amp;enc-&gt;mask, sizeof(enc-&gt;mask));
      |   ^~~~~~
ws.c:836:3: note: each undeclared identifier is reported only once for each function it appears in
make[4]: *** [Makefile:3308: libcurl_la-ws.lo] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: Leaving directory &#x27;/build/source/deps/curl/curl/lib&#x27;
make[3]: *** [Makefile:1671: all] Error 2
make[3]: Leaving directory &#x27;/build/source/deps/curl/curl/lib&#x27;
make[2]: *** [Makefile:627: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/source/deps/curl/curl&#x27;
make[1]: *** [Makefile:115: curl/curl/lib/.libs/libcurl.a] Error 2
make[1]: Leaving directory &#x27;/build/source/deps&#x27;
make: *** [Makefile:261: build_deps_default] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- civetweb
- civetweb.dev
- luanti
- luanti-server
- prometheus-cpp
- prometheus-cpp.dev

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- civetweb
- civetweb.dev
- luanti
- luanti-server
- prometheus-cpp
- prometheus-cpp.dev
