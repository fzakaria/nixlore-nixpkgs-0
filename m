From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bpf-linker: 0.9.14 -> 0.9.15, run tests
Date: Wed, 27 Aug 2025 13:46:26 +0000
Message-ID: <437159.c3228280109@nixpkgs.nixlore.dev>
In-Reply-To: <437159@nixpkgs.nixlore.dev>
References: <437159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437159#issuecomment-3228280109
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437159`
Commit: [`751ca4050af6445a90ad7d201cbd312826f241f9`](https://github.com/NixOS/nixpkgs/commit/751ca4050af6445a90ad7d201cbd312826f241f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/751ca4050af6445a90ad7d201cbd312826f241f9..pull/437159/head))
Merge: [`94a3a93ab61018c30e6ab1f2a44ec0cd1e967745`](https://github.com/NixOS/nixpkgs/commit/94a3a93ab61018c30e6ab1f2a44ec0cd1e967745)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17268045062

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- wapiti
- wapiti.dist

  :white_check_mark: 16 packages built:

- bpf-linker
- btfdump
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
================ 3 failed, 239 passed, 133 deselected in 12.54s ================</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- wapiti
- wapiti.dist

  :white_check_mark: 16 packages built:

- bpf-linker
- btfdump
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
================ 3 failed, 239 passed, 133 deselected in 11.96s ================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- bpf-linker
- btfdump

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- bpf-linker
- btfdump
