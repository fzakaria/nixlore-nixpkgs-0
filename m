From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: 12.1.1 -> 12.1.2
Date: Tue, 26 Aug 2025 00:54:57 +0000
Message-ID: <436868.c3222189681@nixpkgs.nixlore.dev>
In-Reply-To: <436868@nixpkgs.nixlore.dev>
References: <436868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436868#issuecomment-3222189681
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436868`
Commit: [`d6d712f8f230e23024e522fc43fb5dea82f070cb`](https://github.com/NixOS/nixpkgs/commit/d6d712f8f230e23024e522fc43fb5dea82f070cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6d712f8f230e23024e522fc43fb5dea82f070cb..pull/436868/head))
Merge: [`e3b57ce7b4829fa8d574615bcc33cae2abbdcdb0`](https://github.com/NixOS/nixpkgs/commit/e3b57ce7b4829fa8d574615bcc33cae2abbdcdb0)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17224172548

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- wapiti
- wapiti.dist

  :white_check_mark: 12 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy-linux
- python312Packages.mitmproxy-linux.dist
- python312Packages.mitmproxy-rs
- python312Packages.mitmproxy-rs.dist
- python313Packages.mitmproxy-linux
- python313Packages.mitmproxy-linux.dist
- python313Packages.mitmproxy-rs
- python313Packages.mitmproxy-rs.dist

---

Error logs: `x86_64-linux`

python312Packages.mitmproxy
<pre>adding &#x27;mitmproxy/utils/pyinstaller/hook-mitmproxy.tools.web.py&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/METADATA&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/WHEEL&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/top_level.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built mitmproxy-12.1.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/mitmproxy-12.1.2...OK
Repacking wheel as ./mitmproxy-12.1.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.1.2-py3-none-any.whl
  - typing-extensions&lt;=4.14,&gt;=4.13.2 not satisfied by version 4.14.1</pre>

wapiti
<pre>        &lt;textarea&gt;
        &lt;/noscript&gt;
        &lt;/body&gt;
        &lt;/html&gt;&quot;&quot;&quot;

&gt;       assert get_context_list(html, &quot;injection&quot;) == [
            {&quot;non_exec_parent&quot;: &quot;noscript&quot;, &quot;parent&quot;: &quot;textarea&quot;, &quot;type&quot;: &quot;comment&quot;}
        ]
E       AssertionError: assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;non_exec_p...&#x27;: &#x27;comment&#x27;}]
E
E         At index 0 diff: {&#x27;type&#x27;: &#x27;text&#x27;, &#x27;parent&#x27;: &#x27;textarea&#x27;, &#x27;non_exec_parent&#x27;: &#x27;noscript&#x27;} != {&#x27;non_exec_parent&#x27;: &#x27;noscript&#x27;, &#x27;parent&#x27;...
E
E         ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/parsers/test_xss_utils.py:82: AssertionError
=========================== short test summary info ============================
FAILED tests/parsers/test_xss_utils.py::test_title_context - AssertionError: assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;non_exec_p...yp...
FAILED tests/parsers/test_xss_utils.py::test_noscript_context - assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;events&#x27;: s...r&#x27;: &#x27;&quot;&#x27;, ...}]
FAILED tests/parsers/test_xss_utils.py::test_comment_in_noscript_context - AssertionError: assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;non_exec_p...&#x27;:...
================ 3 failed, 239 passed, 133 deselected in 13.44s ================</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- wapiti
- wapiti.dist

  :white_check_mark: 12 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy-linux
- python312Packages.mitmproxy-linux.dist
- python312Packages.mitmproxy-rs
- python312Packages.mitmproxy-rs.dist
- python313Packages.mitmproxy-linux
- python313Packages.mitmproxy-linux.dist
- python313Packages.mitmproxy-rs
- python313Packages.mitmproxy-rs.dist

---

Error logs: `aarch64-linux`

python312Packages.mitmproxy
<pre>adding &#x27;mitmproxy/utils/pyinstaller/hook-mitmproxy.tools.web.py&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/METADATA&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/WHEEL&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/top_level.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built mitmproxy-12.1.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/mitmproxy-12.1.2...OK
Repacking wheel as ./mitmproxy-12.1.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.1.2-py3-none-any.whl
  - typing-extensions&lt;=4.14,&gt;=4.13.2 not satisfied by version 4.14.1</pre>

wapiti
<pre>        &lt;textarea&gt;
        &lt;/noscript&gt;
        &lt;/body&gt;
        &lt;/html&gt;&quot;&quot;&quot;

&gt;       assert get_context_list(html, &quot;injection&quot;) == [
            {&quot;non_exec_parent&quot;: &quot;noscript&quot;, &quot;parent&quot;: &quot;textarea&quot;, &quot;type&quot;: &quot;comment&quot;}
        ]
E       AssertionError: assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;non_exec_p...&#x27;: &#x27;comment&#x27;}]
E
E         At index 0 diff: {&#x27;type&#x27;: &#x27;text&#x27;, &#x27;parent&#x27;: &#x27;textarea&#x27;, &#x27;non_exec_parent&#x27;: &#x27;noscript&#x27;} != {&#x27;non_exec_parent&#x27;: &#x27;noscript&#x27;, &#x27;parent&#x27;...
E
E         ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/parsers/test_xss_utils.py:82: AssertionError
=========================== short test summary info ============================
FAILED tests/parsers/test_xss_utils.py::test_title_context - AssertionError: assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;non_exec_p...yp...
FAILED tests/parsers/test_xss_utils.py::test_noscript_context - assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;events&#x27;: s...r&#x27;: &#x27;&quot;&#x27;, ...}]
FAILED tests/parsers/test_xss_utils.py::test_comment_in_noscript_context - AssertionError: assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;non_exec_p...&#x27;:...
================ 3 failed, 239 passed, 133 deselected in 11.41s ================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- wapiti
- wapiti.dist

  :white_check_mark: 12 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy-macos
- python312Packages.mitmproxy-macos.dist
- python312Packages.mitmproxy-rs
- python312Packages.mitmproxy-rs.dist
- python313Packages.mitmproxy-macos
- python313Packages.mitmproxy-macos.dist
- python313Packages.mitmproxy-rs
- python313Packages.mitmproxy-rs.dist

---

Error logs: `x86_64-darwin`

python312Packages.mitmproxy
<pre>adding &#x27;mitmproxy/utils/pyinstaller/hook-mitmproxy.tools.web.py&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/METADATA&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/WHEEL&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/top_level.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built mitmproxy-12.1.2-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-python3.12-mitmproxy-12.1.2.drv-7448-277303496/source/dist /nix/build/nix-build-python3.12-mitmproxy-12.1.2.drv-7448-277303496/source
Unpacking to: unpacked/mitmproxy-12.1.2...OK
Repacking wheel as ./mitmproxy-12.1.2-py3-none-any.whl...OK
/nix/build/nix-build-python3.12-mitmproxy-12.1.2.drv-7448-277303496/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.1.2-py3-none-any.whl
  - typing-extensions&lt;=4.14,&gt;=4.13.2 not satisfied by version 4.14.1</pre>

wapiti
<pre>        &lt;textarea&gt;
        &lt;/noscript&gt;
        &lt;/body&gt;
        &lt;/html&gt;&quot;&quot;&quot;

&gt;       assert get_context_list(html, &quot;injection&quot;) == [
            {&quot;non_exec_parent&quot;: &quot;noscript&quot;, &quot;parent&quot;: &quot;textarea&quot;, &quot;type&quot;: &quot;comment&quot;}
        ]
E       AssertionError: assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;non_exec_p...&#x27;: &#x27;comment&#x27;}]
E
E         At index 0 diff: {&#x27;type&#x27;: &#x27;text&#x27;, &#x27;parent&#x27;: &#x27;textarea&#x27;, &#x27;non_exec_parent&#x27;: &#x27;noscript&#x27;} != {&#x27;non_exec_parent&#x27;: &#x27;noscript&#x27;, &#x27;parent&#x27;...
E
E         ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/parsers/test_xss_utils.py:82: AssertionError
=========================== short test summary info ============================
FAILED tests/parsers/test_xss_utils.py::test_title_context - AssertionError: assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;non_exec_p...yp...
FAILED tests/parsers/test_xss_utils.py::test_noscript_context - assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;events&#x27;: s...r&#x27;: &#x27;&quot;&#x27;, ...}]
FAILED tests/parsers/test_xss_utils.py::test_comment_in_noscript_context - AssertionError: assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;non_exec_p...&#x27;:...
================ 3 failed, 236 passed, 132 deselected in 25.95s ================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- wapiti
- wapiti.dist

  :white_check_mark: 12 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy-macos
- python312Packages.mitmproxy-macos.dist
- python312Packages.mitmproxy-rs
- python312Packages.mitmproxy-rs.dist
- python313Packages.mitmproxy-macos
- python313Packages.mitmproxy-macos.dist
- python313Packages.mitmproxy-rs
- python313Packages.mitmproxy-rs.dist

---

Error logs: `aarch64-darwin`

python312Packages.mitmproxy
<pre>adding &#x27;mitmproxy/utils/pyinstaller/hook-mitmproxy.tools.web.py&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/METADATA&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/WHEEL&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/top_level.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built mitmproxy-12.1.2-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-python3.12-mitmproxy-12.1.2.drv-5041-1299375511/source/dist /nix/build/nix-build-python3.12-mitmproxy-12.1.2.drv-5041-1299375511/source
Unpacking to: unpacked/mitmproxy-12.1.2...OK
Repacking wheel as ./mitmproxy-12.1.2-py3-none-any.whl...OK
/nix/build/nix-build-python3.12-mitmproxy-12.1.2.drv-5041-1299375511/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.1.2-py3-none-any.whl
  - typing-extensions&lt;=4.14,&gt;=4.13.2 not satisfied by version 4.14.1</pre>

wapiti
<pre>        &lt;textarea&gt;
        &lt;/noscript&gt;
        &lt;/body&gt;
        &lt;/html&gt;&quot;&quot;&quot;

&gt;       assert get_context_list(html, &quot;injection&quot;) == [
            {&quot;non_exec_parent&quot;: &quot;noscript&quot;, &quot;parent&quot;: &quot;textarea&quot;, &quot;type&quot;: &quot;comment&quot;}
        ]
E       AssertionError: assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;non_exec_p...&#x27;: &#x27;comment&#x27;}]
E
E         At index 0 diff: {&#x27;type&#x27;: &#x27;text&#x27;, &#x27;parent&#x27;: &#x27;textarea&#x27;, &#x27;non_exec_parent&#x27;: &#x27;noscript&#x27;} != {&#x27;non_exec_parent&#x27;: &#x27;noscript&#x27;, &#x27;parent&#x27;...
E
E         ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/parsers/test_xss_utils.py:82: AssertionError
=========================== short test summary info ============================
FAILED tests/parsers/test_xss_utils.py::test_title_context - AssertionError: assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;non_exec_p...yp...
FAILED tests/parsers/test_xss_utils.py::test_noscript_context - assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;events&#x27;: s...r&#x27;: &#x27;&quot;&#x27;, ...}]
FAILED tests/parsers/test_xss_utils.py::test_comment_in_noscript_context - AssertionError: assert [{&#x27;non_exec_p...ype&#x27;: &#x27;text&#x27;}] == [{&#x27;non_exec_p...&#x27;:...
================ 3 failed, 236 passed, 132 deselected in 9.72s =================</pre>
