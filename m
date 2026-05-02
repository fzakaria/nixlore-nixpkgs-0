From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yara-python: 4.5.4 -> 4.5.5
Date: Sat, 02 May 2026 10:16:47 +0000
Message-ID: <515808.c4363573573@nixpkgs.nixlore.dev>
In-Reply-To: <515808@nixpkgs.nixlore.dev>
References: <515808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515808#issuecomment-4363573573
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515808`
Commit: `38742d028bad057783b8e2859cbc62593c8bb998`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- bottles
- python314Packages.malduck
- python314Packages.malduck.dist

  :white_check_mark: 31 packages built:

- acquire (python313Packages.acquire)
- acquire.dist (python313Packages.acquire.dist)
- apkid
- apkid.dist
- bbot
- bbot.dist
- bottles-unwrapped
- python313Packages.dissect
- python313Packages.dissect-target
- python313Packages.dissect-target.dist
- python313Packages.dissect.dist
- python313Packages.karton-autoit-ripper
- python313Packages.karton-autoit-ripper.dist
- python313Packages.karton-classifier
- python313Packages.karton-classifier.dist
- python313Packages.karton-config-extractor
- python313Packages.karton-config-extractor.dist
- python313Packages.karton-yaramatcher
- python313Packages.karton-yaramatcher.dist
- python313Packages.malduck
- python313Packages.malduck.dist
- python313Packages.yara-python
- python313Packages.yara-python.dist
- python314Packages.yara-python
- python314Packages.yara-python.dist
- stacs
- stacs.dist
- volatility3
- volatility3.dist
- yaralyzer
- yaralyzer.dist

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
/nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/lib/python3.14/ctypes/_layout.py:126: in get_layout
    raise ValueError(&#x27;_pack_ is not compatible with gcc-sysv layout&#x27;)
E   ValueError: _pack_ is not compatible with gcc-sysv layout
=========================== short test summary info ============================
ERROR tests/test_structure.py - ValueError: _pack_ is not compatible with gcc-sysv layout
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.48s ===============================</pre>
