From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.dnfile: 0.17.0 -> 0.18.0
Date: Mon, 02 Feb 2026 00:22:51 +0000
Message-ID: <486099.c3832361021@nixpkgs.nixlore.dev>
In-Reply-To: <486099@nixpkgs.nixlore.dev>
References: <486099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486099#issuecomment-3832361021
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 486099`
Commit: `c513773775a162d52e97adfc088f4d9b4a1c8e94`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.malduck
- python314Packages.malduck.dist

  :white_check_mark: 12 packages built:

- everest-mons
- everest-mons.dist
- python313Packages.dnfile
- python313Packages.dnfile.dist
- python313Packages.karton-autoit-ripper
- python313Packages.karton-autoit-ripper.dist
- python313Packages.karton-config-extractor
- python313Packages.karton-config-extractor.dist
- python313Packages.malduck
- python313Packages.malduck.dist
- python314Packages.dnfile
- python314Packages.dnfile.dist

---

Error logs: `x86_64-linux`

python314Packages.malduck
<pre>
==================================== ERRORS ====================================
___________________ ERROR collecting tests/test_structure.py ___________________
tests/test_structure.py:166: in &lt;module&gt;
    class test_multiply():
tests/test_structure.py:175: in test_multiply
    assert M.sizeof() == 40
           ^^^^^^^^^^
malduck/structure.py:89: in sizeof
    return ctypes.sizeof(cls().Klass)
                         ^^^^^
malduck/structure.py:55: in __init__
    class Klass(ctypes.Structure):
/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/ctypes/_layout.py:126: in get_layout
    raise ValueError(&#x27;_pack_ is not compatible with gcc-sysv layout&#x27;)
E   ValueError: _pack_ is not compatible with gcc-sysv layout
=========================== short test summary info ============================
ERROR tests/test_structure.py - ValueError: _pack_ is not compatible with gcc-sysv layout
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.44s ===============================</pre>
