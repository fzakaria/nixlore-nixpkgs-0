From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bpf-linker: 0.9.14 -> 0.9.15, run tests
Date: Wed, 27 Aug 2025 13:29:30 +0000
Message-ID: <437159.c3228219582@nixpkgs.nixlore.dev>
In-Reply-To: <437159@nixpkgs.nixlore.dev>
References: <437159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437159#issuecomment-3228219582
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437159`
Commit: [`1a9a50efb1042099917b6e6561c473367a5b828f`](https://github.com/NixOS/nixpkgs/commit/1a9a50efb1042099917b6e6561c473367a5b828f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a9a50efb1042099917b6e6561c473367a5b828f..pull/437159/head))
Merge: [`bfa5d74dff16175dac8e5a8963488c0873a3d2d2`](https://github.com/NixOS/nixpkgs/commit/bfa5d74dff16175dac8e5a8963488c0873a3d2d2)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17267658286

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
================ 3 failed, 239 passed, 133 deselected in 13.08s ================</pre>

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
================ 3 failed, 239 passed, 133 deselected in 10.92s ================</pre>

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
