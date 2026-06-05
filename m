From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.anyqt: migrate to pyproject
Date: Fri, 05 Jun 2026 02:49:15 +0000
Message-ID: <527956.c4627672649@nixpkgs.nixlore.dev>
In-Reply-To: <527956@nixpkgs.nixlore.dev>
References: <527956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527956#issuecomment-4627672649
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527956`
Commit: [`07d5c6bc856f2a76287a070e2df4e7f6cf14f478`](https://github.com/NixOS/nixpkgs/commit/07d5c6bc856f2a76287a070e2df4e7f6cf14f478) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/07d5c6bc856f2a76287a070e2df4e7f6cf14f478..pull/527956/head))
Merge: [`9da37e2c96833a9e7fc2bb7baaf5fc867167fca9`](https://github.com/NixOS/nixpkgs/commit/9da37e2c96833a9e7fc2bb7baaf5fc867167fca9)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26992121563

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.anyqt
- python313Packages.anyqt.dist
- python314Packages.anyqt
- python314Packages.anyqt.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.anyqt
- python313Packages.anyqt.dist
- python314Packages.anyqt
- python314Packages.anyqt.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.anyqt
- python313Packages.anyqt.dist
- python314Packages.anyqt
- python314Packages.anyqt.dist

---

Error logs: `x86_64-darwin`

python313Packages.anyqt
<pre>  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: PyQt5.QtCore, PyQt5.QtGui, PyQt5.QtWidgets, PyQt5.QtTest (total: 4)
/nix/store/9s3chbv8g8jn6dj0m0ghhbmbbfagnzjv-pytest-check-hook/nix-support/setup-hook: line 23: 10858 Segmentation fault: 11     /nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.anyqt
<pre>  Binary file &quot;/nix/store/gj544jn93rgz8n9nlvyjqdrnn7i57gp8-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib&quot;, at _ZN16QLibrarySettingsC1Ev+0x16 [0x10dd3e436]
  Binary file &quot;/nix/store/gj544jn93rgz8n9nlvyjqdrnn7i57gp8-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib&quot;, at _ZN19QLibraryInfoPrivate13configurationEv+0x94 [0x10dd3f844]
  Binary file &quot;/nix/store/gj544jn93rgz8n9nlvyjqdrnn7i57gp8-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib&quot;, at _ZN12QLibraryInfo8locationENS_15LibraryLocationE+0x34 [0x10dd3eb34]
  Binary file &quot;/nix/store/gj544jn93rgz8n9nlvyjqdrnn7i57gp8-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib&quot;, at _ZN16QCoreApplication18libraryPathsLockedEv+0x451 [0x10df21e91]
  Binary file &quot;/nix/store/gj544jn93rgz8n9nlvyjqdrnn7i57gp8-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib&quot;, at _ZN16QCoreApplication12libraryPathsEv+0x2b [0x10df1e35b]
  Binary file &quot;/nix/store/gj544jn93rgz8n9nlvyjqdrnn7i57gp8-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib&quot;, at _ZN14QFactoryLoader6updateEv+0x32 [0x10df0da82]
  Binary file &quot;/nix/store/gj544jn93rgz8n9nlvyjqdrnn7i57gp8-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib&quot;, at _ZN14QFactoryLoaderC2EPKcRK7QStringN2Qt15CaseSensitivityE+0xf2 [0x10df0f732]
  Binary file &quot;/nix/store/gj544jn93rgz8n9nlvyjqdrnn7i57gp8-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib&quot;, at _ZN13QGlobalStaticI14QFactoryLoaderL_ZN12_GLOBAL__N_112Q_QGS_loader13innerFunctionEvEL_ZNS2_5guardEEEclEv+0xe1 [0x113cd2ca1]
  Binary file &quot;/nix/store/gj544jn93rgz8n9nlvyjqdrnn7i57gp8-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib&quot;, at _ZN27QPlatformIntegrationFactory4keysERK7QString+0x240 [0x113cd2f70]
  Binary file &quot;/nix/store/gj544jn93rgz8n9nlvyjqdrnn7i57gp8-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib&quot;, at _ZN22QGuiApplicationPrivate25createPlatformIntegrationEv+0x6eb [0x113ce081b]
  Binary file &quot;/nix/store/gj544jn93rgz8n9nlvyjqdrnn7i57gp8-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib&quot;, at _ZN22QGuiApplicationPrivate21createEventDispatcherEv+0x1b [0x113ce17fb]
  Binary file &quot;/nix/store/gj544jn93rgz8n9nlvyjqdrnn7i57gp8-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib&quot;, at _ZN23QCoreApplicationPrivate4initEv+0x477 [0x10df1de37]
  Binary file &quot;/nix/store/gj544jn93rgz8n9nlvyjqdrnn7i57gp8-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib&quot;, at _ZN22QGuiApplicationPrivate4initEv+0x36 [0x113cdc416]
  Binary file &quot;/nix/store/gj544jn93rgz8n9nlvyjqdrnn7i57gp8-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib&quot;, at _ZN19QApplicationPrivate4initEv+0x2b [0x112d56deb]
  Binary file &quot;/nix/store/qwxqifa14cimj6ah57gq5pfsd0ca9gsm-python3.14-pyqt5-5.15.10/lib/python3.14/site-packages/PyQt5/QtWidgets.abi3.so&quot;, at _ZL22init_type_QApplicationP17_sipSimpleWrapperP7_objectS2_PS2_S3_S3_+0xbe [0x10fbd700e]
  Binary file &quot;/nix/store/x2d26gcjcr6i3wyazmxkz7lilcwbxbin-python3.14-pyqt5-sip-12.17.0/lib/python3.14/site-packages/PyQt5/sip.cpython-314-darwin.so&quot;, at sipSimpleWrapper_init+0x20f [0x10c17e89f]
  &lt;truncated rest of calls&gt;

Extension modules: PyQt5.QtCore, PyQt5.QtGui, PyQt5.QtWidgets, PyQt5.QtTest (total: 4)
/nix/store/r27f0ajchi14h14cx075yshv2g62pjfg-pytest-check-hook/nix-support/setup-hook: line 23: 10856 Segmentation fault: 11     /nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.anyqt
- python313Packages.anyqt.dist
- python314Packages.anyqt
- python314Packages.anyqt.dist

---

Error logs: `aarch64-darwin`

python313Packages.anyqt
<pre>  File &quot;/nix/store/6qcrnl3mh81yc6q37ln3cd4lsal94pcb-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/6qcrnl3mh81yc6q37ln3cd4lsal94pcb-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/6qcrnl3mh81yc6q37ln3cd4lsal94pcb-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/6qcrnl3mh81yc6q37ln3cd4lsal94pcb-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/6qcrnl3mh81yc6q37ln3cd4lsal94pcb-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/6qcrnl3mh81yc6q37ln3cd4lsal94pcb-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/6qcrnl3mh81yc6q37ln3cd4lsal94pcb-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/6qcrnl3mh81yc6q37ln3cd4lsal94pcb-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: PyQt5.QtCore, PyQt5.QtGui, PyQt5.QtWidgets, PyQt5.QtTest (total: 4)
/nix/store/s27rmz52h7m2lamw3gp1iykmnc44zqyv-pytest-check-hook/nix-support/setup-hook: line 23:  6845 Segmentation fault: 11     /nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.anyqt
<pre>  Binary file &quot;/nix/store/8ixzxd06y0q26svdjgfcxqa3mbc2w05z-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib&quot;, at _ZN19QLibraryInfoPrivate13configurationEv+0xcc [0x103cdcd54]
  Binary file &quot;/nix/store/8ixzxd06y0q26svdjgfcxqa3mbc2w05z-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib&quot;, at _ZN12QLibraryInfo8locationENS_15LibraryLocationE+0x44 [0x103cdbef8]
  Binary file &quot;/nix/store/8ixzxd06y0q26svdjgfcxqa3mbc2w05z-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib&quot;, at _ZN16QCoreApplication18libraryPathsLockedEv+0x428 [0x103ed54bc]
  Binary file &quot;/nix/store/8ixzxd06y0q26svdjgfcxqa3mbc2w05z-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib&quot;, at _ZN16QCoreApplication12libraryPathsEv+0x30 [0x103ed123c]
  Binary file &quot;/nix/store/8ixzxd06y0q26svdjgfcxqa3mbc2w05z-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib&quot;, at _ZN14QFactoryLoader6updateEv+0x40 [0x103ebec20]
  Binary file &quot;/nix/store/8ixzxd06y0q26svdjgfcxqa3mbc2w05z-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib&quot;, at _ZN14QFactoryLoaderC2EPKcRK7QStringN2Qt15CaseSensitivityE+0xf0 [0x103ec0744]
  Binary file &quot;/nix/store/8ixzxd06y0q26svdjgfcxqa3mbc2w05z-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib&quot;, at _ZN13QGlobalStaticI14QFactoryLoaderL_ZN12_GLOBAL__N_112Q_QGS_loader13innerFunctionEvEL_ZNS2_5guardEEEclEv+0x11c [0x105630064]
  Binary file &quot;/nix/store/8ixzxd06y0q26svdjgfcxqa3mbc2w05z-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib&quot;, at _ZN27QPlatformIntegrationFactory4keysERK7QString+0x294 [0x10563038c]
  Binary file &quot;/nix/store/8ixzxd06y0q26svdjgfcxqa3mbc2w05z-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib&quot;, at _ZN22QGuiApplicationPrivate25createPlatformIntegrationEv+0x69c [0x10563f5e4]
  Binary file &quot;/nix/store/8ixzxd06y0q26svdjgfcxqa3mbc2w05z-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib&quot;, at _ZN22QGuiApplicationPrivate21createEventDispatcherEv+0x24 [0x1056407c4]
  Binary file &quot;/nix/store/8ixzxd06y0q26svdjgfcxqa3mbc2w05z-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib&quot;, at _ZN23QCoreApplicationPrivate4initEv+0x460 [0x103ed0c04]
  Binary file &quot;/nix/store/8ixzxd06y0q26svdjgfcxqa3mbc2w05z-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib&quot;, at _ZN22QGuiApplicationPrivate4initEv+0x44 [0x10563ada4]
  Binary file &quot;/nix/store/8ixzxd06y0q26svdjgfcxqa3mbc2w05z-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib&quot;, at _ZN19QApplicationPrivate4initEv+0x34 [0x104fa1a98]
  Binary file &quot;/nix/store/8ixzxd06y0q26svdjgfcxqa3mbc2w05z-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib&quot;, at _ZN12QApplicationC2ERiPPci+0xa4 [0x104fa1a38]
  Binary file &quot;/nix/store/qc4h3ybn84gddvklv933ld6svn8rihgh-python3.14-pyqt5-5.15.10/lib/python3.14/site-packages/PyQt5/QtWidgets.abi3.so&quot;, at _ZL22init_type_QApplicationP17_sipSimpleWrapperP7_objectS2_PS2_S3_S3_+0xc8 [0x104be8a10]
  Binary file &quot;/nix/store/2r2p7p8gbw5fxgz80zlwcf035xzmjl0w-python3.14-pyqt5-sip-12.17.0/lib/python3.14/site-packages/PyQt5/sip.cpython-314-darwin.so&quot;, at sipSimpleWrapper_init+0x200 [0x1027b7078]
  &lt;truncated rest of calls&gt;

Extension modules: PyQt5.QtCore, PyQt5.QtGui, PyQt5.QtWidgets, PyQt5.QtTest (total: 4)
/nix/store/qk23jn8xsncnnd5vp0fq64lc5w9dqhra-pytest-check-hook/nix-support/setup-hook: line 23:  6838 Segmentation fault: 11     /nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
