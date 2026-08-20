From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: 0.15.0 -> 0.16.0; yt-dlp: 2026.07.04 -> 2026.08.19
Date: Thu, 20 Aug 2026 15:11:05 +0000
Message-ID: <554482.r4984308183@nixpkgs.nixlore.dev>
In-Reply-To: <554482@nixpkgs.nixlore.dev>
References: <554482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554482#pullrequestreview-4984308183
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: curl_cffi
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/kmq6qdcg0yq6r4awf02dgq003n42r6zk-python3-3.14.7/lib/python3.14/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 938, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 759, in exec_module
  File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
  File "/nix/store/g89xci6a7vxi7m4f2hdk2xkmbwganbjd-python3.14-curl-cffi-0.16.0/lib/python3.14/site-packages/curl_cffi/__init__.py", line 54, in <module>
    from .__version__ import __curl_version__, __description__, __title__, __version__  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/g89xci6a7vxi7m4f2hdk2xkmbwganbjd-python3.14-curl-cffi-0.16.0/lib/python3.14/site-packages/curl_cffi/__version__.py", line 15, in <module>
    __curl_version__ = _resolve_curl_version()
  File "/nix/store/g89xci6a7vxi7m4f2hdk2xkmbwganbjd-python3.14-curl-cffi-0.16.0/lib/python3.14/site-packages/curl_cffi/__version__.py", line 10, in _resolve_curl_version
    from ._wrapper import ffi, lib
ImportError: dlopen(/nix/store/g89xci6a7vxi7m4f2hdk2xkmbwganbjd-python3.14-curl-cffi-0.16.0/lib/python3.14/site-packages/curl_cffi/_wrapper.abi3.so, 0x0002): Library not loaded: @rpath/libcurl-impersonate.4.dylib
  Referenced from: <6A39FBF2-60BF-3A18-BE2F-A26BB2720AD3> /nix/store/g89xci6a7vxi7m4f2hdk2xkmbwganbjd-python3.14-curl-cffi-0.16.0/lib/python3.14/site-packages/curl_cffi/_wrapper.abi3.so
  Reason: no LC_RPATH's found
```
Build is failing for aarch64-darwin.
