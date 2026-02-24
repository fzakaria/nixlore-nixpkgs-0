From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backblaze-b2: fix build by relaxing docutils dependency
Date: Tue, 24 Feb 2026 13:42:57 +0000
Message-ID: <493623.c3951984954@nixpkgs.nixlore.dev>
In-Reply-To: <493623@nixpkgs.nixlore.dev>
References: <493623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493623#issuecomment-3951984954
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493623`
Commit: [`fc4696c43e73d0ce67646c5e37d96d209eb281e6`](https://github.com/NixOS/nixpkgs/commit/fc4696c43e73d0ce67646c5e37d96d209eb281e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc4696c43e73d0ce67646c5e37d96d209eb281e6..pull/493623/head))
Merge: [`19b0005277c0964e379b28413a6aece04bae1edf`](https://github.com/NixOS/nixpkgs/commit/19b0005277c0964e379b28413a6aece04bae1edf)

Logs: https://github.com/sedlund/nixpkgs-review-gha/actions/runs/22350688055

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- backblaze-b2
- backblaze-b2.dist

---

Error logs: `x86_64-linux`

backblaze-b2
<pre>    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
b2/_internal/_cli/autocomplete_cache.py:23: in &lt;module&gt;
    from b2._internal.arg_parser import DeprecatedActionMarker
b2/_internal/arg_parser.py:21: in &lt;module&gt;
    from rst2ansi import rst2ansi
/nix/store/68qgprkjz1ymn41lpifplh5mcpjb5y0y-python3.13-rst2ansi-0.1.5/lib/python3.13/site-packages/rst2ansi/__init__.py:31: in &lt;module&gt;
    from .visitor import Writer
/nix/store/68qgprkjz1ymn41lpifplh5mcpjb5y0y-python3.13-rst2ansi-0.1.5/lib/python3.13/site-packages/rst2ansi/visitor.py:27: in &lt;module&gt;
    from docutils.utils.error_reporting import SafeString
E   ModuleNotFoundError: No module named &#x27;docutils.utils.error_reporting&#x27;
=========================== short test summary info ============================
ERROR test/integration - ModuleNotFoundError: No module named &#x27;docutils.utils.error_reporting&#x27;
ERROR test/integration - ModuleNotFoundError: No module named &#x27;docutils.utils.error_reporting&#x27;
ERROR test/integration - ModuleNotFoundError: No module named &#x27;docutils.utils.error_reporting&#x27;
ERROR test/unit - ModuleNotFoundError: No module named &#x27;docutils.utils.error_reporting&#x27;
ERROR test/unit - ModuleNotFoundError: No module named &#x27;docutils.utils.error_reporting&#x27;
ERROR test/unit - ModuleNotFoundError: No module named &#x27;docutils.utils.error_reporting&#x27;
ERROR test/integration - ModuleNotFoundError: No module named &#x27;docutils.utils.error_reporting&#x27;
ERROR test/unit - ModuleNotFoundError: No module named &#x27;docutils.utils.error_reporting&#x27;
========================= 1 passed, 8 errors in 2.17s ==========================</pre>
