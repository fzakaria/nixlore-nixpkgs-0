From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.urwid: 3.0.2 -> 3.0.3
Date: Sat, 22 Nov 2025 23:46:29 +0000
Message-ID: <464070.c3567155387@nixpkgs.nixlore.dev>
In-Reply-To: <464070@nixpkgs.nixlore.dev>
References: <464070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464070#issuecomment-3567155387
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464070`
Commit: `5b9bfb458c1d170c1c13106fdd84c79e36b3acfd`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- pq-cli
- pq-cli.dist
- python312Packages.python-fx
- python312Packages.python-fx.dist
- python313Packages.python-fx
- python313Packages.python-fx.dist
- scriv
- scriv.dist

  :white_check_mark: 104 packages built:

- alot
- alot.dist
- arcanechat-tui
- arcanechat-tui.dist
- auto-cpufreq
- auto-cpufreq.dist
- hachoir (python313Packages.hachoir)
- hachoir.dist (python313Packages.hachoir.dist)
- khal
- khal.dist
- khal.doc
- khal.man
- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- mongoaudit
- mongoaudit.dist
- pijuice (python313Packages.pijuice)
- pijuice.dist (python313Packages.pijuice.dist)
- python312Packages.bpython
- python312Packages.bpython.dist
- python312Packages.hachoir
- python312Packages.hachoir.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- python312Packages.nomadnet
- python312Packages.nomadnet.dist
- python312Packages.pijuice
- python312Packages.pijuice.dist
- python312Packages.pudb
- python312Packages.pudb.dist
- python312Packages.python-openzwave
- python312Packages.python-openzwave.dist
- python312Packages.recline
- python312Packages.recline.dist
- python312Packages.term-image
- python312Packages.term-image.dist
- python312Packages.upass
- python312Packages.upass.dist
- python312Packages.urwid
- python312Packages.urwid-readline
- python312Packages.urwid-readline.dist
- python312Packages.urwid-satext
- python312Packages.urwid-satext.dist
- python312Packages.urwid.dist
- python312Packages.urwidgets
- python312Packages.urwidgets.dist
- python312Packages.urwidtrees
- python312Packages.urwidtrees.dist
- python313Packages.bpython
- python313Packages.bpython.dist
- python313Packages.nomadnet
- python313Packages.nomadnet.dist
- python313Packages.pudb
- python313Packages.pudb.dist
- python313Packages.python-openzwave
- python313Packages.python-openzwave.dist
- python313Packages.recline
- python313Packages.recline.dist
- python313Packages.term-image
- python313Packages.term-image.dist
- python313Packages.upass
- python313Packages.upass.dist
- python313Packages.urwid
- python313Packages.urwid-readline
- python313Packages.urwid-readline.dist
- python313Packages.urwid-satext
- python313Packages.urwid-satext.dist
- python313Packages.urwid.dist
- python313Packages.urwidgets
- python313Packages.urwidgets.dist
- python313Packages.urwidtrees
- python313Packages.urwidtrees.dist
- qemu-python-utils
- qemu-python-utils.dist
- s-tui
- s-tui.dist
- scli
- stig
- stig.dist
- todoman
- todoman.dist
- todoman.doc
- todoman.man
- toot
- toot.dist
- topydo
- topydo.dist
- trackma-curses
- trackma-curses.dist
- upsies
- upsies.dist
- urlscan
- urlscan.dist
- vit
- vit.dist
- wapiti
- wapiti.dist
- wikicurses
- wikicurses.dist
- wikicurses.man
- world-wall-clock
- world-wall-clock.dist

---

Error logs: `x86_64-linux`

pq-cli
<pre>Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The "poetry.dev-dependencies" section is deprecated and will be removed in a future version. Use "poetry.group.dev.dependencies" instead.
Successfully built pqcli-1.0.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pqcli-1.0.2...OK
Repacking wheel as ./pqcli-1.0.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pqcli-1.0.2-py3-none-any.whl
  - urwid<3.0.0,>=2.1.2 not satisfied by version 3.0.3</pre>

python312Packages.python-fx
<pre>tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:52: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    listbox.set_focus(listbox.get_focus()[1].get_end_node())

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:53: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    _, cur_node = listbox.get_focus()

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget_mouse
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:26: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    listbox.set_focus(listbox.get_focus()[1].get_end_node())

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget_mouse
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:27: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    _, cur_node = listbox.get_focus()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/e2e_tests/test_cli.py::CliTest::test_start - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
================== 1 failed, 121 passed, 94 warnings in 1.09s ==================</pre>

python313Packages.python-fx
<pre>tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:52: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    listbox.set_focus(listbox.get_focus()[1].get_end_node())

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:53: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    _, cur_node = listbox.get_focus()

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget_mouse
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:26: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    listbox.set_focus(listbox.get_focus()[1].get_end_node())

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget_mouse
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:27: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    _, cur_node = listbox.get_focus()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/e2e_tests/test_cli.py::CliTest::test_start - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
================== 1 failed, 121 passed, 94 warnings in 1.10s ==================</pre>

scriv
<pre>FAILED tests/test_ghrel.py::test_check_links - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
FAILED tests/test_ghrel.py::test_default_dry_run - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
FAILED tests/test_ghrel.py::test_dash_all_dry_run - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
FAILED tests/test_ghrel.py::test_dash_all_dry_run_debug - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
FAILED tests/test_ghrel.py::test_no_github_repo - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
FAILED tests/test_ghrel.py::test_no_clear_github_repo - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
FAILED tests/test_ghrel.py::test_with_template - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
FAILED tests/test_github.py::test_create_release - AssertionError: assert [] == [('scriv.gith...lease v3.14')]
FAILED tests/test_github.py::test_update_release - AssertionError: assert [] == [('scriv.gith...lease v3.14')]
FAILED tests/test_print.py::test_print_fragment[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
FAILED tests/test_print.py::test_print_fragment[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
FAILED tests/test_print.py::test_print_fragment_output[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
FAILED tests/test_print.py::test_print_fragment_output[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
FAILED tests/test_print.py::test_print_changelog[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
FAILED tests/test_print.py::test_print_changelog[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
FAILED tests/test_print.py::test_print_changelog_output[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
FAILED tests/test_print.py::test_print_changelog_output[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
FAILED tests/test_print.py::test_print_no_fragments - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
FAILED tests/test_print.py::test_print_version_not_in_changelog - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
================= 61 failed, 190 passed, 3 deselected in 1.09s =================</pre>
