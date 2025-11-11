From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mkdocs-material: 9.6.23 -> 9.7.0
Date: Tue, 11 Nov 2025 18:41:06 +0000
Message-ID: <460713.c3518295973@nixpkgs.nixlore.dev>
In-Reply-To: <460713@nixpkgs.nixlore.dev>
References: <460713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460713#issuecomment-3518295973
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460713`
Commit: `2e10bc8d0dee4ebc94862f72daaade9be7d3c915`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_2

  :x: 4 packages failed to build:

- python312Packages.mkdocs-glightbox
- python312Packages.mkdocs-glightbox.dist
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist

  :white_check_mark: 96 packages built:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- hydrus
- hydrus.doc
- netbox (netbox_4_3)
- ntfy-sh
- payloadsallthethings
- payloadsallthethings.doc
- python312Packages.canals
- python312Packages.canals.dist
- python312Packages.copier
- python312Packages.copier-template-tester
- python312Packages.copier-template-tester.dist
- python312Packages.copier.dist
- python312Packages.mkdocs-autorefs
- python312Packages.mkdocs-autorefs.dist
- python312Packages.mkdocs-awesome-nav
- python312Packages.mkdocs-awesome-nav.dist
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist
- python312Packages.mkdocs-macros-plugin
- python312Packages.mkdocs-macros-plugin.dist
- python312Packages.mkdocs-material
- python312Packages.mkdocs-material.dist
- python312Packages.mkdocs-mermaid2-plugin
- python312Packages.mkdocs-mermaid2-plugin.dist
- python312Packages.mkdocs-redoc-tag
- python312Packages.mkdocs-redoc-tag.dist
- python312Packages.mkdocs-table-reader-plugin
- python312Packages.mkdocs-table-reader-plugin.dist
- python312Packages.mkdocstrings
- python312Packages.mkdocstrings-python
- python312Packages.mkdocstrings-python.dist
- python312Packages.mkdocstrings.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python313Packages.canals
- python313Packages.canals.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-autorefs.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
- python313Packages.mkdocs-macros-plugin
- python313Packages.mkdocs-macros-plugin.dist
- python313Packages.mkdocs-material
- python313Packages.mkdocs-material.dist
- python313Packages.mkdocs-mermaid2-plugin
- python313Packages.mkdocs-mermaid2-plugin.dist
- python313Packages.mkdocs-redoc-tag
- python313Packages.mkdocs-redoc-tag.dist
- python313Packages.mkdocs-table-reader-plugin
- python313Packages.mkdocs-table-reader-plugin.dist
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.mkdocstrings-python.dist
- python313Packages.mkdocstrings.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist

---

Error logs: `x86_64-linux`

python312Packages.mkdocs-glightbox
<pre>
            except Exception as e:
                if not catch_exceptions:
                    raise
                exception = e
                exit_code = 1
                exc_info = sys.exc_info()
            finally:
                sys.stdout.flush()
                sys.stderr.flush()
&gt;               stdout = outstreams[0].getvalue()
                         ^^^^^^^^^^^^^^^^^^^^^^^^
E               ValueError: I/O operation on closed file.

/nix/store/0ps97iv49pdpal2ziybj12rx6fl0b9na-python3.12-click-8.2.1/lib/python3.12/site-packages/click/testing.py:521: ValueError
------------------------------ Captured log call -------------------------------
WARNING  mkdocs_glightbox.plugin:plugin.py:221 Error in wrapping img tag with anchor tag: &#x27;NoneType&#x27; object has no attribute &#x27;group&#x27; &lt;img data-title=&quot;example&quot; /&gt;
=========================== short test summary info ============================
FAILED tests/test_builds.py::test_error - ValueError: I/O operation on closed file.
================== 1 failed, 23 passed, 1 deselected in 5.66s ==================</pre>

python313Packages.mkdocs-glightbox
<pre>
            except Exception as e:
                if not catch_exceptions:
                    raise
                exception = e
                exit_code = 1
                exc_info = sys.exc_info()
            finally:
                sys.stdout.flush()
                sys.stderr.flush()
&gt;               stdout = outstreams[0].getvalue()
                         ^^^^^^^^^^^^^^^^^^^^^^^^
E               ValueError: I/O operation on closed file.

/nix/store/ly55rdnf8iaaw246zq5l677s7k3b0689-python3.13-click-8.2.1/lib/python3.13/site-packages/click/testing.py:521: ValueError
------------------------------ Captured log call -------------------------------
WARNING  mkdocs_glightbox.plugin:plugin.py:221 Error in wrapping img tag with anchor tag: &#x27;NoneType&#x27; object has no attribute &#x27;group&#x27; &lt;img data-title=&quot;example&quot; /&gt;
=========================== short test summary info ============================
FAILED tests/test_builds.py::test_error - ValueError: I/O operation on closed file.
================== 1 failed, 23 passed, 1 deselected in 2.30s ==================</pre>
