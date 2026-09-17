From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.anthropic: 0.109.1 -> 1.6.0
Date: Thu, 17 Sep 2026 21:30:38 +0000
Message-ID: <564043.c5721509383@nixpkgs.nixlore.dev>
In-Reply-To: <564043@nixpkgs.nixlore.dev>
References: <564043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564043#issuecomment-5721509383
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564043 --package python313Packages.anthropic --package python314Packages.anthropic`
Commit: `097040f7e12a8c02b59e2f016b62c8a028aa5df2`

---
### `x86_64-linux`

  ✅ 2 packages built:

- python314Packages.anthropic
- python313Packages.anthropic

---
### `aarch64-linux`

  ✅ 2 packages built:

- python314Packages.anthropic
- python313Packages.anthropic

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python314Packages.anthropic
- python313Packages.anthropic

---

python314Packages.anthropic
<pre>__________________ test_resolve_path_absolute_inside_workdir ___________________
[gw1] darwin -- Python 3.14.7 /nix/store/4l8r0s2r5fna7src82b5fc2hixdvfyw0-python3-3.14.7/bin/python3.14
tests/lib/tools/test_agent_toolset.py:74: in test_resolve_path_absolute_inside_workdir
    with pytest.raises(ValueError, match=&quot;outside the session&#x27;s working directory&quot;):
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AssertionError: Regex pattern did not match.
E     Expected regex: &quot;outside the session&#x27;s working directory&quot;
E     Actual message: &quot;path &#x27;/etc/passwd&#x27;: permission denied&quot;
__________ test_resolve_path_symlink_out_of_allowed_root_is_rejected ___________
[gw1] darwin -- Python 3.14.7 /nix/store/4l8r0s2r5fna7src82b5fc2hixdvfyw0-python3-3.14.7/bin/python3.14
tests/lib/tools/test_agent_toolset.py:170: in test_resolve_path_symlink_out_of_allowed_root_is_rejected
    with pytest.raises(ValueError, match=&quot;outside the session&#x27;s working directory and its other permitted directories&quot;):
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AssertionError: Regex pattern did not match.
E     Expected regex: &quot;outside the session&#x27;s working directory and its other permitted directories&quot;
E     Actual message: &quot;path &#x27;/nix/var/nix/builds/nix-85713-2383868613/pytest-of-_nixbld1/pytest-0/popen-gw1/test_resolve_path_symlink_out_0/mount/leak&#x27;: permission denied&quot;
=========================== short test summary info ============================
FAILED tests/lib/tools/test_agent_toolset.py::test_resolve_path_absolute_inside_workdir - AssertionError: Regex pattern did not match.
FAILED tests/lib/tools/test_agent_toolset.py::test_resolve_path_symlink_out_of_allowed_root_is_rejected - AssertionError: Regex pattern did not match.
============ 2 failed, 1989 passed, 7 skipped, 1 xfailed in 30.82s =============</pre>

python313Packages.anthropic
<pre>__________________ test_resolve_path_absolute_inside_workdir ___________________
[gw3] darwin -- Python 3.13.15 /nix/store/y5cgjdmf3mw3xdh6hamdgx0v8q0aiffs-python3-3.13.15/bin/python3.13
tests/lib/tools/test_agent_toolset.py:74: in test_resolve_path_absolute_inside_workdir
    with pytest.raises(ValueError, match=&quot;outside the session&#x27;s working directory&quot;):
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AssertionError: Regex pattern did not match.
E     Expected regex: &quot;outside the session&#x27;s working directory&quot;
E     Actual message: &quot;path &#x27;/etc/passwd&#x27;: permission denied&quot;
__________ test_resolve_path_symlink_out_of_allowed_root_is_rejected ___________
[gw3] darwin -- Python 3.13.15 /nix/store/y5cgjdmf3mw3xdh6hamdgx0v8q0aiffs-python3-3.13.15/bin/python3.13
tests/lib/tools/test_agent_toolset.py:170: in test_resolve_path_symlink_out_of_allowed_root_is_rejected
    with pytest.raises(ValueError, match=&quot;outside the session&#x27;s working directory and its other permitted directories&quot;):
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AssertionError: Regex pattern did not match.
E     Expected regex: &quot;outside the session&#x27;s working directory and its other permitted directories&quot;
E     Actual message: &quot;path &#x27;/nix/var/nix/builds/nix-12166-1607374142/pytest-of-_nixbld1/pytest-0/popen-gw3/test_resolve_path_symlink_out_0/mount/leak&#x27;: permission denied&quot;
=========================== short test summary info ============================
FAILED tests/lib/tools/test_agent_toolset.py::test_resolve_path_absolute_inside_workdir - AssertionError: Regex pattern did not match.
FAILED tests/lib/tools/test_agent_toolset.py::test_resolve_path_symlink_out_of_allowed_root_is_rejected - AssertionError: Regex pattern did not match.
============ 2 failed, 1986 passed, 10 skipped, 1 xfailed in 19.75s ============</pre>
