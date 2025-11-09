From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.caldav: 2.0.1 -> 2.1.0
Date: Sun, 09 Nov 2025 01:01:03 +0000
Message-ID: <459917.c3507256290@nixpkgs.nixlore.dev>
In-Reply-To: <459917@nixpkgs.nixlore.dev>
References: <459917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459917#issuecomment-3507256290
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459917 --additional-package calendar-cli.passthru.tests`
Commit: `f3ef9cafafe6722445daa3b14da592462a8432b6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gtg

  :white_check_mark: 11 packages built:

- calendar-cli
- calendar-cli.dist
- calendar-cli.passthru.tests.radicale
- errands
- home-assistant-component-tests.caldav
- open-web-calendar
- open-web-calendar.dist
- python312Packages.caldav
- python312Packages.caldav.dist
- python313Packages.caldav
- python313Packages.caldav.dist

---

Error logs: `x86_64-linux`

gtg
<pre>/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
../tests/backend/backend_caldav_test.py:5: in &lt;module&gt;
    import vobject
E   ModuleNotFoundError: No module named &#x27;vobject&#x27;
=============================== warnings summary ===============================
../GTG/gtk/editor/taskview.py:27
  /build/source/GTG/gtk/editor/taskview.py:27: PyGIWarning: Gtk was imported without specifying a version first. Use gi.require_version(&#x27;Gtk&#x27;, &#x27;3.0&#x27;) before import to ensure that the right version gets loaded.
    from gi.repository import Gtk, GLib, Gdk, GObject, GtkSource

../GTG/gtk/editor/taskview.py:27
  /build/source/GTG/gtk/editor/taskview.py:27: PyGIWarning: GtkSource was imported without specifying a version first. Use gi.require_version(&#x27;GtkSource&#x27;, &#x27;4&#x27;) before import to ensure that the right version gets loaded.
    from gi.repository import Gtk, GLib, Gdk, GObject, GtkSource

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../tests/backend/backend_caldav_test.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 2 warnings, 1 error in 2.71s =========================</pre>
