From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] localstack: 4.13.0 -> 2026.8.2
Date: Sat, 05 Dec 2026 14:43:51 +0000
Message-ID: <582741.c7439815145@nixpkgs.nixlore.dev>
In-Reply-To: <582741@nixpkgs.nixlore.dev>
References: <582741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582741#issuecomment-7439815145
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582741`
Commit: `19778ac43cfcfbb501f5720a23912520283e5f07`

---
### `x86_64-linux`

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- python313Packages.localstack-ext
- python314Packages.localstack-ext

  ❌ 3 packages failed to build:

- python313Packages.plux
- python314Packages.plux
- localstack

---

python313Packages.plux
<pre>  × installing build dependencies did not run successfully.
  │ exit code: 1
  ╰─&gt; [7 lines of output]
      WARNING: Retrying (Retry(total=4, connect=None, read=None, redirect=None, status=None)) after connection broken by &#x27;NameResolutionError(&quot;HTTPSConnection(host=&#x27;pypi.org&#x27;, port=443): Failed to resolve &#x27;pypi.org&#x27; ([Errno -3] Temporary failure in name resolution)&quot;)&#x27;: /simple/hatchling/
      WARNING: Retrying (Retry(total=3, connect=None, read=None, redirect=None, status=None)) after connection broken by &#x27;NameResolutionError(&quot;HTTPSConnection(host=&#x27;pypi.org&#x27;, port=443): Failed to resolve &#x27;pypi.org&#x27; ([Errno -3] Temporary failure in name resolution)&quot;)&#x27;: /simple/hatchling/
      WARNING: Retrying (Retry(total=2, connect=None, read=None, redirect=None, status=None)) after connection broken by &#x27;NameResolutionError(&quot;HTTPSConnection(host=&#x27;pypi.org&#x27;, port=443): Failed to resolve &#x27;pypi.org&#x27; ([Errno -3] Temporary failure in name resolution)&quot;)&#x27;: /simple/hatchling/
      WARNING: Retrying (Retry(total=1, connect=None, read=None, redirect=None, status=None)) after connection broken by &#x27;NameResolutionError(&quot;HTTPSConnection(host=&#x27;pypi.org&#x27;, port=443): Failed to resolve &#x27;pypi.org&#x27; ([Errno -3] Temporary failure in name resolution)&quot;)&#x27;: /simple/hatchling/
      WARNING: Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by &#x27;NameResolutionError(&quot;HTTPSConnection(host=&#x27;pypi.org&#x27;, port=443): Failed to resolve &#x27;pypi.org&#x27; ([Errno -3] Temporary failure in name resolution)&quot;)&#x27;: /simple/hatchling/
      ERROR: Could not find a version that satisfies the requirement hatchling (from versions: none)
      ERROR: No matching distribution found for hatchling
      [end of output]

  note: This error originates from a subprocess, and is likely not a problem with pip.
ERROR: Failed to build &#x27;file:///build/pytest-of-nixbld/pytest-0/test_entrypoints_manual_build_0/namespace_package.8977bad5&#x27; when installing build dependencies
=========================== short test summary info ============================
FAILED tests/cli/test_entrypoints.py::test_entrypoints_with_manual_build_mode - SystemExit: 1
FAILED tests/cli/test_hatchling.py::test_discover_with_ini_output - subprocess.CalledProcessError: Command &#x27;[PosixPath(&#x27;/build/pytest-of-nixbld...
FAILED tests/cli/test_hatchling.py::test_discover_with_ini_output_namespace_package - subprocess.CalledProcessError: Command &#x27;[PosixPath(&#x27;/build/pytest-of-nixbld...
FAILED tests/cli/test_hatchling.py::test_entrypoints_manual_build_mode - subprocess.CalledProcessError: Command &#x27;[PosixPath(&#x27;/build/pytest-of-nixbld...
================= 4 failed, 42 passed, 1 deselected in 42.91s ==================</pre>

python314Packages.plux
<pre>      WARNING: Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by &#x27;NameResolutionError(&quot;HTTPSConnection(host=&#x27;pypi.org&#x27;, port=443): Failed to resolve &#x27;pypi.org&#x27; ([Errno -3] Temporary failure in name resolution)&quot;)&#x27;: /simple/hatchling/
      ERROR: Could not find a version that satisfies the requirement hatchling (from versions: none)
      ERROR: No matching distribution found for hatchling
      [end of output]

  note: This error originates from a subprocess, and is likely not a problem with pip.
ERROR: Failed to build &#x27;file:///build/pytest-of-nixbld/pytest-0/test_entrypoints_manual_build_0/namespace_package.85846452&#x27; when installing build dependencies
=============================== warnings summary ===============================
tests/cli/test_discover.py: 6 warnings
tests/cli/test_entrypoints.py: 9 warnings
  /build/source/plux/cli/cli.py:156: PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
    type=argparse.FileType(&quot;w&quot;),

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/cli/test_entrypoints.py::test_entrypoints_with_manual_build_mode - SystemExit: 1
FAILED tests/cli/test_hatchling.py::test_discover_with_ini_output - subprocess.CalledProcessError: Command &#x27;[PosixPath(&#x27;/build/pytest-of-nixbld...
FAILED tests/cli/test_hatchling.py::test_discover_with_ini_output_namespace_package - subprocess.CalledProcessError: Command &#x27;[PosixPath(&#x27;/build/pytest-of-nixbld...
FAILED tests/cli/test_hatchling.py::test_entrypoints_manual_build_mode - subprocess.CalledProcessError: Command &#x27;[PosixPath(&#x27;/build/pytest-of-nixbld...
=========== 4 failed, 42 passed, 1 deselected, 15 warnings in 44.59s ===========</pre>
