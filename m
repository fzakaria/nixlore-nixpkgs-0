From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cachier: unbreak
Date: Mon, 25 Aug 2025 19:22:12 +0000
Message-ID: <436852.c3221471552@nixpkgs.nixlore.dev>
In-Reply-To: <436852@nixpkgs.nixlore.dev>
References: <436852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436852#issuecomment-3221471552
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436852 --extra-nixpkgs-config '{  }'`
Commit: `8b3bd82828fe694c58176ab0c1c6d3d4167ab39c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.cachier
- python313Packages.cachier.dist

  :white_check_mark: 2 packages built:

- python312Packages.cachier
- python312Packages.cachier.dist

---

Error logs: `x86_64-linux`

python313Packages.cachier
<pre>    | pytest.PytestUnraisableExceptionWarning: Exception ignored in: <sqlite3.Connection object at 0x7fff8e9fd210>
    | Enable tracemalloc to get traceback where the object was allocated.
    | See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    +---------------- 4 ----------------
    | Traceback (most recent call last):
    |   File "/nix/store/ina921kfnpfyl4289painlhr3d3sag7x-python3.13-pygments-2.19.2/lib/python3.13/site-packages/pygments/regexopt.py", line 78, in regex_opt_inner
    |     for group in groupby(strings, lambda s: s[0] == first[0])) \
    |                  ~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | ResourceWarning: unclosed database in <sqlite3.Connection object at 0x7fff8e9fe3e0>
    |
    | The above exception was the direct cause of the following exception:
    |
    | Traceback (most recent call last):
    |   File "/nix/store/l9wxarvas1jpan9s1l0k1a5mx05g3qj6-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/unraisableexception.py", line 67, in collect_unraisable
    |     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    |     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | pytest.PytestUnraisableExceptionWarning: Exception ignored in: <sqlite3.Connection object at 0x7fff8e9fe3e0>
    | Enable tracemalloc to get traceback where the object was allocated.
    | See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    +------------------------------------</pre>
