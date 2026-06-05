From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pymdown-extensions:_10.21.2_?= =?utf-8?q?=E2=86=92_10.21.3?=
Date: Fri, 05 Jun 2026 10:28:30 +0000
Message-ID: <528107.c4630565096@nixpkgs.nixlore.dev>
In-Reply-To: <528107@nixpkgs.nixlore.dev>
References: <528107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528107#issuecomment-4630565096
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528107`
Commit: [`9928584f7854a4a30890699142fa565b5f89184c`](https://github.com/NixOS/nixpkgs/commit/9928584f7854a4a30890699142fa565b5f89184c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9928584f7854a4a30890699142fa565b5f89184c..pull/528107/head))
Merge: [`85e94ddaecaa5fe24f7933a2e007148cd183116b`](https://github.com/NixOS/nixpkgs/commit/85e94ddaecaa5fe24f7933a2e007148cd183116b)

Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/26977030024

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 3 packages failed to build:

- python313Packages.emmiai-noether
- python314Packages.emmiai-noether
- unblob

  :white_check_mark: 94 packages built:

- ark-pixel-font
- connect-box
- copier (python313Packages.copier)
- gh-cherry-pick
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

python313Packages.emmiai-noether
<pre>adding &#x27;noether/training/trainers/types.py&#x27;
adding &#x27;noether/training/trainers/weighted_loss.py&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/METADATA&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/WHEEL&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/top_level.txt&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built emmiai_noether-2.0.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/emmiai_noether-2.0.0...OK
Repacking wheel as ./emmiai_noether-2.0.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for emmiai_noether-2.0.0-py3-none-any.whl
  - torch==2.11.0 not satisfied by version 2.12.0</pre>

unblob
<pre>        finally:
            extractor.close()

        assert extractor.reports == []
        assert caught == []
&gt;       assert (tmp_path / &quot;extract&quot; / &quot;Vagrantfile&quot;).is_file()
E       AssertionError: assert False
E        +  where False = is_file()
E        +    where is_file = ((PosixPath(&#x27;/build/pytest-of-nixbld/pytest-0/test_extractall_ignores_gnu_ti0&#x27;) / &#x27;extract&#x27;) / &#x27;Vagrantfile&#x27;).is_file

tests/handlers/archive/test_tar.py:405: AssertionError
=============================== warnings summary ===============================
tests/test_handlers.py: 1364 warnings
  /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=1510) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/handlers/archive/test_tar.py::test_extractall_ignores_gnu_timestamp_prefix - AssertionError: assert False
= 1 failed, 1039 passed, 1 skipped, 4 deselected, 1364 warnings in 321.81s (0:05:21) =</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 3 packages failed to build:

- python313Packages.emmiai-noether
- python314Packages.emmiai-noether
- unblob

  :white_check_mark: 94 packages built:

- ark-pixel-font
- connect-box
- copier (python313Packages.copier)
- gh-cherry-pick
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

python313Packages.emmiai-noether
<pre>adding &#x27;noether/training/trainers/types.py&#x27;
adding &#x27;noether/training/trainers/weighted_loss.py&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/METADATA&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/WHEEL&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/top_level.txt&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built emmiai_noether-2.0.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/emmiai_noether-2.0.0...OK
Repacking wheel as ./emmiai_noether-2.0.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for emmiai_noether-2.0.0-py3-none-any.whl
  - torch==2.11.0 not satisfied by version 2.12.0</pre>

unblob
<pre>        finally:
            extractor.close()

        assert extractor.reports == []
        assert caught == []
&gt;       assert (tmp_path / &quot;extract&quot; / &quot;Vagrantfile&quot;).is_file()
E       AssertionError: assert False
E        +  where False = is_file()
E        +    where is_file = ((PosixPath(&#x27;/build/pytest-of-nixbld/pytest-0/test_extractall_ignores_gnu_ti0&#x27;) / &#x27;extract&#x27;) / &#x27;Vagrantfile&#x27;).is_file

tests/handlers/archive/test_tar.py:405: AssertionError
=============================== warnings summary ===============================
tests/test_handlers.py: 1364 warnings
  /nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=1511) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/handlers/archive/test_tar.py::test_extractall_ignores_gnu_timestamp_prefix - AssertionError: assert False
= 1 failed, 1039 passed, 1 skipped, 4 deselected, 1364 warnings in 113.81s (0:01:53) =</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 33 packages failed to build:

- ark-pixel-font
- md2pdf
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
- ntfy-sh
- python313Packages.emmiai-noether
- python313Packages.md2pdf
- python313Packages.mkdocs-section-index
- python314Packages.connect-box3
- python314Packages.cyclopts
- python314Packages.emmiai-noether
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.md2pdf
- python314Packages.mkdocs-section-index
- python314Packages.netbox-bgp
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.pykrige
- python314Packages.pyvista
- unblob

  :white_check_mark: 44 packages built:

- connect-box
- copier (python313Packages.copier)
- gh-cherry-pick
- internalallthethings
- past-time
- payloadsallthethings
- python313Packages.canals
- python313Packages.connect-box3
- python313Packages.copier-template-tester
- python313Packages.cyclopts
- python313Packages.fast-simplification
- python313Packages.gstools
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
- python314Packages.copier
- python314Packages.copier-template-tester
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
- zensical

---

Error logs: `x86_64-darwin`

ntfy-sh
<pre> │  MkDocs 2.0, the underlying framework of Material for MkDocs,
 │  will introduce backward-incompatible changes, including:
 │
 │  × All plugins will stop working – the plugin system has been removed
 │  × All theme overrides will break – the theming system has been rewritten
 │  × No migration path exists – existing projects cannot be upgraded
 │  × Closed contribution model – community members can&#x27;t report bugs
 │  × Currently unlicensed – unsuitable for production use
 │
 │  Our full analysis:
 │
 │  https://squidfunk.github.io/mkdocs-material/blog/2026/02/18/mkdocs-2.0/

INFO    -  Cleaning site directory
INFO    -  Building documentation to directory: /nix/build/nix-14708-3580690220/source/server/docs
INFO    -  Documentation built in 11.88 seconds
Building subPackage .
# heckel.io/ntfy/v2/cmd
cmd/serve.go:539:26: undefined: maybeRunAsService
cmd/serve.go:547:5: undefined: sigHandlerConfigReload</pre>

python313Packages.emmiai-noether
<pre>adding &#x27;noether/training/trainers/types.py&#x27;
adding &#x27;noether/training/trainers/weighted_loss.py&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/METADATA&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/WHEEL&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/top_level.txt&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-x86_64/wheel
Successfully built emmiai_noether-2.0.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-14708-3580690209/source/dist /nix/build/nix-14708-3580690209/source
Unpacking to: unpacked/emmiai_noether-2.0.0...OK
Repacking wheel as ./emmiai_noether-2.0.0-py3-none-any.whl...OK
/nix/build/nix-14708-3580690209/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for emmiai_noether-2.0.0-py3-none-any.whl
  - torch==2.11.0 not satisfied by version 2.12.0</pre>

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
======================== 16 passed, 20 errors in 3.35s =========================</pre>

python314Packages.cyclopts
<pre>E           delayafterclose: 0.1
E           delayafterterminate: 0.1
E           searcher: searcher_re:
E               0: re.compile(&#x27;ZTEST&gt; &#x27;)

/nix/store/flfjk7nlkf6i8s4ky1dx5i99s0jn64yj-python3.14-pexpect-4.9.0/lib/python3.14/site-packages/pexpect/expect.py:144: TIMEOUT
--------------------------- snapshot report summary ----------------------------
24 snapshots passed.
=========================== short test summary info ============================
FAILED tests/completion/test_behavior.py::test_behavior[zsh-all-flags] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-help-at-nested-depth] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-multi-positional-third] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-iterable-positional-rest] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-two-iterables-rest-owner] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_with_whitespace - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_with_single_quote - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_with_dollar - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_default_eq_form_path_completion_via_prepass - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_requires_equals_eq_form_value_completion - pexpect.exceptions.TIMEOUT: Timeout exceeded.
==== 10 failed, 2367 passed, 5 skipped, 16 deselected in 837.34s (0:13:57) =====</pre>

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
======================== 16 passed, 20 errors in 2.42s =========================</pre>

unblob
<pre>        finally:
            extractor.close()

        assert extractor.reports == []
        assert caught == []
&gt;       assert (tmp_path / &quot;extract&quot; / &quot;Vagrantfile&quot;).is_file()
E       AssertionError: assert False
E        +  where False = is_file()
E        +    where is_file = ((PosixPath(&#x27;/nix/build/nix-14708-3580690232/pytest-of-_nixbld2/pytest-0/test_extractall_ignores_gnu_ti0&#x27;) / &#x27;extract&#x27;) / &#x27;Vagrantfile&#x27;).is_file

tests/handlers/archive/test_tar.py:405: AssertionError
=============================== warnings summary ===============================
tests/test_handlers.py: 1017 warnings
  /nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=45471) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/handlers/archive/test_tar.py::test_extractall_ignores_gnu_timestamp_prefix - AssertionError: assert False
= 1 failed, 1034 passed, 6 skipped, 4 deselected, 1017 warnings in 513.40s (0:08:33) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 26 packages failed to build:

- hydrus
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
- python313Packages.emmiai-noether
- python313Packages.mkdocs-section-index
- python314Packages.emmiai-noether
- python314Packages.mkdocs-section-index
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- unblob

  :white_check_mark: 61 packages built:

- ark-pixel-font
- connect-box
- copier (python313Packages.copier)
- gh-cherry-pick
- ha-mcp
- internalallthethings
- marimo (python313Packages.marimo)
- mcp-nixos
- md2pdf
- oterm
- past-time
- payloadsallthethings
- prefect (python313Packages.prefect)
- python313Packages.canals
- python313Packages.connect-box3
- python313Packages.copier-template-tester
- python313Packages.cyclopts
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
- python314Packages.pykrige
- python314Packages.pymdown-extensions
- python314Packages.pyvista
- zensical

---

Error logs: `aarch64-darwin`

ntfy-sh
<pre> │  MkDocs 2.0, the underlying framework of Material for MkDocs,
 │  will introduce backward-incompatible changes, including:
 │
 │  × All plugins will stop working – the plugin system has been removed
 │  × All theme overrides will break – the theming system has been rewritten
 │  × No migration path exists – existing projects cannot be upgraded
 │  × Closed contribution model – community members can&#x27;t report bugs
 │  × Currently unlicensed – unsuitable for production use
 │
 │  Our full analysis:
 │
 │  https://squidfunk.github.io/mkdocs-material/blog/2026/02/18/mkdocs-2.0/

INFO    -  Cleaning site directory
INFO    -  Building documentation to directory: /nix/build/nix-8955-522281744/source/server/docs
INFO    -  Documentation built in 2.22 seconds
Building subPackage .
# heckel.io/ntfy/v2/cmd
cmd/serve.go:539:26: undefined: maybeRunAsService
cmd/serve.go:547:5: undefined: sigHandlerConfigReload</pre>

python313Packages.emmiai-noether
<pre>adding &#x27;noether/training/trainers/types.py&#x27;
adding &#x27;noether/training/trainers/weighted_loss.py&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/METADATA&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/WHEEL&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/top_level.txt&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built emmiai_noether-2.0.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-8955-522281771/source/dist /nix/build/nix-8955-522281771/source
Unpacking to: unpacked/emmiai_noether-2.0.0...OK
Repacking wheel as ./emmiai_noether-2.0.0-py3-none-any.whl...OK
/nix/build/nix-8955-522281771/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for emmiai_noether-2.0.0-py3-none-any.whl
  - torch==2.11.0 not satisfied by version 2.12.0</pre>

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
======================== 16 passed, 20 errors in 0.84s =========================</pre>

python314Packages.emmiai-noether
<pre>adding &#x27;noether/training/trainers/types.py&#x27;
adding &#x27;noether/training/trainers/weighted_loss.py&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/METADATA&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/WHEEL&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/top_level.txt&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built emmiai_noether-2.0.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-8955-522281784/source/dist /nix/build/nix-8955-522281784/source
Unpacking to: unpacked/emmiai_noether-2.0.0...OK
Repacking wheel as ./emmiai_noether-2.0.0-py3-none-any.whl...OK
/nix/build/nix-8955-522281784/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for emmiai_noether-2.0.0-py3-none-any.whl
  - torch==2.11.0 not satisfied by version 2.12.0</pre>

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
======================== 16 passed, 20 errors in 1.50s =========================</pre>

unblob
<pre>        finally:
            extractor.close()

        assert extractor.reports == []
        assert caught == []
&gt;       assert (tmp_path / &quot;extract&quot; / &quot;Vagrantfile&quot;).is_file()
E       AssertionError: assert False
E        +  where False = is_file()
E        +    where is_file = ((PosixPath(&#x27;/nix/build/nix-8955-522281803/pytest-of-_nixbld1/pytest-0/test_extractall_ignores_gnu_ti0&#x27;) / &#x27;extract&#x27;) / &#x27;Vagrantfile&#x27;).is_file

tests/handlers/archive/test_tar.py:405: AssertionError
=============================== warnings summary ===============================
tests/test_handlers.py: 1017 warnings
  /nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=56808) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/handlers/archive/test_tar.py::test_extractall_ignores_gnu_timestamp_prefix - AssertionError: assert False
= 1 failed, 1034 passed, 6 skipped, 4 deselected, 1017 warnings in 121.62s (0:02:01) =</pre>
