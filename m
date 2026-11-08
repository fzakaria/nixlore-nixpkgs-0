From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [Backport release-26.05] uv: 0.11.21 -> 0.13.7
Date: Sun, 08 Nov 2026 16:22:46 +0000
Message-ID: <584935.c6723957626@nixpkgs.nixlore.dev>
In-Reply-To: <584935@nixpkgs.nixlore.dev>
References: <584935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584935#issuecomment-6723957626
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584935`
Commit: `e123f46aee6d8fe0ea6c10b1934cf4231a79bdfd`

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 1 package failed to build:

- ki

  ✅ 20 packages built:

- fromager
- gcovr
- hatch (python313Packages.hatch)
- anki
- mnemosyne
- pipx (python313Packages.pipx)
- mistral-vibe
- python313Packages.ipycanvas
- python313Packages.nox
- python313Packages.uv
- crewai (python313Packages.crewai)
- python314Packages.hatch
- python314Packages.nox
- python314Packages.pipx
- python314Packages.uv
- servo
- uv
- python314Packages.ipycanvas
- windmill
- python314Packages.crewai

---

ki
<pre>&gt;           url = url.replace(&quot;\\\\&quot;, &quot;\\&quot;).replace(&quot;\\&quot;, &quot;/&quot;)
                  ^^^^^^^^^^^^^^^^^^^^^^^^^
E           TypeError: Path.replace() takes 2 positional arguments but 3 were given

/nix/store/j16g856wyypf1gbjr0z45q64pwvilz0a-python3.13-gitpython-3.1.62/lib/python3.13/site-packages/git/cmd.py:941: TypeError
=========================== short test summary info ============================
FAILED tests/test_integration.py::test_computes_and_stores_md5sum - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_output - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_pull_writes_changes_correctly - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_pull_avoids_unnecessary_merge_conflicts - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_pull_still_works_from_subdirectories - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_pull_handles_unexpectedly_changed_checksums - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_pull_removes_files_deleted_in_remote - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_pull_does_not_duplicate_decks_converted_to_subdecks_of_new_top_level_decks - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_dsl_pull_leaves_no_working_tree_changes - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_pull_doesnt_update_collection_hash_unless_merge_succeeds - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_push_doesnt_fail_after_pull - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_push_is_nontrivial_when_pulled_changes_are_reverted - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_push_doesnt_unnecessarily_deduplicate_notetypes - TypeError: Path.replace() takes 2 positional arguments but 3 were given
===== 13 failed, 136 passed, 1 skipped, 2 deselected, 1 xfailed in 29.07s ======</pre>
