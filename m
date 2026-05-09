From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sourmash: fix build by using system rocksdb
Date: Sat, 09 May 2026 19:17:34 +0000
Message-ID: <518451.c4413465786@nixpkgs.nixlore.dev>
In-Reply-To: <518451@nixpkgs.nixlore.dev>
References: <518451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518451#issuecomment-4413465786
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518451`
Commit: [`864b745c8149705cf5e126d0bdfdde01ed0ca646`](https://github.com/NixOS/nixpkgs/commit/864b745c8149705cf5e126d0bdfdde01ed0ca646) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/864b745c8149705cf5e126d0bdfdde01ed0ca646..pull/518451/head))
Merge: [`57f8d4cca8dc6a0129c43af1de7e7c3c4f111be1`](https://github.com/NixOS/nixpkgs/commit/57f8d4cca8dc6a0129c43af1de7e7c3c4f111be1)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25609205677

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.sourmash
- python313Packages.sourmash.dist
- python314Packages.sourmash
- python314Packages.sourmash.dist
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.sourmash
- python313Packages.sourmash.dist
- python314Packages.sourmash
- python314Packages.sourmash.dist
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- python313Packages.sourmash
- python313Packages.sourmash.dist
- python314Packages.sourmash
- python314Packages.sourmash.dist
- tests.config-nix-unit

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
<pre>worker &#x27;gw13&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_index_protein_command_search[rocksdb]&#x27;
================== xdist: maximum crashed workers reached: 12 ==================
=========================== short test summary info ============================
FAILED tests/test_cmd_index.py::test_search_metagenome[rocksdb] - worker &#x27;gw0&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_search_metagenome[rocksdb]&#x27;
FAILED tests/test_moltypes.py::test_index[skipm2n3-rocksdb] - worker &#x27;gw3&#x27; crashed while running &#x27;tests/test_moltypes.py::test_index[skipm2n3-rocksdb]&#x27;
FAILED tests/test_index_protocol.py::test_index_select_basic[build_disk_revindex] - worker &#x27;gw1&#x27; crashed while running &#x27;tests/test_index_protocol.py::test_index_select_basic[build_disk_revindex]&#x27;
FAILED tests/test_index_protocol.py::test_index_search_lower_threshold_2[build_disk_revindex] - worker &#x27;gw2&#x27; crashed while running &#x27;tests/test_index_protocol.py::test_index_search_lower_threshold_2[build_disk_revindex]&#x27;
FAILED tests/test_cmd_index.py::test_gather[--linear---no-prefetch-rocksdb] - worker &#x27;gw6&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather[--linear---no-prefetch-rocksdb]&#x27;
FAILED tests/test_revindex.py::test_create_dataset_picklist_2 - worker &#x27;gw5&#x27; crashed while running &#x27;tests/test_revindex.py::test_create_dataset_picklist_2&#x27;
FAILED tests/test_index_protocol.py::test_index_signatures[build_disk_revindex] - worker &#x27;gw7&#x27; crashed while running &#x27;tests/test_index_protocol.py::test_index_signatures[build_disk_revindex]&#x27;
FAILED tests/test_cmd_index.py::test_gather[--no-linear---prefetch-rocksdb] - worker &#x27;gw8&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather[--no-linear---prefetch-rocksdb]&#x27;
FAILED tests/test_cmd_index.py::test_gather_metagenome_downsample[--prefetch---no-linear-rocksdb] - worker &#x27;gw9&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather_metagenome_downsample[--prefetch---no-linear-rocksdb]&#x27;
FAILED tests/test_revindex.py::test_disk_revindex_prefetch_to_cg_colors_8 - worker &#x27;gw10&#x27; crashed while running &#x27;tests/test_revindex.py::test_disk_revindex_prefetch_to_cg_colors_8&#x27;
FAILED tests/test_cmd_index.py::test_gather[--no-linear---no-prefetch-rocksdb] - worker &#x27;gw11&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather[--no-linear---no-prefetch-rocksdb]&#x27;
FAILED tests/test_cmd_index.py::test_gather_metagenome_threshold_bp[--no-linear---no-prefetch-rocksdb] - worker &#x27;gw4&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather_metagenome_threshold_bp[--no-linear---no-prefetch-rocksdb]&#x27;
FAILED tests/test_cmd_index.py::test_gather_metagenome_downsample[--no-prefetch---linear-rocksdb] - worker &#x27;gw12&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather_metagenome_downsample[--no-prefetch---linear-rocksdb]&#x27;
FAILED tests/test_cmd_index.py::test_index_protein_command_search[rocksdb] - worker &#x27;gw13&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_index_protein_command_search[rocksdb]&#x27;
====== 14 failed, 3123 passed, 8 skipped, 1 xfailed in 150.37s (0:02:30) =======
mkdir -p failed for path /homeless-shelter/.matplotlib: [Errno 1] Operation not permitted: &#x27;/homeless-shelter&#x27;
Matplotlib created a temporary cache directory at /nix/build/nix-22082-1242309709/matplotlib-3c0ih1hk because there was an issue with the default path (/homeless-shelter/.matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.</pre>

python314Packages.sourmash
<pre>worker &#x27;gw2&#x27; crashed while running &#x27;tests/test_revindex.py::test_disk_revindex_ksize_wrong&#x27;
================== xdist: maximum crashed workers reached: 12 ==================
=========================== short test summary info ============================
FAILED tests/test_cmd_index.py::test_search_metagenome[rocksdb] - worker &#x27;gw0&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_search_metagenome[rocksdb]&#x27;
FAILED tests/test_revindex.py::test_disk_revindex_prefetch_to_revindex - worker &#x27;gw3&#x27; crashed while running &#x27;tests/test_revindex.py::test_disk_revindex_prefetch_to_revindex&#x27;
FAILED tests/test_index_protocol.py::test_index_bool[build_disk_revindex] - worker &#x27;gw1&#x27; crashed while running &#x27;tests/test_index_protocol.py::test_index_bool[build_disk_revindex]&#x27;
FAILED tests/test_cmd_index.py::test_gather[--linear---no-prefetch-rocksdb] - worker &#x27;gw5&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather[--linear---no-prefetch-rocksdb]&#x27;
FAILED tests/test_revindex.py::test_disk_revindex_prefetch_to_cg_colors_6 - worker &#x27;gw6&#x27; crashed while running &#x27;tests/test_revindex.py::test_disk_revindex_prefetch_to_cg_colors_6&#x27;
FAILED tests/test_index_protocol.py::test_index_select_basic[build_disk_revindex] - worker &#x27;gw7&#x27; crashed while running &#x27;tests/test_index_protocol.py::test_index_select_basic[build_disk_revindex]&#x27;
FAILED tests/test_cmd_index.py::test_gather[--no-linear---prefetch-rocksdb] - worker &#x27;gw4&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather[--no-linear---prefetch-rocksdb]&#x27;
FAILED tests/test_cmd_index.py::test_gather_metagenome_threshold_bp_low[--linear---prefetch-rocksdb] - worker &#x27;gw8&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather_metagenome_threshold_bp_low[--linear---prefetch-rocksdb]&#x27;
FAILED tests/test_cmd_index.py::test_gather_metagenome_picklist[rocksdb] - worker &#x27;gw9&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather_metagenome_picklist[rocksdb]&#x27;
FAILED tests/test_index_protocol.py::test_index_select_fail[build_disk_revindex] - worker &#x27;gw11&#x27; crashed while running &#x27;tests/test_index_protocol.py::test_index_select_fail[build_disk_revindex]&#x27;
FAILED tests/test_cmd_index.py::test_gather_metagenome[rocksdb] - worker &#x27;gw10&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather_metagenome[rocksdb]&#x27;
FAILED tests/test_cmd_index.py::test_gather_metagenome_threshold_bp_too_high[--no-linear---prefetch-rocksdb] - worker &#x27;gw12&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_gather_metagenome_threshold_bp_too_high[--no-linear---prefetch-rocksdb]&#x27;
FAILED tests/test_cmd_index.py::test_index_best_containment_threshold_5[rocksdb] - worker &#x27;gw13&#x27; crashed while running &#x27;tests/test_cmd_index.py::test_index_best_containment_threshold_5[rocksdb]&#x27;
FAILED tests/test_revindex.py::test_disk_revindex_ksize_wrong - worker &#x27;gw2&#x27; crashed while running &#x27;tests/test_revindex.py::test_disk_revindex_ksize_wrong&#x27;
====== 14 failed, 3163 passed, 8 skipped, 1 xfailed in 159.30s (0:02:39) =======
mkdir -p failed for path /homeless-shelter/.matplotlib: [Errno 1] Operation not permitted: &#x27;/homeless-shelter&#x27;
Matplotlib created a temporary cache directory at /nix/build/nix-22082-1242309710/matplotlib-4tzhrr99 because there was an issue with the default path (/homeless-shelter/.matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.</pre>
