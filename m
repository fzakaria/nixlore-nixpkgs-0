From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vectorscan: 5.4.12 -> 5.4.13, cleanup
Date: Sat, 17 Oct 2026 16:32:48 +0000
Message-ID: <562009.c6236710681@nixpkgs.nixlore.dev>
In-Reply-To: <562009@nixpkgs.nixlore.dev>
References: <562009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562009#issuecomment-6236710681
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562009`
Commit: `31ee073301c610b88a36791dcb3bd705b617e474`

---

### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- solanum

  ✅ 5 packages built:

- noseyparker
- python314Packages.pyperscan
- vectorscan
- python313Packages.pyperscan
- unblob

### `x86_64-linux`

  ❌ 1 package failed to build:

- rimsort

  ✅ 11 packages built:

- noseyparker
- python313Packages.pyperscan
- python314Packages.pyperscan
- rspamd
- secretscanner
- solanum
- rspamd-trainer
- todds
- suricata
- vectorscan
- unblob

---

rimsort
<pre>  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xca [0x7ffff79106ba]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x4dfd [0x7ffff7ac7abd]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x2d4a54 [0x7ffff7ad4a54]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x117098 [0x7ffff7917098]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x112541 [0x7ffff7912541]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x5a2a [0x7ffff7ac86ea]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x2d4a54 [0x7ffff7ad4a54]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x110b62 [0x7ffff7910b62]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x1fb7c1 [0x7ffff79fb7c1]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xca [0x7ffff79106ba]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x668c [0x7ffff7ac934c]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x2d4a54 [0x7ffff7ad4a54]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x110b62 [0x7ffff7910b62]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x1fb7c1 [0x7ffff79fb7c1]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x1123cd [0x7ffff79123cd]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x5a2a [0x7ffff7ac86ea]
  &lt;truncated rest of calls&gt;

Extension modules: shiboken6.Shiboken, PySide6.QtCore, PySide6.QtGui, PySide6.QtWidgets, PySide6.QtTest, msgspec._core, lxml._elementpath, lxml.etree, lxml.objectify, _brotli, icu._icu_, fastnumbers.fastnumbers, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, sqlalchemy.cyextension.collections, sqlalchemy.cyextension.immutabledict, sqlalchemy.cyextension.processors, sqlalchemy.cyextension.resultproxy, sqlalchemy.cyextension.util, greenlet._greenlet, pygit2._pygit2, _cffi_backend, zstandard.backend_c, psutil._psutil_linux, rapidfuzz._feature_detector_cpp, rapidfuzz.distance._initialize_cpp, rapidfuzz.distance.metrics_cpp_avx2, rapidfuzz.fuzz_cpp_avx2, rapidfuzz.process_cpp_impl, rapidfuzz.utils_cpp, PySide6.QtWebChannel, PySide6.QtNetwork, PySide6.QtPrintSupport, PySide6.QtWebEngineCore, PySide6.QtWebEngineWidgets, multidict._multidict, yarl._quoting_c, propcache._helpers_c, aiohttp._http_writer, aiohttp._http_parser, aiohttp._websocket.mask, aiohttp._websocket.reader_c, frozenlist._frozenlist (total: 43)
/nix/store/j5wkxxf93gxc00mc9zl832sb6w0digjz-pytest-check-hook/nix-support/setup-hook: line 23:  1016 Segmentation fault         (core dumped) /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
