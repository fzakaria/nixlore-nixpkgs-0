From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.sphinx: remove unused dependencies
Date: Tue, 20 Jan 2026 05:45:01 +0000
Message-ID: <478624.c3771140403@nixpkgs.nixlore.dev>
In-Reply-To: <478624@nixpkgs.nixlore.dev>
References: <478624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478624#issuecomment-3771140403
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478624 --package python313Packages.sphinx.passthru.tests --package python313Packages.sphinx`
Commit: `1af7b4dbb2ee71f5d8a2905e7906bc763b415de0`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.sphinx
- python313Packages.sphinx.dist (python313Packages.sphinx.dist.dist)
- python313Packages.sphinx.passthru.tests.breathe
- python313Packages.sphinx.passthru.tests.breathe.dist (python313Packages.sphinx.passthru.tests.breathe.dist.dist)

---

Error logs: `x86_64-linux`

python313Packages.sphinx
<pre>SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:114: cpp:function does not support :no-index: option
SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:130: c:function does not support :no-index: option
SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:130: cpp:function does not support :no-index: option
SKIPPED [1] tests/test_extensions/test_ext_autodoc.py:2757: cython is not installed
SKIPPED [1] tests/test_extensions/test_ext_graphviz.py:17: graphviz &quot;dot&quot; is not available
SKIPPED [1] tests/test_extensions/test_ext_graphviz.py:57: graphviz &quot;dot&quot; is not available
SKIPPED [1] tests/test_extensions/test_ext_graphviz.py:128: graphviz &quot;dot&quot; is not available
SKIPPED [1] tests/test_extensions/test_ext_graphviz.py:156: graphviz &quot;dot&quot; is not available
SKIPPED [1] tests/test_extensions/test_ext_imgconverter.py:32: image_converter &quot;convert&quot; is not available
SKIPPED [1] tests/test_extensions/test_ext_inheritance_diagram.py:24: graphviz &quot;dot&quot; is not available
SKIPPED [1] tests/test_extensions/test_ext_inheritance_diagram.py:162: graphviz &quot;dot&quot; is not available
SKIPPED [1] tests/test_extensions/test_ext_inheritance_diagram.py:212: graphviz &quot;dot&quot; is not available
SKIPPED [1] tests/test_extensions/test_ext_inheritance_diagram.py:271: graphviz &quot;dot&quot; is not available
SKIPPED [1] tests/test_extensions/test_ext_inheritance_diagram.py:286: graphviz &quot;dot&quot; is not available
SKIPPED [1] tests/test_extensions/test_ext_math.py:31: Requires dvipng&quot; binary
SKIPPED [1] tests/test_extensions/test_ext_math.py:58: Requires dvisvgm&quot; binary
SKIPPED [1] tests/test_extensions/test_ext_math.py:85: Requires dvisvgm&quot; binary
SKIPPED [1] tests/test_util/test_util_i18n.py:112: Local time zone is GMT
FAILED tests/test_util/test_util_typing.py::test_restify_Unpack - ModuleNotFoundError: No module named &#x27;typing_extensions&#x27;
=========== 1 failed, 2275 passed, 33 skipped, 11 warnings in 19.37s ===========</pre>
