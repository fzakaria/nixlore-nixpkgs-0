From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313: 3.13.11 -> 3.13.12; python314: 3.14.2 -> 3.14.3
Date: Wed, 04 Feb 2026 14:32:27 +0000
Message-ID: <486806.c3847816309@nixpkgs.nixlore.dev>
In-Reply-To: <486806@nixpkgs.nixlore.dev>
References: <486806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486806#issuecomment-3847816309
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Annoyingly this update fails the tkinter test suite.

```
======================================================================
ERROR: setUpClass (test.test_ttk.test_widgets.WidgetTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/Python-3.13.12/Lib/test/test_tkinter/support.py", line 23, in setUpClass
    assert cls.wantobjects == int(support.get_resource_value('wantobjects'))
                              ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: int() argument must be a string, a bytes-like object or a real number, not 'NoneType'

----------------------------------------------------------------------
```

times 63
