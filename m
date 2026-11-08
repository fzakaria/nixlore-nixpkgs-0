From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: 26.05 -> 26.11.1
Date: Sun, 08 Nov 2026 11:47:32 +0000
Message-ID: <583758.c6721092890@nixpkgs.nixlore.dev>
In-Reply-To: <583758@nixpkgs.nixlore.dev>
References: <583758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583758#issuecomment-6721092890
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`f3d`, `python.3.14-openusd` and `vtk_9_6` failure log for `python3.14-pyqt` on `aarch64-darwin`
```
python3.14-pyqt> Executing pythonImportsCheckPhase
python3.14-pyqt> Check whether the following modules can be imported: PyQt6 PyQt6.QtCore PyQt6.QtQml PyQt6.QtWidgets PyQt6.QtGui PyQt6.QtQuick PyQt6.QtWebSockets PyQt6.QtMultimedia PyQt6.QtPositioning PyQt6.QtTextToSpeech PyQt6.QtPdf
python3.14-pyqt> Traceback (most recent call last):
python3.14-pyqt>   File "<string>", line 1, in <module>
python3.14-pyqt>     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
python3.14-pyqt>                                   ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.14-pyqt>   File "<string>", line 1, in <lambda>
python3.14-pyqt>     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
python3.14-pyqt>                                                        ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
python3.14-pyqt>   File "/nix/store/0jb1qn7qnpbz8774mq5k2c1p84gp0x76-python3-3.14.8/lib/python3.14/importlib/__init__.py", line 88, in import_module
python3.14-pyqt>     return _bootstrap._gcd_import(name[level:], package, level)
┏━ 3 Errors:
 ⋮
┃        >   File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
┃        >   File "<frozen importlib._bootstrap>", line 924, in _load_unlocked
┃        >   File "<frozen importlib._bootstrap>", line 816, in module_from_spec
┃        >   File "<frozen importlib._bootstrap_external>", line 1057, in create_module
┃        >   File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
┃        > ImportError: dlopen(/nix/store/l51gjnzci9d288cp16xag7ygz2n1yfm3-python3.14-pyqt6-6.11.0/lib/python3.14/site-packages/PyQt6/QtCore.abi3.so, 0x0002): symbol not found in flat namespace '__ZN13QP
```
