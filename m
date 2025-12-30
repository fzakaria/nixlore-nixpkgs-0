From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Patchance: ModuleNotFoundError: No module named 'cgitb'
Date: Tue, 30 Dec 2025 17:14:39 +0000
Message-ID: <475358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475358
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Patchance won't run on NixOS stable.

Log output below.

### Steps to reproduce

Run `patchance`

### Expected behaviour

Patchance will try to open, but will immediately close.

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/s6fg59jrdgagi7ajrjlz3fc3jzdllcyg-patchance-1.1.0/share/patchance/src/.patchance.py-wrapped", line 47, in <module>
    from main_win import MainWindow
  File "/nix/store/s6fg59jrdgagi7ajrjlz3fc3jzdllcyg-patchance-1.1.0/share/patchance/src/main_win.py", line 9, in <module>
    from patchbay.tools_widgets import PatchbayToolsWidget
  File "/nix/store/s6fg59jrdgagi7ajrjlz3fc3jzdllcyg-patchance-1.1.0/share/patchance/src/patchbay/__init__.py", line 1, in <module>
    from .patchbay_manager import PatchbayManager, patchcanvas
  File "/nix/store/s6fg59jrdgagi7ajrjlz3fc3jzdllcyg-patchance-1.1.0/share/patchance/src/patchbay/patchbay_manager.py", line 14, in <module>
    from .patchcanvas import patchcanvas, PortType, PortSubType, PortMode
  File "/nix/store/s6fg59jrdgagi7ajrjlz3fc3jzdllcyg-patchance-1.1.0/share/patchance/src/patchbay/patchcanvas/__init__.py", line 32, in <module>
    from .patchcanvas import *
  File "/nix/store/s6fg59jrdgagi7ajrjlz3fc3jzdllcyg-patchance-1.1.0/share/patchance/src/patchbay/patchcanvas/patchcanvas.py", line 51, in <module>
    from .box_widget import BoxWidget
  File "/nix/store/s6fg59jrdgagi7ajrjlz3fc3jzdllcyg-patchance-1.1.0/share/patchance/src/patchbay/patchcanvas/box_widget.py", line 19, in <module>
    from .box_widget_moth import BoxWidgetMoth, UnwrapButton, TitleLine
  File "/nix/store/s6fg59jrdgagi7ajrjlz3fc3jzdllcyg-patchance-1.1.0/share/patchance/src/patchbay/patchcanvas/box_widget_moth.py", line 50, in <module>
    from .portgroup_widget import PortgroupWidget
  File "/nix/store/s6fg59jrdgagi7ajrjlz3fc3jzdllcyg-patchance-1.1.0/share/patchance/src/patchbay/patchcanvas/portgroup_widget.py", line 22, in <module>
    from cgitb import text
ModuleNotFoundError: No module named 'cgitb'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.2679.9ef261221d1e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, unstable"`
 - nixpkgs: `/nix/store/3gnaxgzgzbbrca1rcl87b2bwf6v4g7mw-nixos-25.11/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475358
