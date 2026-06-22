From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yaswfp: migrate to pyproject
Date: Mon, 22 Jun 2026 16:36:16 +0000
Message-ID: <534301.c4770621975@nixpkgs.nixlore.dev>
In-Reply-To: <534301@nixpkgs.nixlore.dev>
References: <534301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534301#issuecomment-4770621975
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 534301`
Commit: [`53352025a28da6a6ca3250baf98ec49776362853`](https://github.com/NixOS/nixpkgs/commit/53352025a28da6a6ca3250baf98ec49776362853) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53352025a28da6a6ca3250baf98ec49776362853..pull/534301/head))
Merge: [`71402e102d7ed9c6fbdfdf4d40fbfaa32a338579`](https://github.com/NixOS/nixpkgs/commit/71402e102d7ed9c6fbdfdf4d40fbfaa32a338579)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27967786732

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.yaswfp
- python313Packages.yaswfp.dist
- python314Packages.yaswfp
- python314Packages.yaswfp.dist
- wapiti
- wapiti.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.yaswfp
- python313Packages.yaswfp.dist
- python314Packages.yaswfp
- python314Packages.yaswfp.dist
- wapiti
- wapiti.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- wapiti
- wapiti.dist

  :white_check_mark: 4 packages built:

- python313Packages.yaswfp
- python313Packages.yaswfp.dist
- python314Packages.yaswfp
- python314Packages.yaswfp.dist

---

Error logs: `x86_64-darwin`

wapiti
<pre>../../../store/88nzyib71290zkqjc0nbaivljskvfqvw-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/flowfilter.py:642
  /nix/store/88nzyib71290zkqjc0nbaivljskvfqvw-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/flowfilter.py:642: PyparsingDeprecationWarning: &#x27;setParseAction&#x27; deprecated - use &#x27;set_parse_action&#x27;
    return expr.setParseAction(lambda x: FAnd(x) if len(x) != 1 else x)

../../../store/88nzyib71290zkqjc0nbaivljskvfqvw-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/flowfilter.py:664
  /nix/store/88nzyib71290zkqjc0nbaivljskvfqvw-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/flowfilter.py:664: PyparsingDeprecationWarning: &#x27;parseString&#x27; deprecated - use &#x27;parse_string&#x27;
    flt = bnf.parseString(s, parseAll=True)[0]

../../../store/jkqikc44g2br20n7hx2r5xy95qfqn9ci-python3.13-pyparsing-3.3.2/lib/python3.13/site-packages/pyparsing/util.py:466
  /nix/store/jkqikc44g2br20n7hx2r5xy95qfqn9ci-python3.13-pyparsing-3.3.2/lib/python3.13/site-packages/pyparsing/util.py:466: PyparsingDeprecationWarning: &#x27;parseAll&#x27; argument is deprecated, use &#x27;parse_all&#x27;
    return fn(self, *args, **kwargs)

../../../store/88nzyib71290zkqjc0nbaivljskvfqvw-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/command_lexer.py:24
  /nix/store/88nzyib71290zkqjc0nbaivljskvfqvw-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/command_lexer.py:24: PyparsingDeprecationWarning: &#x27;leaveWhitespace&#x27; deprecated - use &#x27;leave_whitespace&#x27;
    ).leaveWhitespace()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/web/test_explorer.py::test_explorer_for_non_existing_files - AssertionError: assert set() == {&#x27;http://127....0/target.php&#x27;}
========= 1 failed, 453 passed, 139 deselected, 40 warnings in 55.97s ==========</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- python313Packages.yaswfp
- python313Packages.yaswfp.dist
- python314Packages.yaswfp
- python314Packages.yaswfp.dist
- wapiti
- wapiti.dist
