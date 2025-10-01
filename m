From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mcp: 1.14.0 -> 1.15.0
Date: Wed, 01 Oct 2025 21:10:15 +0000
Message-ID: <446865.c3358144850@nixpkgs.nixlore.dev>
In-Reply-To: <446865@nixpkgs.nixlore.dev>
References: <446865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446865#issuecomment-3358144850
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446865`
Commit: `5db5f6bb9255070464affef9178b34cd900b115b`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python313Packages.atopile
- python313Packages.atopile.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

  :white_check_mark: 53 packages built:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- litellm
- litellm.dist
- mcp-proxy
- mcp-proxy.dist
- open-webui
- open-webui.dist
- powerview
- powerview.dist
- python312Packages.django-mcp-server
- python312Packages.django-mcp-server.dist
- python312Packages.docling-mcp
- python312Packages.docling-mcp.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.openai-agents
- python312Packages.openai-agents.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- rembg
- rembg.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

python312Packages.fastmcp
<pre>tests/integration_tests/auth/test_github_provider_integration.py: 2 warnings
tests/server/auth/providers/test_descope.py: 1 warning
tests/server/auth/providers/test_workos.py: 1 warning
tests/server/auth/test_jwt_provider.py: 9 warnings
tests/server/http/test_http_dependencies.py: 12 warnings
  /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=630) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/server/auth/test_oauth_proxy.py::TestOAuthProxyE2E::test_full_oauth_flow_with_mock_provider
  /nix/store/hp0g650v0b0zjxxf462rmsi1qfv51jpg-python3.12-websockets-15.0.1/lib/python3.12/site-packages/websockets/legacy/__init__.py:6: DeprecationWarning: websockets.legacy is deprecated; see https://websockets.readthedocs.io/en/stable/howto/upgrade.html for upgrade instructions
    warnings.warn(  # deprecated in 14.0 - 2024-11-09

tests/server/auth/test_oauth_proxy.py::TestOAuthProxyE2E::test_full_oauth_flow_with_mock_provider
  /nix/store/k14bksi5q4jiapx0anypy3b5f77k3g19-python3.12-uvicorn-0.35.0/lib/python3.12/site-packages/uvicorn/protocols/websockets/websockets_impl.py:17: DeprecationWarning: websockets.server.WebSocketServerProtocol is deprecated
    from websockets.server import WebSocketServerProtocol

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/server/openapi/test_basic_functionality.py::TestTools::test_list_tools - AssertionError: assert {&#x27;annotations...object&#x27;}, ...} == {&#x27;annotations...se...
= 1 failed, 2705 passed, 37 deselected, 14 xfailed, 1 xpassed, 33 warnings in 121.37s (0:02:01) =</pre>

python313Packages.atopile
<pre>.........................s...........s...........s....s.ss..s....s...... [ 42%]
..................s.....s...ss..s.x...................s........s.s...s.. [ 48%]
........................................................................ [ 53%]
........................................................................ [ 58%]
........................................................................ [ 64%]
..............................x......................................... [ 69%]
........................................................................ [ 74%]
...s.s............x.............................................s....... [ 80%]
........................................................................ [ 85%]
......s................................................................. [ 90%]
xx............xxxx.x..................................F................s [ 96%]
ss.............xxerror uploading: HTTPSConnectionPool(host=&#x27;telemetry.atopileapi.com&#x27;, port=443): Max retries exceeded with url: /batch/ (Caused by NameResolutionError(&quot;&lt;urllib3.connection.HTTPSConnection object at 0x7fff80bcda90&gt;: Failed to resolve &#x27;telemetry.atopileapi.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
.error uploading: HTTPSConnectionPool(host=&#x27;telemetry.atopileapi.com&#x27;, port=443): Max retries exceeded with url: /batch/ (Caused by NameResolutionError(&quot;&lt;urllib3.connection.HTTPSConnection object at 0x7fff80aef890&gt;: Failed to resolve &#x27;telemetry.atopileapi.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
................error uploading: HTTPSConnectionPool(host=&#x27;telemetry.atopileapi.com&#x27;, port=443): Max retries exceeded with url: /batch/ (Caused by NameResolutionError(&quot;&lt;urllib3.connection.HTTPSConnection object at 0x7fff80aedd10&gt;: Failed to resolve &#x27;telemetry.atopileapi.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
....................                   [100%]
=================================== FAILURES ===================================
/nix/store/px6bp2lxxmc21mg4fq2h1s93alalbfyd-python3.13-atopile-0.11.2/lib/python3.13/site-packages/faebryk/core/pathfinder.py:41: Failed: Timeout (&gt;10.0s) from pytest-timeout.
=========================== short test summary info ============================
FAILED test/core/test_mif_connect.py::test_regression_rp2040_usb_diffpair - Failed: Timeout (&gt;10.0s) from pytest-timeout.
=========== 1 failed, 1301 passed, 27 skipped, 21 xfailed in 56.24s ============</pre>

python313Packages.fastmcp
<pre>tests/integration_tests/auth/test_github_provider_integration.py: 2 warnings
tests/server/auth/providers/test_descope.py: 1 warning
tests/server/auth/providers/test_workos.py: 1 warning
tests/server/auth/test_jwt_provider.py: 9 warnings
tests/server/http/test_http_dependencies.py: 12 warnings
  /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=630) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/server/auth/test_oauth_proxy.py::TestOAuthProxyE2E::test_full_oauth_flow_with_mock_provider
  /nix/store/kdg351mrw16ynh7xxjykzp8r5vsz6zp9-python3.13-websockets-15.0.1/lib/python3.13/site-packages/websockets/legacy/__init__.py:6: DeprecationWarning: websockets.legacy is deprecated; see https://websockets.readthedocs.io/en/stable/howto/upgrade.html for upgrade instructions
    warnings.warn(  # deprecated in 14.0 - 2024-11-09

tests/server/auth/test_oauth_proxy.py::TestOAuthProxyE2E::test_full_oauth_flow_with_mock_provider
  /nix/store/w4rq6p638drsjk6fq0637dfmxxcaaqy7-python3.13-uvicorn-0.35.0/lib/python3.13/site-packages/uvicorn/protocols/websockets/websockets_impl.py:17: DeprecationWarning: websockets.server.WebSocketServerProtocol is deprecated
    from websockets.server import WebSocketServerProtocol

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/server/openapi/test_basic_functionality.py::TestTools::test_list_tools - AssertionError: assert {&#x27;annotations...object&#x27;}, ...} == {&#x27;annotations...se...
= 1 failed, 2705 passed, 37 deselected, 14 xfailed, 1 xpassed, 33 warnings in 117.37s (0:01:57) =</pre>
