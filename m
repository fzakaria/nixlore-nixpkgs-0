From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymdown-extensions: 10.21.3 -> 11.0.1
Date: Sun, 09 Aug 2026 06:07:54 +0000
Message-ID: <550702.c5230081625@nixpkgs.nixlore.dev>
In-Reply-To: <550702@nixpkgs.nixlore.dev>
References: <550702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550702#issuecomment-5230081625
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550702`
Commit: `7c575a1351d4f8d3cee4946dcfb7454f163a3d64`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 3 packages failed to build:

- netboxPlugins.netbox-custom-objects
- python313Packages.mkdocs-embed-file-plugin
- python314Packages.mkdocs-embed-file-plugin

  :white_check_mark: 120 packages built:

- adscan
- ark-pixel-font
- bambuddy
- cai
- connect-box
- copier
- ghcherry
- ha-mcp
- hydrus
- internalallthethings
- lasuite-docs
- marimo
- mcp-nixos
- md2pdf
- music-assistant
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python314Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python314Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python314Packages.netbox-contract)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python314Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python314Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python314Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python314Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python314Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python314Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python314Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python314Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python314Packages.netbox-topology-views)
- ntfy-sh
- open-webui
- oterm
- past-time
- payloadsallthethings
- pdf-mcp
- prefect
- python313Packages.canals
- python313Packages.connect-box3
- python313Packages.copier
- python313Packages.copier-template-tester
- python313Packages.cyclopts
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.fast-simplification
- python313Packages.fastmcp
- python313Packages.griffecli
- python313Packages.griffelib
- python313Packages.gstools
- python313Packages.marimo
- python313Packages.md2pdf
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-awesome-nav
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
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.openai-agents
- python313Packages.prefect
- python313Packages.pydantic-ai-slim
- python313Packages.pykrige
- python313Packages.pylitterbot
- python313Packages.pymdown-extensions
- python313Packages.pyvista
- python314Packages.canals
- python314Packages.connect-box3
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.cyclopts
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.fast-simplification
- python314Packages.fastmcp
- python314Packages.griffecli
- python314Packages.griffelib
- python314Packages.gstools
- python314Packages.marimo
- python314Packages.md2pdf
- python314Packages.mkdocs-autorefs
- python314Packages.mkdocs-awesome-nav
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
- python314Packages.openai-agents
- python314Packages.prefect
- python314Packages.pydantic-ai-slim
- python314Packages.pykrige
- python314Packages.pylitterbot
- python314Packages.pymdown-extensions
- python314Packages.pyvista
- tests.config-nix-unit
- tests.home-assistant-components.litterrobot
- zensical

---

Error logs: `x86_64-linux`

netboxPlugins.netbox-custom-objects
<pre>Traceback (most recent call last):
  File &quot;/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for netbox-custom-objects</pre>

python313Packages.mkdocs-embed-file-plugin
<pre>stripping (with command strip and flags -S -p) in  /nix/store/p10mi2i7gx96zqa9iqbap86llc6zqmy6-python3.13-mkdocs-embed-file-plugin-2.1.5/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/2sh1ir2afpdmd78pzms01648yhm3i9vz-python3.13-mkdocs-embed-file-plugin-2.1.5-dist
checking for references to /build/ in /nix/store/2sh1ir2afpdmd78pzms01648yhm3i9vz-python3.13-mkdocs-embed-file-plugin-2.1.5-dist...
patching script interpreter paths in /nix/store/2sh1ir2afpdmd78pzms01648yhm3i9vz-python3.13-mkdocs-embed-file-plugin-2.1.5-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: mkdocs_embed_file_plugins
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;mkdocs-embed-file-plugin&#x27; derivation has version &#x27;2.1.5&#x27; but .dist-info/METADATA specifies version &#x27;2.1.4&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.mkdocs-embed-file-plugin
<pre>stripping (with command strip and flags -S -p) in  /nix/store/m5q9fl50l0h8lcrcgbg2yapavgvjzrcd-python3.14-mkdocs-embed-file-plugin-2.1.5/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/sgqqwbdknajv2mg55i4ai5bsx0d0i9hl-python3.14-mkdocs-embed-file-plugin-2.1.5-dist
checking for references to /build/ in /nix/store/sgqqwbdknajv2mg55i4ai5bsx0d0i9hl-python3.14-mkdocs-embed-file-plugin-2.1.5-dist...
patching script interpreter paths in /nix/store/sgqqwbdknajv2mg55i4ai5bsx0d0i9hl-python3.14-mkdocs-embed-file-plugin-2.1.5-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: mkdocs_embed_file_plugins
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;mkdocs-embed-file-plugin&#x27; derivation has version &#x27;2.1.5&#x27; but .dist-info/METADATA specifies version &#x27;2.1.4&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
