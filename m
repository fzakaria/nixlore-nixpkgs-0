From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyblackbird: 0.6 -> 0.10
Date: Tue, 08 Sep 2026 08:28:51 +0000
Message-ID: <561172.c5581799343@nixpkgs.nixlore.dev>
In-Reply-To: <561172@nixpkgs.nixlore.dev>
References: <561172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561172#issuecomment-5581799343
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561172`
Commit: `18df3ae8b9b209bb6e1089e3b87eb2c157240676`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.blackbird

  :white_check_mark: 2 packages built:

- python313Packages.pyblackbird
- python314Packages.pyblackbird

---

tests.home-assistant-components.blackbird
<pre>collecting ...
collected 0 items / 1 error

==================================== ERRORS ====================================
_______ ERROR collecting tests/components/blackbird/test_media_player.py _______
ImportError while importing test module &#x27;/build/source/tests/components/blackbird/test_media_player.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/components/blackbird/test_media_player.py:10: in &lt;module&gt;
    from homeassistant.components.blackbird.media_player import (
homeassistant/components/blackbird/media_player.py:7: in &lt;module&gt;
    from serial import SerialException
E   ModuleNotFoundError: No module named &#x27;serial&#x27;
=========================== short test summary info ============================
ERROR tests/components/blackbird/test_media_player.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.33s ===============================</pre>
