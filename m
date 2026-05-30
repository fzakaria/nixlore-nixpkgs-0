From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xandikos: 0.3.4 -> 0.4.0
Date: Sat, 30 May 2026 21:24:36 +0000
Message-ID: <522712.c4584890574@nixpkgs.nixlore.dev>
In-Reply-To: <522712@nixpkgs.nixlore.dev>
References: <522712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522712#issuecomment-4584890574
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522712`
Commit: `8d7914b232b4d44dda546f54124534236a40a1c3`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- calendar-cli
- errands
- gtg
- open-web-calendar
- python313Packages.caldav
- python314Packages.caldav
- tests.home-assistant-components.caldav

  :white_check_mark: 1 package built:

- xandikos

---

python313Packages.caldav
<pre>plugins: pyfakefs-6.0.0
collected 117 items / 1 error / 1 deselected / 116 selected

==================================== ERRORS ====================================
____________________ ERROR collecting tests/test_caldav.py _____________________
ImportError while importing test module &#x27;/build/source/tests/test_caldav.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_caldav.py:35: in &lt;module&gt;
    from .conf import caldav_servers
tests/conf.py:371: in &lt;module&gt;
    from xandikos.web import XandikosApp, XandikosBackend
E   ImportError: cannot import name &#x27;XandikosBackend&#x27; from &#x27;xandikos.web&#x27; (/nix/store/zmfkk3h4d4did2nkgs283v4hyq3792gj-xandikos-0.4.0/lib/python3.13/site-packages/xandikos/web.py)
=========================== short test summary info ============================
ERROR tests/test_caldav.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 1.13s ========================</pre>

python314Packages.caldav
<pre>plugins: pyfakefs-6.0.0
collected 117 items / 1 error / 1 deselected / 116 selected

==================================== ERRORS ====================================
____________________ ERROR collecting tests/test_caldav.py _____________________
ImportError while importing test module &#x27;/build/source/tests/test_caldav.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_caldav.py:35: in &lt;module&gt;
    from .conf import caldav_servers
tests/conf.py:371: in &lt;module&gt;
    from xandikos.web import XandikosApp, XandikosBackend
E   ImportError: cannot import name &#x27;XandikosBackend&#x27; from &#x27;xandikos.web&#x27; (/nix/store/zkx42ix588pr72kl5ji3s03gic6af0wc-xandikos-0.4.0/lib/python3.14/site-packages/xandikos/web.py)
=========================== short test summary info ============================
ERROR tests/test_caldav.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 1.77s ========================</pre>
