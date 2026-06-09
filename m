From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pymdown-extensions:_10.21.2_?= =?utf-8?q?=E2=86=92_10.21.3?=
Date: Tue, 09 Jun 2026 23:34:14 +0000
Message-ID: <528107.c4665046828@nixpkgs.nixlore.dev>
In-Reply-To: <528107@nixpkgs.nixlore.dev>
References: <528107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528107#issuecomment-4665046828
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528107`
Commit: [`9c6576c9290b1f92ca04872f182151fc5bc6264a`](https://github.com/NixOS/nixpkgs/commit/9c6576c9290b1f92ca04872f182151fc5bc6264a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c6576c9290b1f92ca04872f182151fc5bc6264a..pull/528107/head))
Merge: [`546956e48e659456981c7b79dda4d8719103990a`](https://github.com/NixOS/nixpkgs/commit/546956e48e659456981c7b79dda4d8719103990a)

Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/26977030024

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 1 package failed to build:

- unblob

  :white_check_mark: 96 packages built:

- ark-pixel-font
- connect-box
- copier (python313Packages.copier)
- ghcherry
- ha-mcp
- hydrus
- internalallthethings
- marimo (python313Packages.marimo)
- mcp-nixos
- md2pdf
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- ntfy-sh
- open-webui
- oterm
- past-time
- payloadsallthethings
- prefect (python313Packages.prefect)
- python313Packages.canals
- python313Packages.connect-box3
- python313Packages.copier-template-tester
- python313Packages.cyclopts
- python313Packages.emmiai-noether
- python313Packages.fast-simplification
- python313Packages.fastmcp
- python313Packages.gstools
- python313Packages.md2pdf
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-embed-file-plugin
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-macros-plugin
- python313Packages.mkdocs-material
- python313Packages.mkdocs-mermaid2-plugin
- python313Packages.mkdocs-redoc-tag
- python313Packages.mkdocs-section-index
- python313Packages.mkdocs-table-reader-plugin
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.pykrige
- python313Packages.pymdown-extensions
- python313Packages.pyvista
- python314Packages.canals
- python314Packages.connect-box3
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.cyclopts
- python314Packages.emmiai-noether
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.marimo
- python314Packages.md2pdf
- python314Packages.mkdocs-autorefs
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-embed-file-plugin
- python314Packages.mkdocs-glightbox
- python314Packages.mkdocs-jupyter
- python314Packages.mkdocs-macros-plugin
- python314Packages.mkdocs-material
- python314Packages.mkdocs-mermaid2-plugin
- python314Packages.mkdocs-redoc-tag
- python314Packages.mkdocs-section-index
- python314Packages.mkdocs-table-reader-plugin
- python314Packages.mkdocstrings
- python314Packages.mkdocstrings-python
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.pykrige
- python314Packages.pymdown-extensions
- python314Packages.pyvista
- zensical

---

unblob
<pre>    safe_src.rename(safe_dst)
    ~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/pathlib/_local.py&quot;, line 767, in rename
    os.rename(self, target)
    ~~~~~~~~~^^^^^^^^^^^^^^
OSError: [Errno 18] Invalid cross-device link: &#x27;/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_b0/sample.v1.none.bin_extract/16-5254007.btrfs_stream_extract/o258-7-0&#x27; -&gt; &#x27;/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_b0/sample.v1.none.bin_extract/16-5254007.btrfs_stream_extract/data_samples/subdir&#x27;
2026-06-09 11:17.57 [debug    ] Processing directory           path=/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_b0/sample.v1.none.bin_extract/16-5254007.btrfs_stream_extract pid=4184
2026-06-09 11:17.57 [debug    ] Processing directory           path=/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_b0/sample.v1.none.bin_extract/16-5254007.btrfs_stream_extract/o258-7-0 pid=4188
2026-06-09 11:17.57 [debug    ] Processing directory           path=/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_b0/sample.v1.none.bin_extract/16-5254007.btrfs_stream_extract/data_samples pid=4186
------------------------------ Captured log call -------------------------------
INFO     unblob.sandbox.sandbox_impl:linux.rs:101 Activated FS access restrictions; rules=[Read(&quot;/&quot;), ReadWrite(&quot;/dev/shm&quot;), ReadWrite(&quot;/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_b0&quot;), RemoveDir(&quot;/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_b0&quot;), RemoveFile(&quot;/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_b0&quot;), MakeDir(&quot;/build/pytest-of-nixbld/pytest-0&quot;), ReadWrite(&quot;/dev/null&quot;), ReadWrite(&quot;/build/source&quot;)], status=FullyEnforced
=============================== warnings summary ===============================
tests/test_handlers.py: 1424 warnings
  /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=1435) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_handlers.py::test_all_handlers[filesystem.btrfs_stream] - AssertionError: Unexpected error reports
= 1 failed, 1110 passed, 1 skipped, 4 deselected, 4 xfailed, 1424 warnings in 323.81s (0:05:23) =</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 1 package failed to build:

- unblob

  :white_check_mark: 96 packages built:

- ark-pixel-font
- connect-box
- copier (python313Packages.copier)
- ghcherry
- ha-mcp
- hydrus
- internalallthethings
- marimo (python313Packages.marimo)
- mcp-nixos
- md2pdf
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- ntfy-sh
- open-webui
- oterm
- past-time
- payloadsallthethings
- prefect (python313Packages.prefect)
- python313Packages.canals
- python313Packages.connect-box3
- python313Packages.copier-template-tester
- python313Packages.cyclopts
- python313Packages.emmiai-noether
- python313Packages.fast-simplification
- python313Packages.fastmcp
- python313Packages.gstools
- python313Packages.md2pdf
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-embed-file-plugin
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-macros-plugin
- python313Packages.mkdocs-material
- python313Packages.mkdocs-mermaid2-plugin
- python313Packages.mkdocs-redoc-tag
- python313Packages.mkdocs-section-index
- python313Packages.mkdocs-table-reader-plugin
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.pykrige
- python313Packages.pymdown-extensions
- python313Packages.pyvista
- python314Packages.canals
- python314Packages.connect-box3
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.cyclopts
- python314Packages.emmiai-noether
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.marimo
- python314Packages.md2pdf
- python314Packages.mkdocs-autorefs
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-embed-file-plugin
- python314Packages.mkdocs-glightbox
- python314Packages.mkdocs-jupyter
- python314Packages.mkdocs-macros-plugin
- python314Packages.mkdocs-material
- python314Packages.mkdocs-mermaid2-plugin
- python314Packages.mkdocs-redoc-tag
- python314Packages.mkdocs-section-index
- python314Packages.mkdocs-table-reader-plugin
- python314Packages.mkdocstrings
- python314Packages.mkdocstrings-python
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.pykrige
- python314Packages.pymdown-extensions
- python314Packages.pyvista
- zensical

---

unblob
<pre>    safe_src.rename(safe_dst)
    ~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/lib/python3.13/pathlib/_local.py&quot;, line 767, in rename
    os.rename(self, target)
    ~~~~~~~~~^^^^^^^^^^^^^^
OSError: [Errno 18] Invalid cross-device link: &#x27;/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_b0/sample.v1.none.bin_extract/16-5254007.btrfs_stream_extract/o258-7-0&#x27; -&gt; &#x27;/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_b0/sample.v1.none.bin_extract/16-5254007.btrfs_stream_extract/data_samples/subdir&#x27;
2026-06-09 11:05.05 [debug    ] Processing directory           path=/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_b0/sample.v1.none.bin_extract/16-5254007.btrfs_stream_extract pid=4186
2026-06-09 11:05.05 [debug    ] Processing directory           path=/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_b0/sample.v1.none.bin_extract/16-5254007.btrfs_stream_extract/data_samples pid=4188
2026-06-09 11:05.05 [debug    ] Processing directory           path=/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_b0/sample.v1.none.bin_extract/16-5254007.btrfs_stream_extract/o258-7-0 pid=4190
------------------------------ Captured log call -------------------------------
INFO     unblob.sandbox.sandbox_impl:linux.rs:101 Activated FS access restrictions; rules=[Read(&quot;/&quot;), ReadWrite(&quot;/dev/shm&quot;), ReadWrite(&quot;/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_b0&quot;), RemoveDir(&quot;/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_b0&quot;), RemoveFile(&quot;/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_b0&quot;), MakeDir(&quot;/build/pytest-of-nixbld/pytest-0&quot;), ReadWrite(&quot;/dev/null&quot;), ReadWrite(&quot;/build/source&quot;)], status=FullyEnforced
=============================== warnings summary ===============================
tests/test_handlers.py: 1424 warnings
  /nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=1437) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_handlers.py::test_all_handlers[filesystem.btrfs_stream] - AssertionError: Unexpected error reports
= 1 failed, 1110 passed, 1 skipped, 4 deselected, 4 xfailed, 1424 warnings in 194.86s (0:03:14) =</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 37 packages failed to build:

- ark-pixel-font
- connect-box
- ghcherry
- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- past-time
- python313Packages.connect-box3
- python313Packages.cyclopts
- python313Packages.emmiai-noether
- python313Packages.fast-simplification
- python313Packages.gstools
- python313Packages.mkdocs-section-index
- python313Packages.pykrige
- python313Packages.pyvista
- python314Packages.connect-box3
- python314Packages.cyclopts
- python314Packages.emmiai-noether
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.mkdocs-section-index
- python314Packages.netbox-bgp
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.pykrige
- python314Packages.pyvista

  :white_check_mark: 40 packages built:

- copier (python313Packages.copier)
- internalallthethings
- md2pdf
- ntfy-sh
- payloadsallthethings
- python313Packages.canals
- python313Packages.copier-template-tester
- python313Packages.md2pdf
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-embed-file-plugin
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-macros-plugin
- python313Packages.mkdocs-material
- python313Packages.mkdocs-mermaid2-plugin
- python313Packages.mkdocs-redoc-tag
- python313Packages.mkdocs-table-reader-plugin
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.pymdown-extensions
- python314Packages.canals
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.md2pdf
- python314Packages.mkdocs-autorefs
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-embed-file-plugin
- python314Packages.mkdocs-glightbox
- python314Packages.mkdocs-jupyter
- python314Packages.mkdocs-macros-plugin
- python314Packages.mkdocs-material
- python314Packages.mkdocs-mermaid2-plugin
- python314Packages.mkdocs-redoc-tag
- python314Packages.mkdocs-table-reader-plugin
- python314Packages.mkdocstrings
- python314Packages.mkdocstrings-python
- python314Packages.pymdown-extensions
- unblob
- zensical

---

Error logs: `x86_64-darwin`

python313Packages.cyclopts
<pre>/nix/store/vns0mz4qfaaxclf6b15bf87y54hnm0di-python3.13-pexpect-4.9.0/lib/python3.13/site-packages/pexpect/expect.py:144: TIMEOUT
--------------------------- snapshot report summary ----------------------------
24 snapshots passed.
=========================== short test summary info ============================
FAILED tests/completion/test_behavior.py::test_behavior[zsh-equals-form-option-value] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-multi-positional-third] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-iterable-positional-rest] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-two-iterables-rest-owner] - pexpect.exceptions.TIMEOUT: &lt;pexpect.pty_spawn.spawn object at 0x110b8ca50&gt;
FAILED tests/completion/test_zsh.py::test_choice_with_single_quote - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_with_dollar - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_value_after_keyword_option - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_default_eq_form_value_completion_via_prepass - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_default_eq_form_value_completion_partial - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_default_eq_form_path_completion_via_prepass - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_requires_equals_eq_form_value_completion - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_value_option_repeatable_space_form - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_collection_option_repeats - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_multiple_iterable_positionals_emit_one_rest_spec - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_naked_tab_at_no_arg_subcommand_offers_help - pexpect.exceptions.TIMEOUT: Timeout exceeded.
==== 15 failed, 2361 passed, 6 skipped, 16 deselected in 764.67s (0:12:44) =====</pre>

python313Packages.mkdocs-section-index
<pre>ERROR tests/test_integration.py::test_nav_basic[readthedocs-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
======================== 16 passed, 20 errors in 5.52s =========================</pre>

python314Packages.cyclopts
<pre>FAILED tests/completion/test_behavior.py::test_behavior[zsh-equals-form-option-value] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-help-at-nested-depth] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-multi-positional-third] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-iterable-positional-rest] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-two-iterables-rest-owner] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_with_whitespace - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_with_single_quote - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_with_backtick - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_with_dollar - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_value_after_keyword_option - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_default_space_form_value_completion - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_default_eq_form_value_completion_via_prepass - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_default_eq_form_value_completion_partial - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_default_eq_form_path_completion_via_prepass - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_requires_equals_eq_form_value_completion - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_value_option_repeatable_space_form - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_collection_option_repeats - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_multiple_iterable_positionals_emit_one_rest_spec - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_naked_tab_at_no_arg_subcommand_offers_help - pexpect.exceptions.TIMEOUT: Timeout exceeded.
==== 32 failed, 2345 passed, 5 skipped, 16 deselected in 1043.97s (0:17:23) ====</pre>

python314Packages.mkdocs-section-index
<pre>ERROR tests/test_integration.py::test_nav_basic[readthedocs-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
======================== 16 passed, 20 errors in 1.97s =========================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 3 packages failed to build:

- hydrus
- python313Packages.mkdocs-section-index
- python314Packages.mkdocs-section-index

  :white_check_mark: 84 packages built:

- ark-pixel-font
- connect-box
- copier (python313Packages.copier)
- ghcherry
- ha-mcp
- internalallthethings
- marimo (python313Packages.marimo)
- mcp-nixos
- md2pdf
- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- ntfy-sh
- oterm
- past-time
- payloadsallthethings
- prefect (python313Packages.prefect)
- python313Packages.canals
- python313Packages.connect-box3
- python313Packages.copier-template-tester
- python313Packages.cyclopts
- python313Packages.emmiai-noether
- python313Packages.fast-simplification
- python313Packages.fastmcp
- python313Packages.gstools
- python313Packages.md2pdf
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-embed-file-plugin
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-macros-plugin
- python313Packages.mkdocs-material
- python313Packages.mkdocs-mermaid2-plugin
- python313Packages.mkdocs-redoc-tag
- python313Packages.mkdocs-table-reader-plugin
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.pykrige
- python313Packages.pymdown-extensions
- python313Packages.pyvista
- python314Packages.canals
- python314Packages.connect-box3
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.cyclopts
- python314Packages.emmiai-noether
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.marimo
- python314Packages.md2pdf
- python314Packages.mkdocs-autorefs
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-embed-file-plugin
- python314Packages.mkdocs-glightbox
- python314Packages.mkdocs-jupyter
- python314Packages.mkdocs-macros-plugin
- python314Packages.mkdocs-material
- python314Packages.mkdocs-mermaid2-plugin
- python314Packages.mkdocs-redoc-tag
- python314Packages.mkdocs-table-reader-plugin
- python314Packages.mkdocstrings
- python314Packages.mkdocstrings-python
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.pykrige
- python314Packages.pymdown-extensions
- python314Packages.pyvista
- unblob
- zensical

---

python313Packages.mkdocs-section-index
<pre>ERROR tests/test_integration.py::test_nav_basic[readthedocs-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
======================== 16 passed, 20 errors in 1.91s =========================</pre>

python314Packages.mkdocs-section-index
<pre>ERROR tests/test_integration.py::test_nav_basic[readthedocs-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
======================== 16 passed, 20 errors in 0.38s =========================</pre>
