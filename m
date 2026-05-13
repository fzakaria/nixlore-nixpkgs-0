From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lektor: 3.4.0b12 -> 3.4.0b14
Date: Wed, 13 May 2026 17:06:39 +0000
Message-ID: <519830.c4443473378@nixpkgs.nixlore.dev>
In-Reply-To: <519830@nixpkgs.nixlore.dev>
References: <519830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519830#issuecomment-4443473378
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#519830](https://github.com/NixOS/nixpkgs/pull/519830)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519830`
Commit: [`b7afdc35ba495294e046b6fb103b51b31907ce88`](https://github.com/NixOS/nixpkgs/commit/b7afdc35ba495294e046b6fb103b51b31907ce88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7afdc35ba495294e046b6fb103b51b31907ce88..pull/519830/head))
Merge: [`7d0e131ad56c72dfe86a6f27a1f1a4d5b84b7d9b`](https://github.com/NixOS/nixpkgs/commit/7d0e131ad56c72dfe86a6f27a1f1a4d5b84b7d9b)

Logs: https://github.com/SkohTV/nixpkgs-review-gha/actions/runs/25812608012

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- lektor
- lektor.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- lektor
- lektor.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- lektor
- lektor.dist

---

Error logs: `x86_64-darwin`

lektor
<pre>        orig_dir_path.mkdir()
        Path(orig_dir_path, &quot;file&quot;).touch()
        final_dir_path = tmp_path / &quot;final_dir_path&quot;

        with watcher_test() as change_seen:
            orig_dir_path.rename(final_dir_path)
&gt;       assert change_seen
E       assert WatchResult(change_seen=False)

tests/test_watcher.py:221: AssertionError
=========================== short test summary info ============================
FAILED tests/test_watcher.py::test_sees_created_file - assert WatchResult(change_seen=False)
FAILED tests/test_watcher.py::test_sees_deleted_file - assert WatchResult(change_seen=False)
FAILED tests/test_watcher.py::test_sees_modified_file - assert WatchResult(change_seen=False)
FAILED tests/test_watcher.py::test_sees_file_moved_in - assert WatchResult(change_seen=False)
FAILED tests/test_watcher.py::test_sees_file_moved_out - assert WatchResult(change_seen=False)
FAILED tests/test_watcher.py::test_sees_deleted_directory - assert WatchResult(change_seen=False)
FAILED tests/test_watcher.py::test_sees_file_in_directory_moved_in - assert WatchResult(change_seen=False)
FAILED tests/test_watcher.py::test_sees_directory_moved_out - assert WatchResult(change_seen=False)
= 8 failed, 1647 passed, 42 skipped, 3 deselected, 5 xfailed in 104.61s (0:01:44) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- lektor
- lektor.dist

---

Error logs: `aarch64-darwin`

lektor
<pre>        orig_dir_path.mkdir()
        Path(orig_dir_path, &quot;file&quot;).touch()
        final_dir_path = tmp_path / &quot;final_dir_path&quot;

        with watcher_test() as change_seen:
            orig_dir_path.rename(final_dir_path)
&gt;       assert change_seen
E       assert WatchResult(change_seen=False)

tests/test_watcher.py:221: AssertionError
=========================== short test summary info ============================
FAILED tests/test_watcher.py::test_sees_created_file - assert WatchResult(change_seen=False)
FAILED tests/test_watcher.py::test_sees_deleted_file - assert WatchResult(change_seen=False)
FAILED tests/test_watcher.py::test_sees_modified_file - assert WatchResult(change_seen=False)
FAILED tests/test_watcher.py::test_sees_file_moved_in - assert WatchResult(change_seen=False)
FAILED tests/test_watcher.py::test_sees_file_moved_out - assert WatchResult(change_seen=False)
FAILED tests/test_watcher.py::test_sees_deleted_directory - assert WatchResult(change_seen=False)
FAILED tests/test_watcher.py::test_sees_file_in_directory_moved_in - assert WatchResult(change_seen=False)
FAILED tests/test_watcher.py::test_sees_directory_moved_out - assert WatchResult(change_seen=False)
===== 8 failed, 1647 passed, 42 skipped, 3 deselected, 5 xfailed in 58.16s =====</pre>
