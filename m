From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qasync: don't propagate pyqt5, use pyqt6 for checks
Date: Tue, 10 Mar 2026 08:23:59 +0000
Message-ID: <498437.c4029550611@nixpkgs.nixlore.dev>
In-Reply-To: <498437@nixpkgs.nixlore.dev>
References: <498437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498437#issuecomment-4029550611
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498437`
Commit: `918a7654f24e8fc9ba148de090f882ecb1ade883`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.orange-widget-base
- python313Packages.orange-widget-base.dist
- python314Packages.orange-widget-base
- python314Packages.orange-widget-base.dist

  :x: 6 packages failed to build:

- openfreebuds
- openfreebuds.dist
- python313Packages.orange-canvas-core
- python313Packages.orange-canvas-core.dist
- python314Packages.orange-canvas-core
- python314Packages.orange-canvas-core.dist

  :white_check_mark: 4 packages built:

- python313Packages.qasync
- python313Packages.qasync.dist
- python314Packages.qasync
- python314Packages.qasync.dist

---

Error logs: `x86_64-linux`

openfreebuds
<pre> - Adding openfreebuds_qt/utils/mpris/__init__.py -&gt; openfreebuds_qt/utils/mpris/__init__.py
 - Adding openfreebuds_qt/utils/mpris/service.py -&gt; openfreebuds_qt/utils/mpris/service.py
 - Adding openfreebuds_qt/utils/qt_utils.py -&gt; openfreebuds_qt/utils/qt_utils.py
 - Adding openfreebuds_qt/utils/report_tool.py -&gt; openfreebuds_qt/utils/report_tool.py
 - Adding openfreebuds_qt/utils/updater/__init__.py -&gt; openfreebuds_qt/utils/updater/__init__.py
 - Adding openfreebuds_qt/utils/updater/service.py -&gt; openfreebuds_qt/utils/updater/service.py
 - Adding openfreebuds_qt/version_info.py -&gt; openfreebuds_qt/version_info.py
 - Adding openfreebuds-0.17.1.dist-info/RECORD -&gt; openfreebuds-0.17.1.dist-info/RECORD
Successfully built openfreebuds-0.17.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/openfreebuds-0.17.1...OK
Repacking wheel as ./openfreebuds-0.17.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for openfreebuds-0.17.1-py3-none-any.whl
  - pillow&lt;12.0.0,&gt;=11.0.0 not satisfied by version 12.1.0</pre>

python313Packages.orange-canvas-core
<pre>Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: orangecanvas
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=orangecanvas/canvas/items/tests/test_graphicstextitem.py -k not\ \(test_create_new_window\)\ and\ not\ \(test_dont_load_swp_on_new_window\)\ and\ not\ \(test_editlinksnode\)\ and\ not\ \(test_flattened\)\ and\ not\ \(test_links_edit\)\ and\ not\ \(test_links_edit_widget\)\ and\ not\ \(test_new_window\)\ and\ not\ \(test_toolbox\)\ and\ not\ \(test_tooltree_registry\)\ and\ not\ \(test_widgettoolgrid\)
ERROR: pytest-qt requires either PySide6, PyQt5 or PyQt6 installed.
  PyQt5.QtCore: No module named &#x27;PyQt5&#x27;
  PyQt6.QtCore: No module named &#x27;PyQt6&#x27;
  PySide6.QtCore: No module named &#x27;PySide6&#x27;
</pre>
