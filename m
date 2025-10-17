From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.python-whois: 0.9.5 -> 0.9.6
Date: Fri, 17 Oct 2025 13:08:40 +0000
Message-ID: <452894.c3415558844@nixpkgs.nixlore.dev>
In-Reply-To: <452894@nixpkgs.nixlore.dev>
References: <452894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452894#issuecomment-3415558844
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452894`
Commit: [`eebcf391bfb21ee19179758a8c2391a1ad20649b`](https://github.com/NixOS/nixpkgs/commit/eebcf391bfb21ee19179758a8c2391a1ad20649b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eebcf391bfb21ee19179758a8c2391a1ad20649b..pull/452894/head))
Merge: [`48700a6ec84dd28245dd9fbb67c66171c9c70132`](https://github.com/NixOS/nixpkgs/commit/48700a6ec84dd28245dd9fbb67c66171c9c70132)

Logs: https://github.com/thiagokokada/nixpkgs-review-gha/actions/runs/18593460059

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- baddns
- baddns.dist

  :white_check_mark: 7 packages built:

- offensive-azure
- offensive-azure.dist
- python312Packages.python-whois
- python312Packages.python-whois.dist
- python313Packages.python-whois
- python313Packages.python-whois.dist
- tests.pkgs-lib

---

Error logs: `x86_64-linux`

baddns
<pre>        else:
            registered_domain = ext.registered_domain
        log.debug(f&quot;Extracted base domain [{registered_domain}] from [{self.target}]&quot;)
        log.debug(f&quot;Submitting WHOIS query for {registered_domain}&quot;)
        try:
            w = await asyncio.to_thread(whois.whois, registered_domain, quiet=True)
            log.debug(f&quot;Got response to whois request for {registered_domain}&quot;)
            self.whois_result = {&quot;type&quot;: &quot;response&quot;, &quot;data&quot;: w}
&gt;       except whois.parser.PywhoisError as e:
               ^^^^^^^^^^^^^^^^^^^^^^^^^
E       AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;

/build/source/baddns/lib/whoismanager.py:28: AttributeError
=========================== short test summary info ============================
FAILED tests/cli_test.py::test_cli_cname_nxdomain - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
FAILED tests/references_test.py::test_references_direct_js - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
FAILED tests/references_test.py::test_references_direct_css - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
FAILED tests/references_test.py::test_references_direct_csp - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
FAILED tests/references_test.py::test_references_direct_cors - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
================= 5 failed, 30 passed, 10 deselected in 0.95s ==================</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- baddns
- baddns.dist

  :white_check_mark: 7 packages built:

- offensive-azure
- offensive-azure.dist
- python312Packages.python-whois
- python312Packages.python-whois.dist
- python313Packages.python-whois
- python313Packages.python-whois.dist
- tests.pkgs-lib

---

Error logs: `aarch64-linux`

baddns
<pre>        else:
            registered_domain = ext.registered_domain
        log.debug(f&quot;Extracted base domain [{registered_domain}] from [{self.target}]&quot;)
        log.debug(f&quot;Submitting WHOIS query for {registered_domain}&quot;)
        try:
            w = await asyncio.to_thread(whois.whois, registered_domain, quiet=True)
            log.debug(f&quot;Got response to whois request for {registered_domain}&quot;)
            self.whois_result = {&quot;type&quot;: &quot;response&quot;, &quot;data&quot;: w}
&gt;       except whois.parser.PywhoisError as e:
               ^^^^^^^^^^^^^^^^^^^^^^^^^
E       AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;

/build/source/baddns/lib/whoismanager.py:28: AttributeError
=========================== short test summary info ============================
FAILED tests/cli_test.py::test_cli_cname_nxdomain - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
FAILED tests/references_test.py::test_references_direct_js - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
FAILED tests/references_test.py::test_references_direct_css - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
FAILED tests/references_test.py::test_references_direct_csp - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
FAILED tests/references_test.py::test_references_direct_cors - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
================= 5 failed, 30 passed, 10 deselected in 0.77s ==================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- baddns
- baddns.dist

  :white_check_mark: 7 packages built:

- offensive-azure
- offensive-azure.dist
- python312Packages.python-whois
- python312Packages.python-whois.dist
- python313Packages.python-whois
- python313Packages.python-whois.dist
- tests.pkgs-lib

---

Error logs: `x86_64-darwin`

baddns
<pre>        else:
            registered_domain = ext.registered_domain
        log.debug(f&quot;Extracted base domain [{registered_domain}] from [{self.target}]&quot;)
        log.debug(f&quot;Submitting WHOIS query for {registered_domain}&quot;)
        try:
            w = await asyncio.to_thread(whois.whois, registered_domain, quiet=True)
            log.debug(f&quot;Got response to whois request for {registered_domain}&quot;)
            self.whois_result = {&quot;type&quot;: &quot;response&quot;, &quot;data&quot;: w}
&gt;       except whois.parser.PywhoisError as e:
               ^^^^^^^^^^^^^^^^^^^^^^^^^
E       AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;

/nix/build/nix-5769-2378733609/source/baddns/lib/whoismanager.py:28: AttributeError
=========================== short test summary info ============================
FAILED tests/cli_test.py::test_cli_cname_nxdomain - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
FAILED tests/references_test.py::test_references_direct_js - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
FAILED tests/references_test.py::test_references_direct_css - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
FAILED tests/references_test.py::test_references_direct_csp - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
FAILED tests/references_test.py::test_references_direct_cors - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
================= 5 failed, 30 passed, 10 deselected in 1.15s ==================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- baddns
- baddns.dist

  :white_check_mark: 7 packages built:

- offensive-azure
- offensive-azure.dist
- python312Packages.python-whois
- python312Packages.python-whois.dist
- python313Packages.python-whois
- python313Packages.python-whois.dist
- tests.pkgs-lib

---

Error logs: `aarch64-darwin`

baddns
<pre>        else:
            registered_domain = ext.registered_domain
        log.debug(f&quot;Extracted base domain [{registered_domain}] from [{self.target}]&quot;)
        log.debug(f&quot;Submitting WHOIS query for {registered_domain}&quot;)
        try:
            w = await asyncio.to_thread(whois.whois, registered_domain, quiet=True)
            log.debug(f&quot;Got response to whois request for {registered_domain}&quot;)
            self.whois_result = {&quot;type&quot;: &quot;response&quot;, &quot;data&quot;: w}
&gt;       except whois.parser.PywhoisError as e:
               ^^^^^^^^^^^^^^^^^^^^^^^^^
E       AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;

/nix/build/nix-6493-3262421914/source/baddns/lib/whoismanager.py:28: AttributeError
=========================== short test summary info ============================
FAILED tests/cli_test.py::test_cli_cname_nxdomain - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
FAILED tests/references_test.py::test_references_direct_js - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
FAILED tests/references_test.py::test_references_direct_css - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
FAILED tests/references_test.py::test_references_direct_csp - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
FAILED tests/references_test.py::test_references_direct_cors - AttributeError: module &#x27;whois.parser&#x27; has no attribute &#x27;PywhoisError&#x27;
================= 5 failed, 30 passed, 10 deselected in 0.56s ==================</pre>
