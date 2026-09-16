From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.beets: 2.13.1 -> 2.14.1
Date: Wed, 16 Sep 2026 10:27:17 +0000
Message-ID: <561639.c5695983353@nixpkgs.nixlore.dev>
In-Reply-To: <561639@nixpkgs.nixlore.dev>
References: <561639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561639#issuecomment-5695983353
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561639 --additional-package pythno3Packages.beets.passthru.tests`
Commit: `d48b21e21920252a77be31509a192e1a4714cc52`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- pythno3Packages.beets.passthru.tests

  :x: 2 packages failed to build:

- python313Packages.beets-filetote
- python314Packages.beets-filetote

  :white_check_mark: 18 packages built:

- beets
- beets-minimal
- python313Packages.beetcamp
- python313Packages.beets
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets-ytimport
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- redlist
- supergee

---

python313Packages.beets-filetote
<pre>beets DEBUG         track_1.lrc
beets DEBUG         track_2.lrc
beets DEBUG         track_3.lrc
beets DEBUG --- run modify
beets DEBUG Running CLI: modify
beets DEBUG plugin paths: []
beets DEBUG Loading plugins: filetote
beets DEBUG Sending event: pluginload
beets DEBUG Parsed query: AndQuery([SubstringQuery(&#x27;artist&#x27;, &#x27;Tag Artist&#x27;, fast=True)])
beets DEBUG Parsed sort: NullSort()
=========================== short test summary info ============================
FAILED tests/test_cli_operation.py::TestCLIOperation::test_move_on_move_command - TypeError: move_items() got multiple values for argument &#x27;query&#x27;
FAILED tests/test_cli_operation.py::TestCLIOperation::test_copy_on_move_command_copy - TypeError: move_items() got multiple values for argument &#x27;query&#x27;
FAILED tests/test_cli_operation.py::TestCLIOperation::test_copy_on_move_command_export - TypeError: move_items() got multiple values for argument &#x27;query&#x27;
FAILED tests/test_cli_operation.py::TestCLIOperation::test_move_on_modify_command - TypeError: modify_objects() got an unexpected keyword argument &#x27;album&#x27;
FAILED tests/test_cli_operation.py::TestCLIOperation::test_move_on_update_move_command - TypeError: update_items() got an unexpected keyword argument &#x27;query&#x27;
FAILED tests/test_cli_operation.py::TestCLIOperation::test_pairs_on_update_move_command - TypeError: update_items() got an unexpected keyword argument &#x27;query&#x27;
FAILED tests/test_pruning.py::TestPruning::test_prune_move_query - TypeError: move_items() got multiple values for argument &#x27;query&#x27;
FAILED tests/test_pruning.py::TestPruning::test_prune_modify_query - TypeError: modify_objects() got an unexpected keyword argument &#x27;album&#x27;
================== 8 failed, 174 passed in 137.03s (0:02:17) ===================</pre>

python314Packages.beets-filetote
<pre>beets DEBUG         track_1.lrc
beets DEBUG         track_2.lrc
beets DEBUG         track_3.lrc
beets DEBUG --- run modify
beets DEBUG Running CLI: modify
beets DEBUG plugin paths: []
beets DEBUG Loading plugins: filetote
beets DEBUG Sending event: pluginload
beets DEBUG Parsed query: AndQuery([SubstringQuery(&#x27;artist&#x27;, &#x27;Tag Artist&#x27;, fast=True)])
beets DEBUG Parsed sort: NullSort()
=========================== short test summary info ============================
FAILED tests/test_cli_operation.py::TestCLIOperation::test_move_on_move_command - TypeError: move_items() got multiple values for argument &#x27;query&#x27;
FAILED tests/test_cli_operation.py::TestCLIOperation::test_copy_on_move_command_copy - TypeError: move_items() got multiple values for argument &#x27;query&#x27;
FAILED tests/test_cli_operation.py::TestCLIOperation::test_copy_on_move_command_export - TypeError: move_items() got multiple values for argument &#x27;query&#x27;
FAILED tests/test_cli_operation.py::TestCLIOperation::test_move_on_modify_command - TypeError: modify_objects() got an unexpected keyword argument &#x27;album&#x27;
FAILED tests/test_cli_operation.py::TestCLIOperation::test_move_on_update_move_command - TypeError: update_items() got an unexpected keyword argument &#x27;query&#x27;
FAILED tests/test_cli_operation.py::TestCLIOperation::test_pairs_on_update_move_command - TypeError: update_items() got an unexpected keyword argument &#x27;query&#x27;
FAILED tests/test_pruning.py::TestPruning::test_prune_move_query - TypeError: move_items() got multiple values for argument &#x27;query&#x27;
FAILED tests/test_pruning.py::TestPruning::test_prune_modify_query - TypeError: modify_objects() got an unexpected keyword argument &#x27;album&#x27;
======================== 8 failed, 174 passed in 10.65s ========================</pre>
