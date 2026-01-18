From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-gitlab: 7.1.0 -> 8.1.0
Date: Sun, 18 Jan 2026 22:39:04 +0000
Message-ID: <449872.c3765825960@nixpkgs.nixlore.dev>
In-Reply-To: <449872@nixpkgs.nixlore.dev>
References: <449872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449872#issuecomment-3765825960
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449872`
Commit: `94cdeac114c833145120c0ce8e234dbd9ab54ee6`

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- marge-bot
- marge-bot.dist
- nixpkgs-manual
- packj
- packj.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.python-gitlab
- python313Packages.python-gitlab.dist
- python314Packages.datalad
- python314Packages.datalad-gooey
- python314Packages.datalad-gooey.dist
- python314Packages.datalad-next
- python314Packages.datalad-next.dist
- python314Packages.datalad.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.python-gitlab
- python314Packages.python-gitlab.dist

---
### `aarch64-linux`

  :white_check_mark: 25 packages built:

- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- marge-bot
- marge-bot.dist
- nixpkgs-manual
- packj
- packj.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.python-gitlab
- python313Packages.python-gitlab.dist
- python314Packages.datalad
- python314Packages.datalad-gooey
- python314Packages.datalad-gooey.dist
- python314Packages.datalad-next
- python314Packages.datalad-next.dist
- python314Packages.datalad.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.python-gitlab
- python314Packages.python-gitlab.dist

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python314Packages.datalad
- python314Packages.datalad-gooey
- python314Packages.datalad-gooey.dist
- python314Packages.datalad-next
- python314Packages.datalad-next.dist
- python314Packages.datalad.dist

  :white_check_mark: 9 packages built:

- marge-bot
- marge-bot.dist
- nixpkgs-manual
- packj
- packj.dist
- python313Packages.python-gitlab
- python313Packages.python-gitlab.dist
- python314Packages.python-gitlab
- python314Packages.python-gitlab.dist

---

Error logs: `aarch64-darwin`

datalad
<pre>ERROR datalad/tests/test_utils.py::test_never_fail - _queue.Empty
ERROR datalad/tests/test_utils.py::test_get_open_files - _queue.Empty
ERROR datalad/tests/test_utils.py::test_map_items - _queue.Empty
ERROR datalad/tests/test_utils.py::test_splitjoin_cmdline - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo_random_location_generated - _queue.Empty
ERROR datalad/tests/test_utils.py::test_obtain_write_permission - _queue.Empty
ERROR datalad/tests/test_utils.py::test_ensure_write_permission - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo - _queue.Empty
ERROR datalad/tests/test_version.py::test__version__ - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicGitTestRepo - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_ui_switcher - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_tests_ui - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_with_testsui - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_yesno - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_hidden_doubleentry - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_question_choices - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_silent_question - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_IPythonUI - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_message_pbar_state_logging_is_demoted - _queue.Empty
=========== 5 xfailed, 2 warnings, 1008 errors in 347.05s (0:05:47) ============</pre>

python314Packages.datalad
<pre>ERROR datalad/tests/test_utils.py::test_get_open_files - _queue.Empty
ERROR datalad/tests/test_utils.py::test_map_items - _queue.Empty
ERROR datalad/tests/test_utils.py::test_splitjoin_cmdline - _queue.Empty
ERROR datalad/tests/test_utils.py::test_CMD_MAX_ARG - _queue.Empty
ERROR datalad/tests/test_utils.py::test_obtain_write_permission - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo_random_location_generated - _queue.Empty
ERROR datalad/tests/test_utils.py::test_ensure_write_permission - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicGitTestRepo - _queue.Empty
ERROR datalad/tests/test_version.py::test__version__ - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_ui_switcher - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_tests_ui - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_with_testsui - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_question_choices - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_yesno - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_hidden_doubleentry - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_IPythonUI - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_silent_question - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_message_pbar_state_logging_is_demoted - _queue.Empty
=========== 5 xfailed, 2 warnings, 1002 errors in 339.05s (0:05:39) ============</pre>
