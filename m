From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cachier: unbreak
Date: Mon, 25 Aug 2025 22:47:49 +0000
Message-ID: <436852.c3221967187@nixpkgs.nixlore.dev>
In-Reply-To: <436852@nixpkgs.nixlore.dev>
References: <436852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436852#issuecomment-3221967187
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436852`
Commit: `8b3bd82828fe694c58176ab0c1c6d3d4167ab39c`

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python313Packages.cachier
- python313Packages.cachier.dist

  :white_check_mark: 2 packages built:

- python312Packages.cachier
- python312Packages.cachier.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.cachier
- python313Packages.cachier.dist

  :white_check_mark: 2 packages built:

- python312Packages.cachier
- python312Packages.cachier.dist

---

Error logs: `x86_64-darwin`

python313Packages.cachier
<pre>    |     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    |     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | pytest.PytestUnraisableExceptionWarning: Exception ignored in: <sqlite3.Connection object at 0x164de7100>
    | Enable tracemalloc to get traceback where the object was allocated.
    | See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    +---------------- 3 ----------------
    | Traceback (most recent call last):
    |   File "<frozen genericpath>", line 113, in commonprefix
    | ResourceWarning: unclosed database in <sqlite3.Connection object at 0x164de56c0>
    |
    | The above exception was the direct cause of the following exception:
    |
    | Traceback (most recent call last):
    |   File "/nix/store/4li3hfhl4bk4005dmbfilvg4z9n84zzi-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/unraisableexception.py", line 67, in collect_unraisable
    |     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    |     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | pytest.PytestUnraisableExceptionWarning: Exception ignored in: <sqlite3.Connection object at 0x164de56c0>
    | Enable tracemalloc to get traceback where the object was allocated.
    | See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    +------------------------------------</pre>

---

Error logs: `aarch64-darwin`

python313Packages.cachier
<pre>    | pytest.PytestUnraisableExceptionWarning: Exception ignored in: <sqlite3.Connection object at 0x10b86d300>
    | Enable tracemalloc to get traceback where the object was allocated.
    | See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    +---------------- 4 ----------------
    | Traceback (most recent call last):
    |   File "/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/re/_parser.py", line 175, in append
    |     def append(self, code):
    |
    | ResourceWarning: unclosed database in <sqlite3.Connection object at 0x10b7ec6d0>
    |
    | The above exception was the direct cause of the following exception:
    |
    | Traceback (most recent call last):
    |   File "/nix/store/vps9w9l13yg2nab5d1mi5a819zbn15xn-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/unraisableexception.py", line 67, in collect_unraisable
    |     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    |     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | pytest.PytestUnraisableExceptionWarning: Exception ignored in: <sqlite3.Connection object at 0x10b7ec6d0>
    | Enable tracemalloc to get traceback where the object was allocated.
    | See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    +------------------------------------</pre>
