From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fish-audio-sdk: init at 1.2.0
Date: Sat, 21 Feb 2026 07:56:55 +0000
Message-ID: <492690.c3938412891@nixpkgs.nixlore.dev>
In-Reply-To: <492690@nixpkgs.nixlore.dev>
References: <492690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492690#issuecomment-3938412891
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492690`
Commit: [`614a438c585df50956427566d19db8078b6e3e08`](https://github.com/NixOS/nixpkgs/commit/614a438c585df50956427566d19db8078b6e3e08) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/614a438c585df50956427566d19db8078b6e3e08..pull/492690/head))
Merge: [`a54f348d167ad1345f9e729776acc37d37c07c79`](https://github.com/NixOS/nixpkgs/commit/a54f348d167ad1345f9e729776acc37d37c07c79)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/22253101695

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.fish_audio

  :white_check_mark: 4 packages built:

- python313Packages.fish-audio-sdk
- python313Packages.fish-audio-sdk.dist
- python314Packages.fish-audio-sdk
- python314Packages.fish-audio-sdk.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.fish_audio
<pre>collecting ...
collected 14 items / 1 error

==================================== ERRORS ====================================
___________ ERROR collecting tests/components/fish_audio/test_tts.py ___________
ImportError while importing test module &#x27;/build/source/tests/components/fish_audio/test_tts.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/components/fish_audio/test_tts.py:13: in &lt;module&gt;
    from homeassistant.components import tts
homeassistant/components/tts/__init__.py:22: in &lt;module&gt;
    import mutagen
E   ModuleNotFoundError: No module named &#x27;mutagen&#x27;
=========================== short test summary info ============================
ERROR tests/components/fish_audio/test_tts.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.56s ===============================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.fish_audio

  :white_check_mark: 4 packages built:

- python313Packages.fish-audio-sdk
- python313Packages.fish-audio-sdk.dist
- python314Packages.fish-audio-sdk
- python314Packages.fish-audio-sdk.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.fish_audio
<pre>collecting ...
collected 14 items / 1 error

==================================== ERRORS ====================================
___________ ERROR collecting tests/components/fish_audio/test_tts.py ___________
ImportError while importing test module &#x27;/build/source/tests/components/fish_audio/test_tts.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/components/fish_audio/test_tts.py:13: in &lt;module&gt;
    from homeassistant.components import tts
homeassistant/components/tts/__init__.py:22: in &lt;module&gt;
    import mutagen
E   ModuleNotFoundError: No module named &#x27;mutagen&#x27;
=========================== short test summary info ============================
ERROR tests/components/fish_audio/test_tts.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.40s ===============================</pre>
