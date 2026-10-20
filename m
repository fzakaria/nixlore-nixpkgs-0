From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-socks: 3.0.0 -> 3.1.1
Date: Tue, 20 Oct 2026 18:16:06 +0000
Message-ID: <575098.c6297919437@nixpkgs.nixlore.dev>
In-Reply-To: <575098@nixpkgs.nixlore.dev>
References: <575098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575098#issuecomment-6297919437
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575098`
Commit: `7bb4b97d4163a7da2d77ebd18ed124e9e3a90d62`

---
### `x86_64-linux`

  ⏩ 7 packages marked as broken and skipped:

- electrum-grs
- electrum-ltc
- matrix-commander
- pantalaimon
- pantalaimon-headless
- python313Packages.txtai
- python314Packages.txtai

  ❌ 19 packages failed to build:

- calendar-cli
- errands
- gtg
- open-web-calendar
- open-webui
- python313Packages.aiobtclientapi
- python313Packages.aiobtclientrpc
- alpaca
- python313Packages.caldav
- python313Packages.niquests
- python313Packages.urllib3-future
- python314Packages.aiobtclientapi
- python314Packages.aiobtclientrpc
- python314Packages.caldav
- python314Packages.niquests
- python314Packages.urllib3-future
- upsies
- zulip-term
- tests.home-assistant-components.caldav

  ✅ 66 packages built:

- electrum
- blockstream-electrs
- heisenbridge
- maigret
- matrix-zulip-bridge
- flexget
- lacus
- pandera
- aider-chat-with-help
- aider-chat-full
- music-assistant
- python313Packages.aiohttp-socks
- python313Packages.asyncwhois
- phonemizer
- python313Packages.aiogram
- python313Packages.httpx-socks
- python313Packages.csvw
- python313Packages.frictionless
- python313Packages.electrum-aionostr
- python313Packages.lacuscore
- python313Packages.langchain-huggingface
- python313Packages.manifest-ml
- python313Packages.matrix-nio
- python313Packages.misaki
- python313Packages.llm-sentence-transformers
- python313Packages.phonemizer
- python313Packages.playwrightcapture
- python313Packages.python-socks
- python313Packages.segments
- python313Packages.sentence-transformers
- python313Packages.svgdigitizer
- python313Packages.pandera
- python313Packages.zulip
- python314Packages.aiogram
- python314Packages.aiohttp-socks
- python314Packages.asyncwhois
- python314Packages.csvw
- python314Packages.daft
- python314Packages.frictionless
- python314Packages.httpx-socks
- python314Packages.electrum-aionostr
- python314Packages.lacuscore
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.matrix-nio
- python314Packages.misaki
- python314Packages.pandera
- python314Packages.phonemizer
- python314Packages.playwrightcapture
- python314Packages.python-socks
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.svgdigitizer
- python314Packages.zulip
- python313Packages.kokoro
- python314Packages.kokoro
- theharvester
- paperless-ngx
- python313Packages.daft
- visidata
- python313Packages.llama-index-embeddings-huggingface
- tests.home-assistant-components.matrix
- vectorcode
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

open-webui
<pre>stripping (with command strip and flags -S -p) in /nix/store/x1h2cgshmwkzpl5z57fnl9v9c1fbak2n-open-webui-0.12.3/lib /nix/store/x1h2cgshmwkzpl5z57fnl9v9c1fbak2n-open-webui-0.12.3/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/x1h2cgshmwkzpl5z57fnl9v9c1fbak2n-open-webui-0.12.3/bin/open-webui&#x27;...

Builder called die: makeWrapper doesn&#x27;t understand the arg --set FRONTEND_BUILD_DIR /nix/store/88raxqhjdyfh85kdkl4970mgaggs7scq-open-webui-frontend-0.12.3/share/open-webui
Backtrace:
197 makeShellWrapper /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
236 wrapProgramShell /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
224 wrapProgram /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
117 wrapPythonProgramsIn /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
4 wrapPythonPrograms /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
264 _callImplicitHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
281 _eval /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
220 runHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1666 fixupPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1771 runPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1826 genericBuild /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

python313Packages.aiobtclientrpc
<pre>_____________________ ERROR collecting tests/utils_test.py _____________________
ImportError while importing test module &#x27;/build/source/tests/utils_test.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/utils_test.py:6: in &lt;module&gt;
    import httpx_socks
/nix/store/lhf2yl6pywf2bn6kbfamr0vf5fzxfy3r-python3.13-httpx-socks-0.13.1/lib/python3.13/site-packages/httpx_socks/__init__.py:11: in &lt;module&gt;
    from ._async_transport import AsyncProxyTransport
/nix/store/lhf2yl6pywf2bn6kbfamr0vf5fzxfy3r-python3.13-httpx-socks-0.13.1/lib/python3.13/site-packages/httpx_socks/_async_transport.py:15: in &lt;module&gt;
    from ._async_proxy import AsyncProxy
/nix/store/lhf2yl6pywf2bn6kbfamr0vf5fzxfy3r-python3.13-httpx-socks-0.13.1/lib/python3.13/site-packages/httpx_socks/_async_proxy.py:7: in &lt;module&gt;
    import sniffio
E   ModuleNotFoundError: No module named &#x27;sniffio&#x27;
=========================== short test summary info ============================
ERROR tests/utils_test.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 15 deselected, 1 error in 2.25s ========================</pre>

alpaca
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Removing /nix/store/yhfl55k6zy0cg5j4gx1gknnwkwijvlz8-alpaca-9.2.5/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;mimeinfoPreFixupPhase&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/yhfl55k6zy0cg5j4gx1gknnwkwijvlz8-alpaca-9.2.5
checking for references to /build/ in /nix/store/yhfl55k6zy0cg5j4gx1gknnwkwijvlz8-alpaca-9.2.5...
patching script interpreter paths in /nix/store/yhfl55k6zy0cg5j4gx1gknnwkwijvlz8-alpaca-9.2.5
/nix/store/yhfl55k6zy0cg5j4gx1gknnwkwijvlz8-alpaca-9.2.5/bin/alpaca_search_provider: interpreter directive changed from &quot;#!/usr/bin/python3&quot; to &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3&quot;
stripping (with command strip and flags -S -p) in /nix/store/yhfl55k6zy0cg5j4gx1gknnwkwijvlz8-alpaca-9.2.5/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/yhfl55k6zy0cg5j4gx1gknnwkwijvlz8-alpaca-9.2.5/bin/alpaca&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/zn3r9nllhmi06dv2nsmnm5g63ha43i8d-xdg-utils-1.2.1/bin:/nix/store/md39cbfcxl0p8mzm2hi91bkv53fkjs2s-ollama-0.40.4/bin</pre>

python313Packages.urllib3-future
<pre>SKIPPED [99] Test requires TLSv1.1
SKIPPED [88] Skipping base test class
SKIPPED [24] Only runs on IPv6 systems
SKIPPED [19] Test requires IPv6 on loopback
SKIPPED [12] Can&#x27;t resolve localhost.
SKIPPED [6] third-party `zstandard` decompressobj does not support max_length; bomb-prevention requires stdlib `compression.zstd`
SKIPPED [4] only run if a brotli library is absent
SKIPPED [4] set ciphers test for TLSv1.2 only
SKIPPED [4] IPv6 not available
SKIPPED [3] urllib3 uses Content-Length in this case
SKIPPED [2] Requires an alternative TLS backend
SKIPPED [2] only run if a python-zstandard library is not installed
SKIPPED [1] could not import &#x27;compression.zstd&#x27;: No module named &#x27;compression&#x27;
SKIPPED [1] rtls is not installed
SKIPPED [1] utls is not installed
SKIPPED [1] rtls backend is not installed
SKIPPED [1] utls backend is not installed
SKIPPED [1] ssl.PROTOCOL_TLSv1_3 isn&#x27;t available
SKIPPED [1] Test requires a non-stdlib ssl backend (rtls/utls)
= 34 failed, 4667 passed, 1504 skipped, 18 deselected, 38 warnings in 5835.40s (1:37:15) =</pre>

python314Packages.aiobtclientrpc
<pre>_____________________ ERROR collecting tests/utils_test.py _____________________
ImportError while importing test module &#x27;/build/source/tests/utils_test.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/utils_test.py:6: in &lt;module&gt;
    import httpx_socks
/nix/store/2kchhbpqqsp0fkwyghcn4d6al9i9xfxm-python3.14-httpx-socks-0.13.1/lib/python3.14/site-packages/httpx_socks/__init__.py:11: in &lt;module&gt;
    from ._async_transport import AsyncProxyTransport
/nix/store/2kchhbpqqsp0fkwyghcn4d6al9i9xfxm-python3.14-httpx-socks-0.13.1/lib/python3.14/site-packages/httpx_socks/_async_transport.py:15: in &lt;module&gt;
    from ._async_proxy import AsyncProxy
/nix/store/2kchhbpqqsp0fkwyghcn4d6al9i9xfxm-python3.14-httpx-socks-0.13.1/lib/python3.14/site-packages/httpx_socks/_async_proxy.py:7: in &lt;module&gt;
    import sniffio
E   ModuleNotFoundError: No module named &#x27;sniffio&#x27;
=========================== short test summary info ============================
ERROR tests/utils_test.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 15 deselected, 1 error in 2.80s ========================</pre>

python314Packages.urllib3-future
<pre>SKIPPED [528] Can&#x27;t run the test because the network is unreachable
SKIPPED [99] Test requires TLSv1
SKIPPED [99] Test requires TLSv1.1
SKIPPED [88] Skipping base test class
SKIPPED [24] Only runs on IPv6 systems
SKIPPED [19] Test requires IPv6 on loopback
SKIPPED [16] only run if a python-zstandard library is installed
SKIPPED [12] Can&#x27;t resolve localhost.
SKIPPED [4] only run if a brotli library is absent
SKIPPED [4] set ciphers test for TLSv1.2 only
SKIPPED [4] IPv6 not available
SKIPPED [3] urllib3 uses Content-Length in this case
SKIPPED [2] Requires an alternative TLS backend
SKIPPED [1] rtls is not installed
SKIPPED [1] utls is not installed
SKIPPED [1] rtls backend is not installed
SKIPPED [1] utls backend is not installed
SKIPPED [1] ssl.PROTOCOL_TLSv1_3 isn&#x27;t available
SKIPPED [1] Test requires a non-stdlib ssl backend (rtls/utls)
= 34 failed, 4660 passed, 1511 skipped, 18 deselected, 40 warnings in 5835.96s (1:37:15) =</pre>

zulip-term
<pre>XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-X-x] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-X-spaced_text] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-X-single] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-X-double] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-spaced_title-x] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-spaced_title-spaced_text] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-spaced_title-single] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-spaced_title-double] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-single-x] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-single-spaced_text] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-single-single] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-single-double] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-double-x] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-double-spaced_text] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-double-single] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-double-double] - WSL notify disabled
XFAIL tests/ui_tools/test_messages.py::TestMessageBox::test_transform_content[quoted level 1-3] - rendered_bug
XFAIL tests/ui_tools/test_messages.py::TestMessageBox::test_transform_content[quoted with links level 1-3-1] - rendered_bug
SKIPPED [6] tests/ui_tools/test_popups.py:883: button already selected
= 4 failed, 2761 passed, 6 skipped, 69 deselected, 19 xfailed, 2104 warnings in 57.32s =</pre>
