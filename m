From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fromager: 0.71.0 -> 0.91.0; python3Packages.pypi-simple: init at 1.8.0; python3Packages.mailbits: init at 0.2.3
Date: Sun, 26 Apr 2026 20:49:07 +0000
Message-ID: <513528.c4322969396@nixpkgs.nixlore.dev>
In-Reply-To: <513528@nixpkgs.nixlore.dev>
References: <513528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513528#issuecomment-4322969396
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513528`
Commit: `477e06fc1c9918ae1a65b71083c7fa8236f34497`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- fromager
- fromager.dist

  :white_check_mark: 8 packages built:

- python313Packages.mailbits
- python313Packages.mailbits.dist
- python313Packages.pypi-simple
- python313Packages.pypi-simple.dist
- python314Packages.mailbits
- python314Packages.mailbits.dist
- python314Packages.pypi-simple
- python314Packages.pypi-simple.dist

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- fromager
- fromager.dist
- python313Packages.mailbits
- python313Packages.mailbits.dist
- python313Packages.pypi-simple
- python313Packages.pypi-simple.dist

  :white_check_mark: 4 packages built:

- python314Packages.mailbits
- python314Packages.mailbits.dist
- python314Packages.pypi-simple
- python314Packages.pypi-simple.dist

---
### `aarch64-darwin`

  :white_check_mark: 10 packages built:

- fromager
- fromager.dist
- python313Packages.mailbits
- python313Packages.mailbits.dist
- python313Packages.pypi-simple
- python313Packages.pypi-simple.dist
- python314Packages.mailbits
- python314Packages.mailbits.dist
- python314Packages.pypi-simple
- python314Packages.pypi-simple.dist

---

Error logs: `x86_64-linux`

fromager
<pre>  Caused by: dns error
  Caused by: failed to lookup address information: Temporary failure in name resolution
DEBUG Transient request failure for https://pypi.org/simple/hatchling/, retrying: error sending request for url (https://pypi.org/simple/hatchling/)
  Caused by: client error (Connect)
  Caused by: dns error
  Caused by: failed to lookup address information: Temporary failure in name resolution
DEBUG Transient request failure for https://pypi.org/simple/hatch-vcs/, retrying: error sending request for url (https://pypi.org/simple/hatch-vcs/)
  Caused by: client error (Connect)
  Caused by: dns error
  Caused by: failed to lookup address information: Temporary failure in name resolution
error: Request failed after 3 retries in 6.2s
  Caused by: Failed to fetch: `https://pypi.org/simple/hatch-vcs/`
  Caused by: error sending request for url (https://pypi.org/simple/hatch-vcs/)
  Caused by: client error (Connect)
  Caused by: dns error
  Caused by: failed to lookup address information: Temporary failure in name resolution
=========================== short test summary info ============================
FAILED tests/test_dependencies.py::test_get_build_backend_dependencies - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;pip&#x27;, &#x27;install&#x27;, &#x27;--verbose...
FAILED tests/test_dependencies.py::test_get_build_sdist_dependencies - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;pip&#x27;, &#x27;install&#x27;, &#x27;--verbose...
================== 2 failed, 492 passed, 2 skipped in 15.49s ===================</pre>
