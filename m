From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sourmash: fix build by using system rocksdb
Date: Sat, 09 May 2026 18:10:36 +0000
Message-ID: <518451.c4413272892@nixpkgs.nixlore.dev>
In-Reply-To: <518451@nixpkgs.nixlore.dev>
References: <518451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518451#issuecomment-4413272892
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518451`
Commit: [`baa8589b62c79db768ffcf274363a673448732de`](https://github.com/NixOS/nixpkgs/commit/baa8589b62c79db768ffcf274363a673448732de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/baa8589b62c79db768ffcf274363a673448732de..pull/518451/head))
Merge: [`b0918e47e72c4a31ed0393e32a644536cd3d45ad`](https://github.com/NixOS/nixpkgs/commit/b0918e47e72c4a31ed0393e32a644536cd3d45ad)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25607816372

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.sourmash
- python314Packages.sourmash.dist

  :white_check_mark: 3 packages built:

- python313Packages.sourmash
- python313Packages.sourmash.dist
- tests.config-nix-unit

---

Error logs: `x86_64-linux`

python314Packages.sourmash
<pre>        print(out)
        print(err)

        assert &quot;nifty: error: the following arguments are required: arg1&quot; in err
&gt;       assert &quot;usage:  nifty [-h] [-q] [-d] [--other] [--do-fail] arg1&quot; in err
E       AssertionError: assert &#x27;usage:  nifty [-h] [-q] [-d] [--other] [--do-fail] arg1&#x27; in &#x27;usage: sourmash scripts nifty [-h] [-q] [-d] [--other] [--do-fail] arg1\nsourmash scripts nifty: error: the following arguments are required: arg1\n&#x27;

tests/test_plugin_framework.py:385: AssertionError
----------------------------- Captured stdout call -----------------------------
running: sourmash in: /build/sourmashtest_1qzwnond
arguments [&#x27;sourmash&#x27;, &#x27;scripts&#x27;, &#x27;nifty&#x27;]

usage: sourmash scripts nifty [-h] [-q] [-d] [--other] [--do-fail] arg1
sourmash scripts nifty: error: the following arguments are required: arg1

=========================== short test summary info ============================
FAILED tests/test_plugin_framework.py::Test_EntryPointBasics_Command::test_cmd_3 - AssertionError: assert &#x27;usage:  nifty [-h] [-q] [-d] [--other] [--do-fail] arg1&#x27; in &#x27;usage: sourmash scripts nifty [-h] [-q] [-d] [--other] [--do-fail] arg1\nsourmash scripts nifty: error: the following arguments are required: arg1\n&#x27;
======= 1 failed, 3339 passed, 8 skipped, 1 xfailed in 194.44s (0:03:14) =======
mkdir -p failed for path /homeless-shelter/.config/matplotlib: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
Matplotlib created a temporary cache directory at /build/matplotlib-fss37cpq because there was an issue with the default path (/homeless-shelter/.config/matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.sourmash
- python314Packages.sourmash.dist

  :white_check_mark: 3 packages built:

- python313Packages.sourmash
- python313Packages.sourmash.dist
- tests.config-nix-unit

---

Error logs: `aarch64-linux`

python314Packages.sourmash
<pre>        print(out)
        print(err)

        assert &quot;nifty: error: the following arguments are required: arg1&quot; in err
&gt;       assert &quot;usage:  nifty [-h] [-q] [-d] [--other] [--do-fail] arg1&quot; in err
E       AssertionError: assert &#x27;usage:  nifty [-h] [-q] [-d] [--other] [--do-fail] arg1&#x27; in &#x27;usage: sourmash scripts nifty [-h] [-q] [-d] [--other] [--do-fail] arg1\nsourmash scripts nifty: error: the following arguments are required: arg1\n&#x27;

tests/test_plugin_framework.py:385: AssertionError
----------------------------- Captured stdout call -----------------------------
running: sourmash in: /build/sourmashtest__blk8e3c
arguments [&#x27;sourmash&#x27;, &#x27;scripts&#x27;, &#x27;nifty&#x27;]

usage: sourmash scripts nifty [-h] [-q] [-d] [--other] [--do-fail] arg1
sourmash scripts nifty: error: the following arguments are required: arg1

=========================== short test summary info ============================
FAILED tests/test_plugin_framework.py::Test_EntryPointBasics_Command::test_cmd_3 - AssertionError: assert &#x27;usage:  nifty [-h] [-q] [-d] [--other] [--do-fail] arg1&#x27; in &#x27;usage: sourmash scripts nifty [-h] [-q] [-d] [--other] [--do-fail] arg1\nsourmash scripts nifty: error: the following arguments are required: arg1\n&#x27;
======= 1 failed, 3339 passed, 8 skipped, 1 xfailed in 101.03s (0:01:41) =======
mkdir -p failed for path /homeless-shelter/.config/matplotlib: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
Matplotlib created a temporary cache directory at /build/matplotlib-8_nh0rdh because there was an issue with the default path (/homeless-shelter/.config/matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.sourmash
- python314Packages.sourmash.dist

  :white_check_mark: 3 packages built:

- python313Packages.sourmash
- python313Packages.sourmash.dist
- tests.config-nix-unit

---

Error logs: `x86_64-darwin`

python314Packages.sourmash
<pre>        print(out)
        print(err)

        assert &quot;nifty: error: the following arguments are required: arg1&quot; in err
&gt;       assert &quot;usage:  nifty [-h] [-q] [-d] [--other] [--do-fail] arg1&quot; in err
E       AssertionError: assert &#x27;usage:  nifty [-h] [-q] [-d] [--other] [--do-fail] arg1&#x27; in &#x27;usage: sourmash scripts nifty [-h] [-q] [-d] [--other] [--do-fail] arg1\nsourmash scripts nifty: error: the following arguments are required: arg1\n&#x27;

tests/test_plugin_framework.py:385: AssertionError
----------------------------- Captured stdout call -----------------------------
running: sourmash in: /nix/build/nix-14934-1809785680/sourmashtest_qu0rqhm5
arguments [&#x27;sourmash&#x27;, &#x27;scripts&#x27;, &#x27;nifty&#x27;]

usage: sourmash scripts nifty [-h] [-q] [-d] [--other] [--do-fail] arg1
sourmash scripts nifty: error: the following arguments are required: arg1

=========================== short test summary info ============================
FAILED tests/test_plugin_framework.py::Test_EntryPointBasics_Command::test_cmd_3 - AssertionError: assert &#x27;usage:  nifty [-h] [-q] [-d] [--other] [--do-fail] arg1&#x27; in &#x27;usage: sourmash scripts nifty [-h] [-q] [-d] [--other] [--do-fail] arg1\nsourmash scripts nifty: error: the following arguments are required: arg1\n&#x27;
======= 1 failed, 3339 passed, 8 skipped, 1 xfailed in 244.54s (0:04:04) =======
mkdir -p failed for path /homeless-shelter/.matplotlib: [Errno 30] Read-only file system: &#x27;/homeless-shelter&#x27;
Matplotlib created a temporary cache directory at /nix/build/nix-14934-1809785680/matplotlib-1lc3d54i because there was an issue with the default path (/homeless-shelter/.matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.sourmash
- python313Packages.sourmash.dist
- python314Packages.sourmash
- python314Packages.sourmash.dist

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---

Error logs: `aarch64-darwin`

python313Packages.sourmash
<pre>worker &#x27;gw14&#x27; crashed while running &#x27;tests/test_index_protocol.py::test_index_best_containment[build_disk_revindex]&#x27;
================== xdist: maximum crashed workers reached: 12 ==================
=========================== short test summary info ============================
FAILED tests/test_cmd_index.py::test_index_signatures[rocksdb] - worker &#x27;gw0&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_index_signatures[rocksdb]&#x27;
FAILED tests/test_moltypes.py::test_index[skipm1n3-rocksdb] - worker &#x27;gw3&#x27; crashed while running &#x27;tests/test_moltypes.py::test_index[skipm1n3-rocksdb]&#x27;
FAILED tests/test_revindex.py::test_disk_revindex_prefetch_to_cg_colors_1 - worker &#x27;gw4&#x27; crashed while running &#x27;tests/test_revindex.py::test_disk_revindex_prefetch_to_cg_colors_1&#x27;
FAILED tests/test_index_protocol.py::test_index_location[build_disk_revindex] - worker &#x27;gw1&#x27; crashed while running &#x27;tests/test_index_protocol.py::test_index_location[build_disk_revindex]&#x27;
FAILED tests/test_index_protocol.py::test_index_signatures_with_location[build_disk_revindex] - worker &#x27;gw2&#x27; crashed while running &#x27;tests/test_index_protocol.py::test_index_signatures_with_location[build_disk_revindex]&#x27;
FAILED tests/test_cmd_index.py::test_gather_metagenome_abund[rocksdb] - worker &#x27;gw7&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather_metagenome_abund[rocksdb]&#x27;
FAILED tests/test_cmd_index.py::test_search_metagenome_downsample_containment[rocksdb] - worker &#x27;gw6&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_search_metagenome_downsample_containment[rocksdb]&#x27;
FAILED tests/test_index_protocol.py::test_index_manifest[build_disk_revindex] - worker &#x27;gw8&#x27; crashed while running &#x27;tests/test_index_protocol.py::test_index_manifest[build_disk_revindex]&#x27;
FAILED tests/test_cmd_index.py::test_gather_metagenome_downsample[--prefetch---linear-rocksdb] - worker &#x27;gw9&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather_metagenome_downsample[--prefetch---linear-rocksdb]&#x27;
FAILED tests/test_moltypes.py::test_index[hp-rocksdb] - worker &#x27;gw10&#x27; crashed while running &#x27;tests/test_moltypes.py::test_index[hp-rocksdb]&#x27;
FAILED tests/test_cmd_index.py::test_gather_metagenome_threshold_bp_too_high[--linear---no-prefetch-rocksdb] - worker &#x27;gw11&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather_metagenome_threshold_bp_too_high[--linear---no-prefetch-rocksdb]&#x27;
FAILED tests/test_revindex.py::test_disk_revindex_load - worker &#x27;gw13&#x27; crashed while running &#x27;tests/test_revindex.py::test_disk_revindex_load&#x27;
FAILED tests/test_revindex.py::test_disk_revindex_manifest - worker &#x27;gw12&#x27; crashed while running &#x27;tests/test_revindex.py::test_disk_revindex_manifest&#x27;
FAILED tests/test_index_protocol.py::test_index_best_containment[build_disk_revindex] - worker &#x27;gw14&#x27; crashed while running &#x27;tests/test_index_protocol.py::test_index_best_containment[build_disk_revindex]&#x27;
====== 14 failed, 3005 passed, 3 skipped, 1 xfailed in 163.20s (0:02:43) =======
mkdir -p failed for path /homeless-shelter/.matplotlib: [Errno 1] Operation not permitted: &#x27;/homeless-shelter&#x27;
Matplotlib created a temporary cache directory at /nix/build/nix-16881-2950364695/matplotlib-a49uuh64 because there was an issue with the default path (/homeless-shelter/.matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.</pre>

python314Packages.sourmash
<pre>worker &#x27;gw4&#x27; crashed while running &#x27;tests/test_revindex.py::test_disk_revindex_len&#x27;
================== xdist: maximum crashed workers reached: 12 ==================
=========================== short test summary info ============================
FAILED tests/test_cmd_index.py::test_index_signatures[rocksdb] - worker &#x27;gw0&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_index_signatures[rocksdb]&#x27;
FAILED tests/test_moltypes.py::test_index[skipm1n3-rocksdb] - worker &#x27;gw3&#x27; crashed while running &#x27;tests/test_moltypes.py::test_index[skipm1n3-rocksdb]&#x27;
FAILED tests/test_index_protocol.py::test_index_manifest[build_disk_revindex] - worker &#x27;gw1&#x27; crashed while running &#x27;tests/test_index_protocol.py::test_index_manifest[build_disk_revindex]&#x27;
FAILED tests/test_cmd_index.py::test_search_metagenome_downsample_containment[rocksdb] - worker &#x27;gw2&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_search_metagenome_downsample_containment[rocksdb]&#x27;
FAILED tests/test_cmd_index.py::test_gather_save_matches_and_save_prefetch[--no-linear-rocksdb] - worker &#x27;gw5&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather_save_matches_and_save_prefetch[--no-linear-rocksdb]&#x27;
FAILED tests/test_revindex.py::test_disk_revindex_manifest - worker &#x27;gw7&#x27; crashed while running &#x27;tests/test_revindex.py::test_disk_revindex_manifest&#x27;
FAILED tests/test_moltypes.py::test_index[dayhoff-rocksdb] - worker &#x27;gw6&#x27; crashed while running &#x27;tests/test_moltypes.py::test_index[dayhoff-rocksdb]&#x27;
FAILED tests/test_index_protocol.py::test_index_best_containment_threshold_1[build_disk_revindex] - worker &#x27;gw8&#x27; crashed while running &#x27;tests/test_index_protocol.py::test_index_best_containment_threshold_1[build_disk_revindex]&#x27;
FAILED tests/test_cmd_index.py::test_search_metagenome_downsample_index[rocksdb] - worker &#x27;gw10&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_search_metagenome_downsample_index[rocksdb]&#x27;
FAILED tests/test_cmd_index.py::test_gather_metagenome_abund[rocksdb] - worker &#x27;gw9&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather_metagenome_abund[rocksdb]&#x27;
FAILED tests/test_index_protocol.py::test_best_containment_threshold_5[build_disk_revindex] - worker &#x27;gw12&#x27; crashed while running &#x27;tests/test_index_protocol.py::test_best_containment_threshold_5[build_disk_revindex]&#x27;
FAILED tests/test_cmd_index.py::test_gather[--linear---prefetch-rocksdb] - worker &#x27;gw11&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather[--linear---prefetch-rocksdb]&#x27;
FAILED tests/test_cmd_index.py::test_gather_metagenome_threshold_bp[--linear---no-prefetch-rocksdb] - worker &#x27;gw13&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather_metagenome_threshold_bp[--linear---no-prefetch-rocksdb]&#x27;
FAILED tests/test_revindex.py::test_disk_revindex_len - worker &#x27;gw4&#x27; crashed while running &#x27;tests/test_revindex.py::test_disk_revindex_len&#x27;
====== 14 failed, 2960 passed, 5 skipped, 1 xfailed in 157.53s (0:02:37) =======
mkdir -p failed for path /homeless-shelter/.matplotlib: [Errno 1] Operation not permitted: &#x27;/homeless-shelter&#x27;
Matplotlib created a temporary cache directory at /nix/build/nix-16881-2950364696/matplotlib-m5cfxzp3 because there was an issue with the default path (/homeless-shelter/.matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.</pre>
