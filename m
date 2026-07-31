From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dep-scan: 6.2.0 -> 6.3.0
Date: Fri, 31 Jul 2026 06:54:25 +0000
Message-ID: <547468.c5140189639@nixpkgs.nixlore.dev>
In-Reply-To: <547468@nixpkgs.nixlore.dev>
References: <547468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547468#issuecomment-5140189639
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#547468](https://github.com/NixOS/nixpkgs/pull/547468)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 547468`
Commit: [`0412fc9c68a8e2a7a75a66751f5d7eec7295a4e9`](https://github.com/NixOS/nixpkgs/commit/0412fc9c68a8e2a7a75a66751f5d7eec7295a4e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0412fc9c68a8e2a7a75a66751f5d7eec7295a4e9..pull/547468/head))
Merge: [`1ea2b2f86260ecb4eed09d93615a324cfc988c35`](https://github.com/NixOS/nixpkgs/commit/1ea2b2f86260ecb4eed09d93615a324cfc988c35)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/30610586255

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- dep-scan
- dep-scan.dist
- python313Packages.ds-analysis-lib
- python313Packages.ds-analysis-lib.dist
- python313Packages.ds-reporting-lib
- python313Packages.ds-reporting-lib.dist
- python313Packages.ds-server-lib
- python313Packages.ds-server-lib.dist
- python313Packages.ds-xbom-lib
- python313Packages.ds-xbom-lib.dist
- python314Packages.ds-analysis-lib
- python314Packages.ds-analysis-lib.dist
- python314Packages.ds-reporting-lib
- python314Packages.ds-reporting-lib.dist
- python314Packages.ds-server-lib
- python314Packages.ds-server-lib.dist
- python314Packages.ds-xbom-lib
- python314Packages.ds-xbom-lib.dist

---
### `aarch64-linux`

  :white_check_mark: 18 packages built:

- dep-scan
- dep-scan.dist
- python313Packages.ds-analysis-lib
- python313Packages.ds-analysis-lib.dist
- python313Packages.ds-reporting-lib
- python313Packages.ds-reporting-lib.dist
- python313Packages.ds-server-lib
- python313Packages.ds-server-lib.dist
- python313Packages.ds-xbom-lib
- python313Packages.ds-xbom-lib.dist
- python314Packages.ds-analysis-lib
- python314Packages.ds-analysis-lib.dist
- python314Packages.ds-reporting-lib
- python314Packages.ds-reporting-lib.dist
- python314Packages.ds-server-lib
- python314Packages.ds-server-lib.dist
- python314Packages.ds-xbom-lib
- python314Packages.ds-xbom-lib.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- dep-scan
- dep-scan.dist
- python314Packages.ds-analysis-lib
- python314Packages.ds-analysis-lib.dist
- python314Packages.ds-server-lib
- python314Packages.ds-server-lib.dist

  :white_check_mark: 12 packages built:

- python313Packages.ds-analysis-lib
- python313Packages.ds-analysis-lib.dist
- python313Packages.ds-reporting-lib
- python313Packages.ds-reporting-lib.dist
- python313Packages.ds-server-lib
- python313Packages.ds-server-lib.dist
- python313Packages.ds-xbom-lib
- python313Packages.ds-xbom-lib.dist
- python314Packages.ds-reporting-lib
- python314Packages.ds-reporting-lib.dist
- python314Packages.ds-xbom-lib
- python314Packages.ds-xbom-lib.dist

---

Error logs: `aarch64-darwin`

python314Packages.ds-analysis-lib
<pre>                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_reachability.py:538:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

path = &#x27;/tmp/_r3c_test_5.json&#x27;
text = &#x27;[{&quot;tags&quot;: &quot;a, b, c&quot;, &quot;nested&quot;: {&quot;x&quot;: 1, &quot;y&quot;: [1, 2, 3]}}, {&quot;id&quot;: 2}]&#x27;

    def _write_raw(path, text):
&gt;       with open(path, mode=&quot;w&quot;, encoding=&quot;utf-8&quot;) as fp:
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       PermissionError: [Errno 13] Permission denied: &#x27;/tmp/_r3c_test_5.json&#x27;

tests/test_reachability.py:508: PermissionError
=========================== short test summary info ============================
FAILED tests/test_reachability.py::test_iter_json_list_yields_each_element - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/_r3c_test_1.json&#x27;
FAILED tests/test_reachability.py::test_iter_json_list_tolerates_whitespace_between_elements - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/_r3c_test_2.json&#x27;
FAILED tests/test_reachability.py::test_iter_json_list_empty_list_yields_nothing - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/_r3c_test_3.json&#x27;
FAILED tests/test_reachability.py::test_iter_json_list_handles_nested_objects_and_strings_with_commas - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/_r3c_test_5.json&#x27;
=================== 4 failed, 256 passed, 2 skipped in 2.24s ===================</pre>
