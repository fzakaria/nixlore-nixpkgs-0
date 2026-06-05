From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.arpy: migrate to pyproject
Date: Fri, 05 Jun 2026 05:05:29 +0000
Message-ID: <528219.c4628400235@nixpkgs.nixlore.dev>
In-Reply-To: <528219@nixpkgs.nixlore.dev>
References: <528219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528219#issuecomment-4628400235
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528219`
Commit: [`3b9a214c60d49a3a40b456a53a70e485e220b38a`](https://github.com/NixOS/nixpkgs/commit/3b9a214c60d49a3a40b456a53a70e485e220b38a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b9a214c60d49a3a40b456a53a70e485e220b38a..pull/528219/head))
Merge: [`66ee1d70dbddaff306e69769dac5fee232abfa7e`](https://github.com/NixOS/nixpkgs/commit/66ee1d70dbddaff306e69769dac5fee232abfa7e)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26996049359

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- unblob
- unblob.dist

  :white_check_mark: 4 packages built:

- python313Packages.arpy
- python313Packages.arpy.dist
- python314Packages.arpy
- python314Packages.arpy.dist

---

Error logs: `x86_64-linux`

unblob
<pre>        finally:
            extractor.close()

        assert extractor.reports == []
        assert caught == []
&gt;       assert (tmp_path / &quot;extract&quot; / &quot;Vagrantfile&quot;).is_file()
E       AssertionError: assert False
E        +  where False = is_file()
E        +    where is_file = ((PosixPath(&#x27;/build/pytest-of-nixbld/pytest-0/test_extractall_ignores_gnu_ti0&#x27;) / &#x27;extract&#x27;) / &#x27;Vagrantfile&#x27;).is_file

tests/handlers/archive/test_tar.py:405: AssertionError
=============================== warnings summary ===============================
tests/test_handlers.py: 1364 warnings
  /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=1510) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/handlers/archive/test_tar.py::test_extractall_ignores_gnu_timestamp_prefix - AssertionError: assert False
= 1 failed, 1039 passed, 1 skipped, 4 deselected, 1364 warnings in 85.95s (0:01:25) =</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- unblob
- unblob.dist

  :white_check_mark: 4 packages built:

- python313Packages.arpy
- python313Packages.arpy.dist
- python314Packages.arpy
- python314Packages.arpy.dist

---

Error logs: `aarch64-linux`

unblob
<pre>        finally:
            extractor.close()

        assert extractor.reports == []
        assert caught == []
&gt;       assert (tmp_path / &quot;extract&quot; / &quot;Vagrantfile&quot;).is_file()
E       AssertionError: assert False
E        +  where False = is_file()
E        +    where is_file = ((PosixPath(&#x27;/build/pytest-of-nixbld/pytest-0/test_extractall_ignores_gnu_ti0&#x27;) / &#x27;extract&#x27;) / &#x27;Vagrantfile&#x27;).is_file

tests/handlers/archive/test_tar.py:405: AssertionError
=============================== warnings summary ===============================
tests/test_handlers.py: 1364 warnings
  /nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=1511) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/handlers/archive/test_tar.py::test_extractall_ignores_gnu_timestamp_prefix - AssertionError: assert False
= 1 failed, 1039 passed, 1 skipped, 4 deselected, 1364 warnings in 83.29s (0:01:23) =</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- unblob
- unblob.dist

  :white_check_mark: 4 packages built:

- python313Packages.arpy
- python313Packages.arpy.dist
- python314Packages.arpy
- python314Packages.arpy.dist

---

Error logs: `x86_64-darwin`

unblob
<pre>        finally:
            extractor.close()

        assert extractor.reports == []
        assert caught == []
&gt;       assert (tmp_path / &quot;extract&quot; / &quot;Vagrantfile&quot;).is_file()
E       AssertionError: assert False
E        +  where False = is_file()
E        +    where is_file = ((PosixPath(&#x27;/nix/build/nix-6677-357396901/pytest-of-_nixbld2/pytest-0/test_extractall_ignores_gnu_ti0&#x27;) / &#x27;extract&#x27;) / &#x27;Vagrantfile&#x27;).is_file

tests/handlers/archive/test_tar.py:405: AssertionError
=============================== warnings summary ===============================
tests/test_handlers.py: 1017 warnings
  /nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=12795) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/handlers/archive/test_tar.py::test_extractall_ignores_gnu_timestamp_prefix - AssertionError: assert False
= 1 failed, 1034 passed, 6 skipped, 4 deselected, 1017 warnings in 228.09s (0:03:48) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- unblob
- unblob.dist

  :white_check_mark: 4 packages built:

- python313Packages.arpy
- python313Packages.arpy.dist
- python314Packages.arpy
- python314Packages.arpy.dist

---

Error logs: `aarch64-darwin`

unblob
<pre>        finally:
            extractor.close()

        assert extractor.reports == []
        assert caught == []
&gt;       assert (tmp_path / &quot;extract&quot; / &quot;Vagrantfile&quot;).is_file()
E       AssertionError: assert False
E        +  where False = is_file()
E        +    where is_file = ((PosixPath(&#x27;/nix/build/nix-9617-2653648747/pytest-of-_nixbld1/pytest-0/test_extractall_ignores_gnu_ti0&#x27;) / &#x27;extract&#x27;) / &#x27;Vagrantfile&#x27;).is_file

tests/handlers/archive/test_tar.py:405: AssertionError
=============================== warnings summary ===============================
tests/test_handlers.py: 1017 warnings
  /nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=12307) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/handlers/archive/test_tar.py::test_extractall_ignores_gnu_timestamp_prefix - AssertionError: assert False
=== 1 failed, 1034 passed, 6 skipped, 4 deselected, 1017 warnings in 54.59s ====</pre>
