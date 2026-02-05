From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.plopp: 25.11.0 -> 26.2.0
Date: Thu, 05 Feb 2026 00:21:40 +0000
Message-ID: <487066.c3850396640@nixpkgs.nixlore.dev>
In-Reply-To: <487066@nixpkgs.nixlore.dev>
References: <487066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487066#issuecomment-3850396640
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487066`
Commit: `fc316836cf15e96c0013cac2258b46b3b615833d`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.plopp
- python314Packages.plopp.dist

  :white_check_mark: 2 packages built:

- python313Packages.plopp
- python313Packages.plopp.dist

---

Error logs: `x86_64-linux`

python314Packages.plopp
<pre>    self.__exit__(None, None, None)
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/contextlib.py&quot;, line 619, in __exit__
    raise exc
  File &quot;/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/contextlib.py&quot;, line 604, in __exit__
    if cb(*exc_details):
       ~~^^^^^^^^^^^^^^
  File &quot;/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/contextlib.py&quot;, line 482, in _exit_wrapper
    callback(*args, **kwds)
    ~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/unraisableexception.py&quot;, line 95, in cleanup
    collect_unraisable(config)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^
  File &quot;/nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/unraisableexception.py&quot;, line 79, in collect_unraisable
    raise errors[0]
  File &quot;/nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/unraisableexception.py&quot;, line 67, in collect_unraisable
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
pytest.PytestUnraisableExceptionWarning: Exception ignored while finalizing coroutine &lt;coroutine object Timer._job at 0x7ffdfefe3850&gt;: None
</pre>
