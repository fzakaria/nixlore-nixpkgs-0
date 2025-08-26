From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: 12.1.1 -> 12.1.2
Date: Tue, 26 Aug 2025 11:42:46 +0000
Message-ID: <436868.c3223825493@nixpkgs.nixlore.dev>
In-Reply-To: <436868@nixpkgs.nixlore.dev>
References: <436868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436868#issuecomment-3223825493
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436868`

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/17234327409

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- wapiti
- wapiti.dist

  :white_check_mark: 14 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy-linux
- python312Packages.mitmproxy-linux.dist
- python312Packages.mitmproxy-rs
- python312Packages.mitmproxy-rs.dist
- python312Packages.mitmproxy.dist
- python313Packages.mitmproxy-linux
- python313Packages.mitmproxy-linux.dist
- python313Packages.mitmproxy-rs
- python313Packages.mitmproxy-rs.dist

---

Error logs: `x86_64-linux`

wapiti
<pre>        <textarea>
        </noscript>
        </body>
        </html>"""

>       assert get_context_list(html, "injection") == [
            {"non_exec_parent": "noscript", "parent": "textarea", "type": "comment"}
        ]
E       AssertionError: assert [{'non_exec_p...ype': 'text'}] == [{'non_exec_p...': 'comment'}]
E
E         At index 0 diff: {'type': 'text', 'parent': 'textarea', 'non_exec_parent': 'noscript'} != {'non_exec_parent': 'noscript', 'parent'...
E
E         ...Full output truncated (2 lines hidden), use '-vv' to show

tests/parsers/test_xss_utils.py:82: AssertionError
=========================== short test summary info ============================
FAILED tests/parsers/test_xss_utils.py::test_title_context - AssertionError: assert [{'non_exec_p...ype': 'text'}] == [{'non_exec_p...yp...
FAILED tests/parsers/test_xss_utils.py::test_noscript_context - assert [{'non_exec_p...ype': 'text'}] == [{'events': s...r': '"', ...}]
FAILED tests/parsers/test_xss_utils.py::test_comment_in_noscript_context - AssertionError: assert [{'non_exec_p...ype': 'text'}] == [{'non_exec_p...':...
================ 3 failed, 239 passed, 133 deselected in 12.57s ================</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- wapiti
- wapiti.dist

  :white_check_mark: 14 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy-linux
- python312Packages.mitmproxy-linux.dist
- python312Packages.mitmproxy-rs
- python312Packages.mitmproxy-rs.dist
- python312Packages.mitmproxy.dist
- python313Packages.mitmproxy-linux
- python313Packages.mitmproxy-linux.dist
- python313Packages.mitmproxy-rs
- python313Packages.mitmproxy-rs.dist

---

Error logs: `aarch64-linux`

wapiti
<pre>        <textarea>
        </noscript>
        </body>
        </html>"""

>       assert get_context_list(html, "injection") == [
            {"non_exec_parent": "noscript", "parent": "textarea", "type": "comment"}
        ]
E       AssertionError: assert [{'non_exec_p...ype': 'text'}] == [{'non_exec_p...': 'comment'}]
E
E         At index 0 diff: {'type': 'text', 'parent': 'textarea', 'non_exec_parent': 'noscript'} != {'non_exec_parent': 'noscript', 'parent'...
E
E         ...Full output truncated (2 lines hidden), use '-vv' to show

tests/parsers/test_xss_utils.py:82: AssertionError
=========================== short test summary info ============================
FAILED tests/parsers/test_xss_utils.py::test_title_context - AssertionError: assert [{'non_exec_p...ype': 'text'}] == [{'non_exec_p...yp...
FAILED tests/parsers/test_xss_utils.py::test_noscript_context - assert [{'non_exec_p...ype': 'text'}] == [{'events': s...r': '"', ...}]
FAILED tests/parsers/test_xss_utils.py::test_comment_in_noscript_context - AssertionError: assert [{'non_exec_p...ype': 'text'}] == [{'non_exec_p...':...
================ 3 failed, 239 passed, 133 deselected in 11.53s ================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- wapiti
- wapiti.dist

  :white_check_mark: 14 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy-macos
- python312Packages.mitmproxy-macos.dist
- python312Packages.mitmproxy-rs
- python312Packages.mitmproxy-rs.dist
- python312Packages.mitmproxy.dist
- python313Packages.mitmproxy-macos
- python313Packages.mitmproxy-macos.dist
- python313Packages.mitmproxy-rs
- python313Packages.mitmproxy-rs.dist

---

Error logs: `x86_64-darwin`

wapiti
<pre>        <textarea>
        </noscript>
        </body>
        </html>"""

>       assert get_context_list(html, "injection") == [
            {"non_exec_parent": "noscript", "parent": "textarea", "type": "comment"}
        ]
E       AssertionError: assert [{'non_exec_p...ype': 'text'}] == [{'non_exec_p...': 'comment'}]
E
E         At index 0 diff: {'type': 'text', 'parent': 'textarea', 'non_exec_parent': 'noscript'} != {'non_exec_parent': 'noscript', 'parent'...
E
E         ...Full output truncated (2 lines hidden), use '-vv' to show

tests/parsers/test_xss_utils.py:82: AssertionError
=========================== short test summary info ============================
FAILED tests/parsers/test_xss_utils.py::test_title_context - AssertionError: assert [{'non_exec_p...ype': 'text'}] == [{'non_exec_p...yp...
FAILED tests/parsers/test_xss_utils.py::test_noscript_context - assert [{'non_exec_p...ype': 'text'}] == [{'events': s...r': '"', ...}]
FAILED tests/parsers/test_xss_utils.py::test_comment_in_noscript_context - AssertionError: assert [{'non_exec_p...ype': 'text'}] == [{'non_exec_p...':...
================ 3 failed, 236 passed, 132 deselected in 15.77s ================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- wapiti
- wapiti.dist

  :white_check_mark: 14 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy-macos
- python312Packages.mitmproxy-macos.dist
- python312Packages.mitmproxy-rs
- python312Packages.mitmproxy-rs.dist
- python312Packages.mitmproxy.dist
- python313Packages.mitmproxy-macos
- python313Packages.mitmproxy-macos.dist
- python313Packages.mitmproxy-rs
- python313Packages.mitmproxy-rs.dist

---

Error logs: `aarch64-darwin`

wapiti
<pre>        <textarea>
        </noscript>
        </body>
        </html>"""

>       assert get_context_list(html, "injection") == [
            {"non_exec_parent": "noscript", "parent": "textarea", "type": "comment"}
        ]
E       AssertionError: assert [{'non_exec_p...ype': 'text'}] == [{'non_exec_p...': 'comment'}]
E
E         At index 0 diff: {'type': 'text', 'parent': 'textarea', 'non_exec_parent': 'noscript'} != {'non_exec_parent': 'noscript', 'parent'...
E
E         ...Full output truncated (2 lines hidden), use '-vv' to show

tests/parsers/test_xss_utils.py:82: AssertionError
=========================== short test summary info ============================
FAILED tests/parsers/test_xss_utils.py::test_title_context - AssertionError: assert [{'non_exec_p...ype': 'text'}] == [{'non_exec_p...yp...
FAILED tests/parsers/test_xss_utils.py::test_noscript_context - assert [{'non_exec_p...ype': 'text'}] == [{'events': s...r': '"', ...}]
FAILED tests/parsers/test_xss_utils.py::test_comment_in_noscript_context - AssertionError: assert [{'non_exec_p...ype': 'text'}] == [{'non_exec_p...':...
================ 3 failed, 236 passed, 132 deselected in 8.03s =================</pre>
