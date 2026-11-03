From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Tue, 03 Nov 2026 01:05:56 +0000
Message-ID: <567684.c6592638705@nixpkgs.nixlore.dev>
In-Reply-To: <567684@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#issuecomment-6592638705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2026-11-03T00:23:37.3068447Z python3.14-mistralai> ============================= test session starts ==============================
2026-11-03T00:23:37.3124270Z python3.14-mistralai> platform linux -- Python 3.14.8, pytest-9.1.1, pluggy-1.6.0
2026-11-03T00:23:37.3183504Z python3.14-mistralai> rootdir: /build/mistralai-3.6.0
2026-11-03T00:23:37.3213306Z python3.14-mistralai> configfile: pyproject.toml
2026-11-03T00:23:37.3253226Z python3.14-mistralai> plugins: asyncio-1.4.0, anyio-4.15.1
2026-11-03T00:23:37.3303675Z python3.14-mistralai> asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
2026-11-03T00:23:42.9373883Z python3.14-mistralai> collected 401 items / 2 errors                                                 
2026-11-03T00:23:43.1003859Z python3.14-mistralai> 
2026-11-03T00:23:43.1033714Z python3.14-mistralai> ==================================== ERRORS ====================================
2026-11-03T00:23:43.1154028Z python3.14-mistralai> ____ ERROR collecting src/mistralai/extra/tests/test_connectors_gateway.py _____
2026-11-03T00:23:43.1184029Z python3.14-mistralai> ImportError while importing test module '/build/mistralai-3.6.0/src/mistralai/extra/tests/test_connectors_gateway.py'.
2026-11-03T00:23:43.1273768Z python3.14-mistralai> Hint: make sure your test modules/packages have valid Python names.
2026-11-03T00:23:43.1333551Z python3.14-mistralai> Traceback:
2026-11-03T00:23:43.1514289Z python3.14-mistralai> /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/importlib/__init__.py:88: in import_module
2026-11-03T00:23:43.1573778Z python3.14-mistralai>     return _bootstrap._gcd_import(name[level:], package, level)
2026-11-03T00:23:43.1603557Z python3.14-mistralai>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
2026-11-03T00:23:43.1693656Z python3.14-mistralai> src/mistralai/extra/tests/test_connectors_gateway.py:9: in <module>
2026-11-03T00:23:43.1763886Z python3.14-mistralai>     from mcp import ClientSession, MCPError
2026-11-03T00:23:43.1854491Z python3.14-mistralai> E   ImportError: cannot import name 'MCPError' from 'mcp' (/nix/store/bkjax5iffa88ylhicv6qg4wd8vd3aarf-python3.14-mcp-1.29.0/lib/python3.14/site-packages/mcp/__init__.py). Did you mean: 'McpError'?
2026-11-03T00:23:43.1873622Z python3.14-mistralai> ____ ERROR collecting src/mistralai/extra/tests/test_mcp_streamable_http.py ____
2026-11-03T00:23:43.1943883Z python3.14-mistralai> ImportError while importing test module '/build/mistralai-3.6.0/src/mistralai/extra/tests/test_mcp_streamable_http.py'.
2026-11-03T00:23:43.2033848Z python3.14-mistralai> Hint: make sure your test modules/packages have valid Python names.
2026-11-03T00:23:43.2083335Z python3.14-mistralai> Traceback:
2026-11-03T00:23:43.2143808Z python3.14-mistralai> /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/importlib/__init__.py:88: in import_module
2026-11-03T00:23:43.2213851Z python3.14-mistralai>     return _bootstrap._gcd_import(name[level:], package, level)
2026-11-03T00:23:43.2263947Z python3.14-mistralai>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
2026-11-03T00:23:43.2343880Z python3.14-mistralai> src/mistralai/extra/tests/test_mcp_streamable_http.py:9: in <module>
2026-11-03T00:23:43.2413616Z python3.14-mistralai>     from mistralai.extra.mcp.streamable_http import (
2026-11-03T00:23:43.2463648Z python3.14-mistralai> src/mistralai/extra/mcp/streamable_http.py:6: in <module>
2026-11-03T00:23:43.2533697Z python3.14-mistralai>     from mcp.client._transport import TransportStreams  # pyright: ignore[reportMissingImports]
2026-11-03T00:23:43.2593591Z python3.14-mistralai>     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
2026-11-03T00:23:43.2653702Z python3.14-mistralai> E   ModuleNotFoundError: No module named 'mcp.client._transport'
2026-11-03T00:23:43.2737026Z python3.14-mistralai> =========================== short test summary info ============================
2026-11-03T00:23:43.2773573Z python3.14-mistralai> ERROR src/mistralai/extra/tests/test_connectors_gateway.py
2026-11-03T00:23:43.2853772Z python3.14-mistralai> ERROR src/mistralai/extra/tests/test_mcp_streamable_http.py
2026-11-03T00:23:43.2923732Z python3.14-mistralai> !!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
2026-11-03T00:23:43.2985333Z python3.14-mistralai> ============================== 2 errors in 5.79s ===============================
2026-11-03T00:23:45.2354035Z error: Cannot build '/nix/store/hyh7kl2s3dc8apfif1qiqbq5rdwbh6pm-python3.14-mistralai-3.6.0.drv'.
```
