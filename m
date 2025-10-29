From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fromager: 0.59.0 -> 0.68.1; fix tests
Date: Wed, 29 Oct 2025 12:27:15 +0000
Message-ID: <456645.c3461255229@nixpkgs.nixlore.dev>
In-Reply-To: <456645@nixpkgs.nixlore.dev>
References: <456645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456645#issuecomment-3461255229
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 456645`
Commit: `395c315b199be03e53f340afc27ed638858c3673`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- fromager
- fromager.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- fromager
- fromager.dist

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- fromager
- fromager.dist

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- fromager
- fromager.dist

---

Error logs: `x86_64-linux`

fromager
<pre>DEBUG Transient request failure for https://pypi.org/simple/hatch-vcs/, retrying: error sending request for url (https://pypi.org/simple/hatch-vcs/)
  Caused by: client error (Connect)
  Caused by: dns error
  Caused by: failed to lookup address information: Temporary failure in name resolution
DEBUG Transient request failure for https://pypi.org/simple/hatchling/, retrying: error sending request for url (https://pypi.org/simple/hatchling/)
  Caused by: client error (Connect)
  Caused by: dns error
  Caused by: failed to lookup address information: Temporary failure in name resolution
DEBUG Released lock at `/build/pytest-of-nixbld/pytest-0/test_get_build_sdist_dependenc0/build-3.13.8/.lock`
DEBUG Released lock at `/build/pytest-of-nixbld/pytest-0/test_get_build_sdist_dependenc0/work-dir/uv-cache/.lock`
error: Failed to fetch: `https://pypi.org/simple/hatchling/`
  Caused by: Request failed after 3 retries
  Caused by: error sending request for url (https://pypi.org/simple/hatchling/)
  Caused by: client error (Connect)
  Caused by: dns error
  Caused by: failed to lookup address information: Temporary failure in name resolution
=========================== short test summary info ============================
FAILED tests/test_dependencies.py::test_get_build_backend_dependencies - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;pip&#x27;, &#x27;install&#x27;, &#x27;--verbose...
FAILED tests/test_dependencies.py::test_get_build_sdist_dependencies - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;pip&#x27;, &#x27;install&#x27;, &#x27;--verbose...
=================== 2 failed, 283 passed, 1 skipped in 9.28s ===================</pre>

---

Error logs: `aarch64-linux`

fromager
<pre>DEBUG Transient request failure for https://pypi.org/simple/hatch-vcs/, retrying: error sending request for url (https://pypi.org/simple/hatch-vcs/)
  Caused by: client error (Connect)
  Caused by: dns error
  Caused by: failed to lookup address information: Temporary failure in name resolution
DEBUG Transient request failure for https://pypi.org/simple/hatchling/, retrying: error sending request for url (https://pypi.org/simple/hatchling/)
  Caused by: client error (Connect)
  Caused by: dns error
  Caused by: failed to lookup address information: Temporary failure in name resolution
DEBUG Released lock at `/build/pytest-of-nixbld/pytest-0/test_get_build_sdist_dependenc0/build-3.13.8/.lock`
DEBUG Released lock at `/build/pytest-of-nixbld/pytest-0/test_get_build_sdist_dependenc0/work-dir/uv-cache/.lock`
error: Failed to fetch: `https://pypi.org/simple/hatchling/`
  Caused by: Request failed after 3 retries
  Caused by: error sending request for url (https://pypi.org/simple/hatchling/)
  Caused by: client error (Connect)
  Caused by: dns error
  Caused by: failed to lookup address information: Temporary failure in name resolution
=========================== short test summary info ============================
FAILED tests/test_dependencies.py::test_get_build_backend_dependencies - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;pip&#x27;, &#x27;install&#x27;, &#x27;--verbose...
FAILED tests/test_dependencies.py::test_get_build_sdist_dependencies - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;pip&#x27;, &#x27;install&#x27;, &#x27;--verbose...
================== 2 failed, 283 passed, 1 skipped in 10.63s ===================</pre>
