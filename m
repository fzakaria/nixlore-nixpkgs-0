From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: 7.71.0 -> 7.91.1
Date: Fri, 13 Nov 2026 14:42:57 +0000
Message-ID: <578265.c6856222694@nixpkgs.nixlore.dev>
In-Reply-To: <578265@nixpkgs.nixlore.dev>
References: <578265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578265#issuecomment-6856222694
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578265`
Commit: `dd79cc8593979826e7fee3ed755fdcfa30b3a737`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- atopile
- python313Packages.atopile
- vectorcode
- python314Packages.atopile
- vimPlugins.vectorcode-nvim

  ✅ 20 packages built:

- python314Packages.posthog
- tftui
- lasuite-meet
- aider-chat
- python313Packages.jupysql
- adscan
- lasuite-drive
- python313Packages.ploomber-core
- gnome-frog
- python313Packages.jupysql-plugin
- python313Packages.posthog
- aider-chat-with-help
- python314Packages.ploomber-core
- python314Packages.jupysql
- lasuite-docs
- python314Packages.jupysql-plugin
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-playwright
- aider-chat-with-browser

---
### `aarch64-linux`

  ❌ 6 packages failed to build:

- aider-chat-with-playwright
- python313Packages.atopile
- atopile
- python314Packages.atopile
- aider-chat-with-help
- aider-chat

  ✅ 17 packages built:

- adscan
- python314Packages.jupysql-plugin
- python314Packages.ploomber-core
- python314Packages.posthog
- tftui
- aider-chat-with-bedrock
- gnome-frog
- lasuite-meet
- aider-chat-full
- python313Packages.posthog
- python313Packages.jupysql-plugin
- python313Packages.ploomber-core
- python314Packages.jupysql
- lasuite-docs
- lasuite-drive
- python313Packages.jupysql
- aider-chat-with-browser

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- vectorcode
- vimPlugins.vectorcode-nvim

  ✅ 15 packages built:

- python314Packages.posthog
- python313Packages.posthog
- python314Packages.ploomber-core
- tftui
- python314Packages.jupysql-plugin
- python313Packages.jupysql-plugin
- python314Packages.jupysql
- python313Packages.jupysql
- python313Packages.ploomber-core
- aider-chat
- aider-chat-with-help
- aider-chat-with-playwright
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser

---

Error logs: `x86_64-linux`

atopile
<pre>    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/gyqvpvwvh3nv7a8i9yw96qfd563bxfw8-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/builder/builder.py&quot;, line 495, in build
    self.config.build(
    ~~~~~~~~~~~~~~~~~^
        build_args=build_args,
        ^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        build_type=build_type,
        ^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/gyqvpvwvh3nv7a8i9yw96qfd563bxfw8-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/cmake.py&quot;, line 339, in build
    self._build(*local_args, *build_args)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gyqvpvwvh3nv7a8i9yw96qfd563bxfw8-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/cmake.py&quot;, line 350, in _build
    raise FailedLiveProcessError(msg) from None
scikit_build_core.errors.FailedLiveProcessError: CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.atopile
<pre>    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/jj6hf5nnb08a295zs892dayklspiy0ay-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/builder/builder.py&quot;, line 495, in build
    self.config.build(
    ~~~~~~~~~~~~~~~~~^
        build_args=build_args,
        ^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        build_type=build_type,
        ^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/jj6hf5nnb08a295zs892dayklspiy0ay-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/cmake.py&quot;, line 339, in build
    self._build(*local_args, *build_args)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/jj6hf5nnb08a295zs892dayklspiy0ay-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/cmake.py&quot;, line 350, in _build
    raise FailedLiveProcessError(msg) from None
scikit_build_core.errors.FailedLiveProcessError: CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

vectorcode
<pre>/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_mcp.py:8: in &lt;module&gt;
    from mcp import McpError
E   ImportError: cannot import name &#x27;McpError&#x27; from &#x27;mcp&#x27; (/nix/store/8pvfg0rmsf5hxccv9rp8ykisbvn70gvi-python3.14-mcp-2.3.0/lib/python3.14/site-packages/mcp/__init__.py). Did you mean: &#x27;MCPError&#x27;?
=============================== warnings summary ===============================
../../nix/store/4qnhgfbmxgwn7y5y12dmsbwx3fs9bd5m-python3.14-chromadb-0.6.3/lib/python3.14/site-packages/chromadb/telemetry/opentelemetry/__init__.py:128
  /nix/store/4qnhgfbmxgwn7y5y12dmsbwx3fs9bd5m-python3.14-chromadb-0.6.3/lib/python3.14/site-packages/chromadb/telemetry/opentelemetry/__init__.py:128: DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    if asyncio.iscoroutinefunction(f):

../../nix/store/mqaf7gy2gpf6sxw21ly4g7jii5bphip8-python3.14-pygls-1.3.1/lib/python3.14/site-packages/pygls/feature_manager.py:78
  /nix/store/mqaf7gy2gpf6sxw21ly4g7jii5bphip8-python3.14-pygls-1.3.1/lib/python3.14/site-packages/pygls/feature_manager.py:78: DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    if asyncio.iscoroutinefunction(f):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_mcp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 17 deselected, 2 warnings, 1 error in 1.21s ==================</pre>

---

Error logs: `aarch64-linux`

aider-chat-with-playwright
<pre>tests/basic/test_openrouter.py ..                                        [ 71%]
tests/basic/test_reasoning.py .......                                    [ 72%]
tests/basic/test_repo.py ................                                [ 76%]
tests/basic/test_repomap.py ...........................................  [ 86%]
tests/basic/test_run_cmd.py .                                            [ 86%]
tests/basic/test_sanity_check_repo.py .....                              [ 87%]
tests/basic/test_sendchat.py ........                                    [ 89%]
tests/basic/test_special.py .............                                [ 92%]
tests/basic/test_ssl_verification.py ..                                  [ 93%]
tests/basic/test_udiff.py ....                                           [ 93%]
tests/basic/test_voice.py ........                                       [ 95%]
tests/basic/test_watch.py ....                                           [ 96%]
tests/basic/test_wholefile.py ...........                                [ 99%]
tests/scrape/test_playwright_disable.py ...                              [100%]

================ 432 passed, 1 skipped, 42 deselected in 53.85s ================
Finished executing pytestCheckPhase
pytestCheckPhase completed in 58 seconds
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase</pre>

python313Packages.atopile
<pre>copying path &#x27;/nix/store/zj0kjx7wxhy5bgdg3hjnrhpdjbjwjz9x-python3.13-pint-0.25.3&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/zi8jvyf0wjapyp970g9psdihh0znv4ad-python3.13-ruamel-yaml-0.19.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/gy5nbk0ddgcmb4xpxgm0a81m6wa35fw7-python3.13-importlib-metadata-9.0.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/y426s7bczafh206slml2l02412ijgcwa-python3.13-natsort-8.4.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/rsn7601n5hqa1rw58cpjxg0i79raaqdi-python3.13-pygls-2.1.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/d7hk25jrr07qab5jd4yws00pxv7jip6s-python3.13-arrow-1.4.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/2xsjf14a3q3y8y43ps49f7nhcvnjw46k-python3.13-mypy-extensions-1.1.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/pk0ac80kwf60rrdg8ziapkkxzxaqnj28-python3.13-markdown-it-py-4.2.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/85515cv7948w01yabnyfdcp568v9grvv-python3.13-scikit-build-core-1.0.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/5z9y983jac9viv6l4hh6jfqqw67hm02l-python3.13-hatchling-1.32.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/87l0ynd961c2wxlvcnzbs0j1s0w9x8mf-python3.13-tkinter-3.13.18&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/fvkr7fk0s1rms66ak1b4r0sy06r9js1x-python3.13-trio-0.34.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/j4kzn4dcd1205i5w8k7abdcyh9crxk0c-python3.13-gitdb-4.0.12&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/blfj6y0jm2ggc0kpzzshliid6g3gipwa-python3.13-httpcore-1.0.9&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/d2w8q9yvihvj9sfj8yxv2znyy85b8ab4-python3.13-uvicorn-0.51.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/smbjfsz9b06a793q7yq6akb4nxmzklq6-python3.13-jsonpath-ng-1.8.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/r1zqd30f49240bdbch3shs4d75pq7n9f-python3.13-binaryornot-0.6.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/ka8qq10qwh3l8y4jlbxcx4j2nbvh78jq-python3.13-jinja2-time-0.2.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/d87g0sj6hdbq5ik420v95kvhs45sjmzf-python3.13-deprecated-1.3.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/ls2xf3rnlxp4h7nmxvs6csizia67gc7s-python3.13-referencing-0.37.0&#x27; from &#x27;https://ca</pre>

atopile
<pre>    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/bff3hcz21xmvmrm8f26yjpmzpvwg81xc-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/builder/builder.py&quot;, line 495, in build
    self.config.build(
    ~~~~~~~~~~~~~~~~~^
        build_args=build_args,
        ^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        build_type=build_type,
        ^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/bff3hcz21xmvmrm8f26yjpmzpvwg81xc-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/cmake.py&quot;, line 339, in build
    self._build(*local_args, *build_args)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/bff3hcz21xmvmrm8f26yjpmzpvwg81xc-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/cmake.py&quot;, line 350, in _build
    raise FailedLiveProcessError(msg) from None
scikit_build_core.errors.FailedLiveProcessError: CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

aider-chat-with-help
<pre>tests/basic/test_openrouter.py ..                                        [ 71%]
tests/basic/test_reasoning.py .......                                    [ 72%]
tests/basic/test_repo.py ................                                [ 76%]
tests/basic/test_repomap.py ...........................................  [ 86%]
tests/basic/test_run_cmd.py .                                            [ 86%]
tests/basic/test_sanity_check_repo.py .....                              [ 87%]
tests/basic/test_sendchat.py ........                                    [ 89%]
tests/basic/test_special.py .............                                [ 92%]
tests/basic/test_ssl_verification.py ..                                  [ 93%]
tests/basic/test_udiff.py ....                                           [ 93%]
tests/basic/test_voice.py ........                                       [ 95%]
tests/basic/test_watch.py ....                                           [ 96%]
tests/basic/test_wholefile.py ...........                                [ 99%]
tests/scrape/test_playwright_disable.py ...                              [100%]

================ 432 passed, 1 skipped, 42 deselected in 53.59s ================
Finished executing pytestCheckPhase
pytestCheckPhase completed in 58 seconds
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase</pre>

aider-chat
<pre>tests/basic/test_openrouter.py ..                                        [ 71%]
tests/basic/test_reasoning.py .......                                    [ 72%]
tests/basic/test_repo.py ................                                [ 76%]
tests/basic/test_repomap.py ...........................................  [ 86%]
tests/basic/test_run_cmd.py .                                            [ 86%]
tests/basic/test_sanity_check_repo.py .....                              [ 87%]
tests/basic/test_sendchat.py ........                                    [ 89%]
tests/basic/test_special.py .............                                [ 92%]
tests/basic/test_ssl_verification.py ..                                  [ 93%]
tests/basic/test_udiff.py ....                                           [ 93%]
tests/basic/test_voice.py ........                                       [ 95%]
tests/basic/test_watch.py ....                                           [ 96%]
tests/basic/test_wholefile.py ...........                                [ 99%]
tests/scrape/test_playwright_disable.py ...                              [100%]

================ 432 passed, 1 skipped, 42 deselected in 56.18s ================
Finished executing pytestCheckPhase
pytestCheckPhase completed in 1 minutes 0 seconds
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase</pre>

---

vectorcode
<pre>/nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_mcp.py:8: in &lt;module&gt;
    from mcp import McpError
E   ImportError: cannot import name &#x27;McpError&#x27; from &#x27;mcp&#x27; (/nix/store/a0rlsq7npvg4s8kqz1dd9w2m5n77v7g5-python3.14-mcp-2.3.0/lib/python3.14/site-packages/mcp/__init__.py). Did you mean: &#x27;MCPError&#x27;?
=============================== warnings summary ===============================
../../../../../store/hdiji37dy0w4ycg5vnp9jgxcasjf5r09-python3.14-chromadb-0.6.3/lib/python3.14/site-packages/chromadb/telemetry/opentelemetry/__init__.py:128
  /nix/store/hdiji37dy0w4ycg5vnp9jgxcasjf5r09-python3.14-chromadb-0.6.3/lib/python3.14/site-packages/chromadb/telemetry/opentelemetry/__init__.py:128: DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    if asyncio.iscoroutinefunction(f):

../../../../../store/yz67jj7iw48a5r4cjbv6zki6q97d4nlx-python3.14-pygls-1.3.1/lib/python3.14/site-packages/pygls/feature_manager.py:78
  /nix/store/yz67jj7iw48a5r4cjbv6zki6q97d4nlx-python3.14-pygls-1.3.1/lib/python3.14/site-packages/pygls/feature_manager.py:78: DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    if asyncio.iscoroutinefunction(f):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_mcp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 17 deselected, 2 warnings, 1 error in 0.96s ==================</pre>
