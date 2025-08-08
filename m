From: "lwb-2021" <lwb-2021@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: osdlyrics: Unable to start daemon
Date: Fri, 08 Aug 2025 12:06:12 +0000
Message-ID: <431993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431993
X-GitHub-Login: lwb-2021
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

osdlyrics crashes with error
*Error*: in function _start_daemon_cb: ol_main.c[769]
Unable to start daemon: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.osdlyrics.Daemon exited with status 1

### Steps to reproduce

run osdlyrics

### Expected behaviour

program starts

### Screenshots

_No response_

### Relevant log output
```console
❯ osdlyrics
*Error*: in function _start_daemon_cb: ol_main.c[769]
Unable to start daemon: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.osdlyrics.Daemon exited with status 1

❯ osdlyrics-daemon
Traceback (most recent call last):
  File "/nix/store/bdazijrs3zgkrbrhr7n21kmwg8736600-osdlyrics-0.5.15/lib/osdlyrics/daemon/main.py", line 25, in <module>
    from osdlyrics.app import AlreadyRunningException, App
  File "/nix/store/bdazijrs3zgkrbrhr7n21kmwg8736600-osdlyrics-0.5.15/lib/python3.13/site-packages/osdlyrics/app.py", line 27, in <module>
    from gi.repository import GLib
  File "/nix/store/rszk966grdbnig1cjx18aj38fr61p2wq-python3-3.13.5-env/lib/python3.13/site-packages/gi/importer.py", line 133, in create_module
    raise ImportError('cannot import name %s, '
                      'introspection typelib not found' % namespace)
ImportError: cannot import name GLib, introspection typelib not found
```
### Additional context

_No response_

### System metadata
```
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8-zen1, NixOS, 25.11 (Xantusia), 25.11.20250803.5b09dc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/caflilr6s25zpmanjayzp91nkc711b98-nixpkgs/nixpkgs`
```
### Notify maintainers

@PedroHLC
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
GitHub: https://github.com/NixOS/nixpkgs/issues/431993
