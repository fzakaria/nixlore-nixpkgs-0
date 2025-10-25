From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.breathe: 4.35.0-unstable-2025-01-16 -> 5.0.0a5
Date: Sat, 25 Oct 2025 11:07:20 +0000
Message-ID: <437335.c3446561554@nixpkgs.nixlore.dev>
In-Reply-To: <437335@nixpkgs.nixlore.dev>
References: <437335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437335#issuecomment-3446561554
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437335`
Commit: [`5f079edb547e93f4edc5ae50d3e39ab68f256364`](https://github.com/NixOS/nixpkgs/commit/5f079edb547e93f4edc5ae50d3e39ab68f256364) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f079edb547e93f4edc5ae50d3e39ab68f256364..pull/437335/head))
Merge: [`f011c916c5bf81a58d286ddf158d7fd29e1cd6d2`](https://github.com/NixOS/nixpkgs/commit/f011c916c5bf81a58d286ddf158d7fd29e1cd6d2)

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/18801961130

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- lomiri.morph-browser
- lomiri.morph-browser.doc

  :x: 61 packages failed to build:

- astal.wireplumber
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- dnf5
- dnf5.man
- hyprpanel
- libayatana-common
- libloot
- libloot.dev
- libloot.doc
- limo
- lomiri.lomiri
- lomiri.lomiri-app-launch
- lomiri.lomiri-app-launch.dev
- lomiri.lomiri-app-launch.doc
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- pwvucontrol
- python312Packages.breathe
- python312Packages.breathe.dist
- python313Packages.breathe
- python313Packages.breathe.dist
- rocmPackages.rocm-docs-core
- rocmPackages.rocm-docs-core.dist
- sink-rotate
- syshud
- waybar
- wemeet
- wireplumber
- wireplumber.dev
- wireplumber.doc

---

Error logs: `x86_64-linux`

python312Packages.breathe
<pre>E   ModuleNotFoundError: No module named &#x27;breathe._parser&#x27;
_____________________ ERROR collecting tests/test_utils.py _____________________
ImportError while importing test module &#x27;/build/source/tests/test_utils.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/qlz1jypzdb320jp0ci0igxg2ghf0974d-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_utils.py:5: in &lt;module&gt;
    from breathe import parser, path_handler
breathe/parser.py:10: in &lt;module&gt;
    from breathe._parser import *
E   ModuleNotFoundError: No module named &#x27;breathe._parser&#x27;
=========================== short test summary info ============================
ERROR tests/test_filters.py
ERROR tests/test_parser.py
ERROR tests/test_renderer.py
ERROR tests/test_utils.py
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 1.75s ===============================</pre>

python313Packages.breathe
<pre>E   ModuleNotFoundError: No module named &#x27;breathe._parser&#x27;
_____________________ ERROR collecting tests/test_utils.py _____________________
ImportError while importing test module &#x27;/build/source/tests/test_utils.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_utils.py:5: in &lt;module&gt;
    from breathe import parser, path_handler
breathe/parser.py:10: in &lt;module&gt;
    from breathe._parser import *
E   ModuleNotFoundError: No module named &#x27;breathe._parser&#x27;
=========================== short test summary info ============================
ERROR tests/test_filters.py
ERROR tests/test_parser.py
ERROR tests/test_renderer.py
ERROR tests/test_utils.py
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 0.58s ===============================</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- lomiri.morph-browser
- lomiri.morph-browser.doc

  :x: 61 packages failed to build:

- astal.wireplumber
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- dnf5
- dnf5.man
- hyprpanel
- libayatana-common
- libloot
- libloot.dev
- libloot.doc
- limo
- lomiri.lomiri
- lomiri.lomiri-app-launch
- lomiri.lomiri-app-launch.dev
- lomiri.lomiri-app-launch.doc
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- pwvucontrol
- python312Packages.breathe
- python312Packages.breathe.dist
- python313Packages.breathe
- python313Packages.breathe.dist
- rocmPackages.rocm-docs-core
- rocmPackages.rocm-docs-core.dist
- sink-rotate
- syshud
- waybar
- wemeet
- wireplumber
- wireplumber.dev
- wireplumber.doc

---

Error logs: `aarch64-linux`

python312Packages.breathe
<pre>E   ModuleNotFoundError: No module named &#x27;breathe._parser&#x27;
_____________________ ERROR collecting tests/test_utils.py _____________________
ImportError while importing test module &#x27;/build/source/tests/test_utils.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/01b2c1sr1f59iccr966p1y9672qrq32x-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_utils.py:5: in &lt;module&gt;
    from breathe import parser, path_handler
breathe/parser.py:10: in &lt;module&gt;
    from breathe._parser import *
E   ModuleNotFoundError: No module named &#x27;breathe._parser&#x27;
=========================== short test summary info ============================
ERROR tests/test_filters.py
ERROR tests/test_parser.py
ERROR tests/test_renderer.py
ERROR tests/test_utils.py
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 0.34s ===============================</pre>

python313Packages.breathe
<pre>E   ModuleNotFoundError: No module named &#x27;breathe._parser&#x27;
_____________________ ERROR collecting tests/test_utils.py _____________________
ImportError while importing test module &#x27;/build/source/tests/test_utils.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_utils.py:5: in &lt;module&gt;
    from breathe import parser, path_handler
breathe/parser.py:10: in &lt;module&gt;
    from breathe._parser import *
E   ModuleNotFoundError: No module named &#x27;breathe._parser&#x27;
=========================== short test summary info ============================
ERROR tests/test_filters.py
ERROR tests/test_parser.py
ERROR tests/test_renderer.py
ERROR tests/test_utils.py
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 0.41s ===============================</pre>
