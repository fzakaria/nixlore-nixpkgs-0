From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.isbnlib: disable failing test on Linux
Date: Wed, 28 Jan 2026 22:59:04 +0000
Message-ID: <484888.c3814358256@nixpkgs.nixlore.dev>
In-Reply-To: <484888@nixpkgs.nixlore.dev>
References: <484888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484888#issuecomment-3814358256
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#484888](https://github.com/NixOS/nixpkgs/pull/484888)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484888`
Commit: [`ef92b1077b321a38751e5a2d6077738cf69a942f`](https://github.com/NixOS/nixpkgs/commit/ef92b1077b321a38751e5a2d6077738cf69a942f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ef92b1077b321a38751e5a2d6077738cf69a942f..pull/484888/head))
Merge: [`71fbd8e63bb39237fccbf0ab2cfe4c96566c8a00`](https://github.com/NixOS/nixpkgs/commit/71fbd8e63bb39237fccbf0ab2cfe4c96566c8a00)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/21458505609

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.papis
- python314Packages.papis.dist

  :white_check_mark: 6 packages built:

- papis (python313Packages.papis)
- papis.dist (python313Packages.papis.dist)
- python313Packages.isbnlib
- python313Packages.isbnlib.dist
- python314Packages.isbnlib
- python314Packages.isbnlib.dist

---

Error logs: `x86_64-linux`

python314Packages.papis
<pre>FAILED tests/commands/test_update.py::test_update_append_to_new_key_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_append_to_int_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_append_str_to_empty_int_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_append_clean_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_append_del_duplicates_in_list_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_remove_general_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_remove_from_missing_key_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_remove_from_str_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_drop_general_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_rename_general_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_batch_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_yaml_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_bibtex_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/database/test_database.py::test_database_query[tmp_library0] - assert 0 == 1
FAILED tests/database/test_database.py::test_database_update[tmp_library0] - assert 0 == 1
FAILED tests/database/test_papis.py::test_filter_documents - AssertionError: assert 0 == 1
FAILED tests/test_hayagriva.py::test_simple - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/test_hayagriva.py::test_parent_editors[schrute-1] - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/test_hayagriva.py::test_parent_editors[scott-2] - ValueError: not enough values to unpack (expected 1, got 0)
= 64 failed, 161 passed, 5 skipped, 2 deselected, 9 xfailed, 10 warnings in 66.90s (0:01:06) =</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.papis
- python314Packages.papis.dist

  :white_check_mark: 6 packages built:

- papis (python313Packages.papis)
- papis.dist (python313Packages.papis.dist)
- python313Packages.isbnlib
- python313Packages.isbnlib.dist
- python314Packages.isbnlib
- python314Packages.isbnlib.dist

---

Error logs: `aarch64-linux`

python314Packages.papis
<pre>FAILED tests/commands/test_update.py::test_update_append_to_new_key_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_append_to_int_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_append_str_to_empty_int_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_append_clean_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_append_del_duplicates_in_list_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_remove_general_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_remove_from_missing_key_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_remove_from_str_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_drop_general_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_rename_general_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_batch_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_yaml_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/commands/test_update.py::test_update_bibtex_cli - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/database/test_database.py::test_database_query[tmp_library0] - assert 0 == 1
FAILED tests/database/test_database.py::test_database_update[tmp_library0] - assert 0 == 1
FAILED tests/database/test_papis.py::test_filter_documents - AssertionError: assert 0 == 1
FAILED tests/test_hayagriva.py::test_simple - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/test_hayagriva.py::test_parent_editors[schrute-1] - ValueError: not enough values to unpack (expected 1, got 0)
FAILED tests/test_hayagriva.py::test_parent_editors[scott-2] - ValueError: not enough values to unpack (expected 1, got 0)
= 64 failed, 161 passed, 5 skipped, 2 deselected, 9 xfailed, 10 warnings in 41.25s =</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
