From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.caldav: 2.2.6 -> 3.2.1
Date: Wed, 04 Mar 2026 02:20:09 +0000
Message-ID: <496405.c3994813410@nixpkgs.nixlore.dev>
In-Reply-To: <496405@nixpkgs.nixlore.dev>
References: <496405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496405#issuecomment-3994813410
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496405`
Commit: `b6089220db369f49d1d8438530a8d3ca41c71369`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.caldav

  :white_check_mark: 10 packages built:

- calendar-cli
- calendar-cli.dist
- errands
- gtg
- open-web-calendar
- open-web-calendar.dist
- python313Packages.caldav
- python313Packages.caldav.dist
- python314Packages.caldav
- python314Packages.caldav.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.caldav
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/components/caldav/test_calendar.py:10: in &lt;module&gt;
    from caldav.objects import Event
E   ModuleNotFoundError: No module named &#x27;caldav.objects&#x27;
____________ ERROR collecting tests/components/caldav/test_todo.py _____________
ImportError while importing test module &#x27;/build/source/tests/components/caldav/test_todo.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/components/caldav/test_todo.py:8: in &lt;module&gt;
    from caldav.objects import Todo
E   ModuleNotFoundError: No module named &#x27;caldav.objects&#x27;
=========================== short test summary info ============================
ERROR tests/components/caldav/test_calendar.py
ERROR tests/components/caldav/test_todo.py
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 2 errors in 0.63s ===============================</pre>
