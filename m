From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] python3Packages.pymdown-extensions: 10.21.2 -> 10.21.3
Date: Wed, 12 Aug 2026 19:37:25 +0000
Message-ID: <551998.c5271926593@nixpkgs.nixlore.dev>
In-Reply-To: <551998@nixpkgs.nixlore.dev>
References: <551998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551998#issuecomment-5271926593
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551998`
Commit: `8308b7cec6eb1d4ebdedbb1d7e3a70dae80b0490`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 1 package failed to build:

- unblob

  :white_check_mark: 86 packages built:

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
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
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
tests/test_handlers.py: 10912 warnings
  /nix/store/kxdkzc079hlg9ifg4lhjvyi2w7qwpshx-python3-3.13.14/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=1510) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/handlers/archive/test_tar.py::test_extractall_ignores_gnu_timestamp_prefix - AssertionError: assert False
= 1 failed, 1039 passed, 1 skipped, 4 deselected, 10912 warnings in 69.75s (0:01:09) =</pre>

The `unblob` failure is unrelated and reproduces with the same failing test on exact base `04a3babd`.
