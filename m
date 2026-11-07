From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastnumbers: 5.1.1 -> 5.2.0
Date: Sat, 07 Nov 2026 19:20:43 +0000
Message-ID: <584596.c6711901225@nixpkgs.nixlore.dev>
In-Reply-To: <584596@nixpkgs.nixlore.dev>
References: <584596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584596#issuecomment-6711901225
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584596`
Commit: `95dab46d1225774ade8971693722dee59780f5dd`

---
### `x86_64-linux`

  ❌ 16 packages failed to build:

- ceph (libceph, ceph-dev, ceph-client)
- python313Packages.fastapi-versionizer
- ceph-csi
- python313Packages.spsdk-pyocd
- python314Packages.fastapi-versionizer
- python314Packages.spsdk-pyocd
- sambaFull (samba4Full)
- python313Packages.paperwork-backend
- python314Packages.paperwork-backend
- python313Packages.paperwork-shell
- python313Packages.spsdk
- qemu_full
- python314Packages.paperwork-shell
- paperwork
- skytemple
- python314Packages.spsdk

  ✅ 94 packages built:

- cum
- mkslides
- octodns
- octodns-providers.bind
- multiqc
- octodns-providers.cloudflare
- octodns-providers.desec
- mokuro
- octodns-providers.ddns
- octodns-providers.gandi
- octodns-providers.hetzner
- octodns-providers.powerdns
- octodns-providers.transip
- pandoc-include
- i3-resurrect
- octodns-providers.ovh
- octodns-providers.porkbun
- pyocd
- comic-mandown
- python313Packages.apeye-core
- python313Packages.apeye
- python313Packages.coincidence
- python313Packages.beets-audible
- python313Packages.consolekit
- python313Packages.dict2css
- python313Packages.dist-meta
- python313Packages.dom-toml
- python313Packages.domdf-python-tools
- python313Packages.comicapi
- python313Packages.natsort
- python313Packages.enum-tools
- python313Packages.fastnumbers
- glasgow
- kcc
- python313Packages.pyproject-parser
- komikku
- python313Packages.anndata
- python313Packages.mandown
- python313Packages.seedir
- python313Packages.shippinglabel
- python313Packages.sdjson
- calibre-web
- python313Packages.scikit-bio
- python313Packages.sphinx-jinja2-compat
- python313Packages.whey
- python313Packages.whey-pth
- python313Packages.mkdocs-awesome-nav
- python313Packages.pyocd
- python314Packages.apeye-core
- python314Packages.apeye
- python314Packages.coincidence
- python314Packages.comicapi
- python314Packages.consolekit
- python314Packages.dict2css
- python314Packages.dist-meta
- python314Packages.dom-toml
- python314Packages.domdf-python-tools
- python314Packages.enum-tools
- python314Packages.fastnumbers
- python314Packages.mandown
- python314Packages.mkdocs-awesome-nav
- python314Packages.natsort
- python313Packages.sphinx-toolbox
- python313Packages.pyocd-pemicro
- python314Packages.anndata
- apache-airflow
- python314Packages.pyocd
- python314Packages.pyproject-parser
- python314Packages.pyocd-pemicro
- python313Packages.xml2rfc
- python314Packages.sdjson
- python314Packages.seedir
- python314Packages.shippinglabel
- python314Packages.sphinx-jinja2-compat
- python314Packages.sphinx-toolbox
- python314Packages.beets-audible
- python314Packages.whey
- python314Packages.whey-pth
- python314Packages.xml2rfc
- python314Packages.nikola
- render50
- python314Packages.scanpy
- python314Packages.scikit-bio
- sigal
- stig
- python313Packages.scanpy
- xml2rfc
- upsies
- tauon
- python313Packages.nikola
- python313Packages.gdsfactory
- streamcontroller
- rimsort
- playonlinux

---

Error logs: `x86_64-linux`

ceph
<pre>11719 | }
      | ^
/build/ceph-20.2.4.tar.gz-patched/src/rgw/driver/rados/rgw_sal_rados.cc:5639:1: fatal error: error writing to /build/ccykzOON.s: No space left on device
 5639 | }
      | ^
compilation terminated.
compilation terminated.
In file included from /nix/store/1jgdiylkc7xvxgd6xqjwip25l15iyrm9-boost-1.87.0-dev/include/boost/asio/ip/basic_resolver.hpp:32,
                 from /nix/store/1jgdiylkc7xvxgd6xqjwip25l15iyrm9-boost-1.87.0-dev/include/boost/asio/ip/tcp.hpp:25,
                 from /nix/store/1jgdiylkc7xvxgd6xqjwip25l15iyrm9-boost-1.87.0-dev/include/boost/redis/logger.hpp:11,
                 from /nix/store/1jgdiylkc7xvxgd6xqjwip25l15iyrm9-boost-1.87.0-dev/include/boost/redis/impl/logger.ipp:7,
                 from /nix/store/1jgdiylkc7xvxgd6xqjwip25l15iyrm9-boost-1.87.0-dev/include/boost/redis/src.hpp:8:
/nix/store/1jgdiylkc7xvxgd6xqjwip25l15iyrm9-boost-1.87.0-dev/include/boost/asio/ip/basic_resolver_results.hpp: In static member function &#x27;static boost::asio::ip::basic_resolver_results&lt;InternetProtocol&gt; boost::asio::ip::basic_resolver_results&lt;InternetProtocol&gt;::create(boost::asio::detail::addrinfo_type*, const std::string&amp;, const std::string&amp;) [with InternetProtocol = boost::asio::ip::tcp]&#x27;:
/nix/store/1jgdiylkc7xvxgd6xqjwip25l15iyrm9-boost-1.87.0-dev/include/boost/asio/ip/basic_resolver_results.hpp:137:45: note: &#x27;endpoint&#x27; declared here
  137 |         typename InternetProtocol::endpoint endpoint;
      |                                             ^~~~~~~~
make[2]: *** [src/rgw/CMakeFiles/rgw_common.dir/build.make:2282: src/rgw/CMakeFiles/rgw_common.dir/driver/rados/rgw_rados.cc.o] Error 1
make[2]: *** [src/rgw/CMakeFiles/rgw_common.dir/build.make:2366: src/rgw/CMakeFiles/rgw_common.dir/driver/rados/rgw_sal_rados.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:10889: src/rgw/CMakeFiles/rgw_common.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

python313Packages.fastapi-versionizer
<pre>    versions = Versionizer(
fastapi_versionizer/versionizer.py:105: in __init__
    self._strip_routes()
fastapi_versionizer/versionizer.py:366: in _strip_routes
    getattr(route, &#x27;path&#x27;) in paths_to_keep
    ^^^^^^^^^^^^^^^^^^^^^^
E   AttributeError: &#x27;_IncludedRouter&#x27; object has no attribute &#x27;path&#x27;
=============================== warnings summary ===============================
../../nix/store/x5zai8w0rc00nqpl239180yifj71spxy-python3.13-fastapi-0.141.1/lib/python3.13/site-packages/fastapi/testclient.py:1
  /nix/store/x5zai8w0rc00nqpl239180yifj71spxy-python3.13-fastapi-0.141.1/lib/python3.13/site-packages/fastapi/testclient.py:1: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
    from starlette.testclient import TestClient as TestClient  # noqa

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_oauth.py - AttributeError: &#x27;_IncludedRouter&#x27; object has no attribute &#x27;path&#x27;
ERROR tests/test_websocket.py - AttributeError: &#x27;_IncludedRouter&#x27; object has no attribute &#x27;path&#x27;
ERROR tests/test_with_lifespan.py - AttributeError: &#x27;_IncludedRouter&#x27; object has no attribute &#x27;path&#x27;
ERROR tests/test_with_tags.py - AttributeError: &#x27;_IncludedRouter&#x27; object has no attribute &#x27;path&#x27;
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 4 errors in 0.72s =========================</pre>

python313Packages.spsdk-pyocd
<pre>adding &#x27;spsdk_pyocd/__pyinstaller/hook-spsdk_pyocd.py&#x27;
adding &#x27;spsdk_pyocd-0.3.10.dist-info/licenses/LICENSE&#x27;
adding &#x27;spsdk_pyocd-0.3.10.dist-info/METADATA&#x27;
adding &#x27;spsdk_pyocd-0.3.10.dist-info/WHEEL&#x27;
adding &#x27;spsdk_pyocd-0.3.10.dist-info/entry_points.txt&#x27;
adding &#x27;spsdk_pyocd-0.3.10.dist-info/top_level.txt&#x27;
adding &#x27;spsdk_pyocd-0.3.10.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built spsdk_pyocd-0.3.10-py3-none-any.whl
Finished creating a wheel...
/build/spsdk_pyocd-0.3.10/dist /build/spsdk_pyocd-0.3.10
Unpacking to: unpacked/spsdk_pyocd-0.3.10...OK
Repacking wheel as ./spsdk_pyocd-0.3.10-py3-none-any.whl...OK
/build/spsdk_pyocd-0.3.10
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spsdk_pyocd-0.3.10-py3-none-any.whl
  - spsdk not installed</pre>

python314Packages.fastapi-versionizer
<pre>    versions = Versionizer(
fastapi_versionizer/versionizer.py:105: in __init__
    self._strip_routes()
fastapi_versionizer/versionizer.py:366: in _strip_routes
    getattr(route, &#x27;path&#x27;) in paths_to_keep
    ^^^^^^^^^^^^^^^^^^^^^^
E   AttributeError: &#x27;_IncludedRouter&#x27; object has no attribute &#x27;path&#x27;
=============================== warnings summary ===============================
../../nix/store/20cvkczcm8bjr7pkhiflahqwvxz0jfj2-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/testclient.py:1
  /nix/store/20cvkczcm8bjr7pkhiflahqwvxz0jfj2-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/testclient.py:1: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
    from starlette.testclient import TestClient as TestClient  # noqa

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_oauth.py - AttributeError: &#x27;_IncludedRouter&#x27; object has no attribute &#x27;path&#x27;
ERROR tests/test_websocket.py - AttributeError: &#x27;_IncludedRouter&#x27; object has no attribute &#x27;path&#x27;
ERROR tests/test_with_lifespan.py - AttributeError: &#x27;_IncludedRouter&#x27; object has no attribute &#x27;path&#x27;
ERROR tests/test_with_tags.py - AttributeError: &#x27;_IncludedRouter&#x27; object has no attribute &#x27;path&#x27;
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 4 errors in 0.77s =========================</pre>
