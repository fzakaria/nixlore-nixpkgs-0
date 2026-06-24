From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.beets: 2.11.0 -> 2.12.0
Date: Wed, 24 Jun 2026 21:18:03 +0000
Message-ID: <534285.c4793747852@nixpkgs.nixlore.dev>
In-Reply-To: <534285@nixpkgs.nixlore.dev>
References: <534285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534285#issuecomment-4793747852
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

filetote tests are failing for me
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534285`
Commit: `485cec8e29f0db56f66ec7e6eaab78712e11de59`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.beets-filetote
- python314Packages.beets-filetote

  :white_check_mark: 12 packages built:

- beets (python313Packages.beets)
- beets-minimal (python313Packages.beets-minimal)
- python313Packages.beetcamp
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-minimal
- redlist
- supergee

---

python313Packages.beets-filetote
<pre>            track_2.lrc
            track_3.lrc
--- source structure after import
testsrc_dir/
    the_album/
        artifact.file
        artifact.lrc
        artifact.nfo
        artifact2.file
        track_1.lrc
        track_1.mp3
        track_2.lrc
        track_2.mp3
        track_3.lrc
        track_3.mp3
=========================== short test summary info ============================
FAILED tests/test_exclude.py::TestExclude::test_exclude_strseq_of_filenames_by_string - AssertionError: assert &#x27;filetote: Deprecation warning: The `exclude` settin...
FAILED tests/test_exclude.py::TestExclude::test_exclude_strseq_of_filenames_by_list - AssertionError: assert &#x27;filetote: Deprecation warning: The `exclude` settin...
FAILED tests/test_printignored.py::TestPrintIgnored::test_print_ignored - ValueError: &#x27;filetote: Ignored files:&#x27; is not in list
======================== 3 failed, 176 passed in 40.60s ========================</pre>

python314Packages.beets-filetote
<pre>            track_2.lrc
            track_3.lrc
--- source structure after import
testsrc_dir/
    the_album/
        artifact.file
        artifact.lrc
        artifact.nfo
        artifact2.file
        track_1.lrc
        track_1.mp3
        track_2.lrc
        track_2.mp3
        track_3.lrc
        track_3.mp3
=========================== short test summary info ============================
FAILED tests/test_exclude.py::TestExclude::test_exclude_strseq_of_filenames_by_string - AssertionError: assert &#x27;filetote: Deprecation warning: The `exclude` settin...
FAILED tests/test_exclude.py::TestExclude::test_exclude_strseq_of_filenames_by_list - AssertionError: assert &#x27;filetote: Deprecation warning: The `exclude` settin...
FAILED tests/test_printignored.py::TestPrintIgnored::test_print_ignored - ValueError: list.index(x): x not in list
======================== 3 failed, 176 passed in 41.36s ========================</pre>
