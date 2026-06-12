From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kafka-python: re-init at 2.3.2
Date: Fri, 12 Jun 2026 17:58:29 +0000
Message-ID: <441688.c4693912305@nixpkgs.nixlore.dev>
In-Reply-To: <441688@nixpkgs.nixlore.dev>
References: <441688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441688#issuecomment-4693912305
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441688`
Commit: `14d939baeb551fa9b592f640c9e62ea02e3e2dea`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- python313Packages.pytest-kafka
- python313Packages.swh-export
- python314Packages.pytest-kafka
- python314Packages.swh-export
- swh

  :white_check_mark: 2 packages built:

- python313Packages.kafka-python
- python314Packages.kafka-python

---

python313Packages.pytest-kafka
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1395, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/8cvzgcfcbq3c11nkj21idcdqj3frlim7-python3.13-pytest-kafka-0.8.1/lib/python3.13/site-packages/pytest_kafka/__init__.py&quot;, line 2, in &lt;module&gt;
    from pytest_kafka._factories import (
    ...&lt;2 lines&gt;...
    )
  File &quot;/nix/store/8cvzgcfcbq3c11nkj21idcdqj3frlim7-python3.13-pytest-kafka-0.8.1/lib/python3.13/site-packages/pytest_kafka/_factories.py&quot;, line 13, in &lt;module&gt;
    raise ImportError(
    ...&lt;2 lines&gt;...
    ) from e
ImportError: Kafka depenency is no longer provided with the project. Depend on pytest-kafka[kafka-python] or pytest-kafka[kafka-python-ng].</pre>

python314Packages.pytest-kafka
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/yvn42p7l6jcfpgck34jb6xna9bipr7hy-python3.14-pytest-kafka-0.8.1/lib/python3.14/site-packages/pytest_kafka/__init__.py&quot;, line 2, in &lt;module&gt;
    from pytest_kafka._factories import (
    ...&lt;2 lines&gt;...
    )
  File &quot;/nix/store/yvn42p7l6jcfpgck34jb6xna9bipr7hy-python3.14-pytest-kafka-0.8.1/lib/python3.14/site-packages/pytest_kafka/_factories.py&quot;, line 13, in &lt;module&gt;
    raise ImportError(
    ...&lt;2 lines&gt;...
    ) from e
ImportError: Kafka depenency is no longer provided with the project. Depend on pytest-kafka[kafka-python] or pytest-kafka[kafka-python-ng].</pre>
