From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.20.4 -> 1.22.1
Date: Sun, 02 Aug 2026 12:10:37 +0000
Message-ID: <544674.c5157757523@nixpkgs.nixlore.dev>
In-Reply-To: <544674@nixpkgs.nixlore.dev>
References: <544674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544674#issuecomment-5157757523
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544674 --additional-package xdg-desktop-portal.tests`
Commit: `b804fa464fe6b6a4b427c58ec9b57c1a12a11279`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xdg-desktop-portal.tests.installedTests

  :white_check_mark: 22 packages built:

- budgie-analogue-clock-applet
- budgie-control-center
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- eloquent
- field-monitor
- fractal
- streamcontroller
- waytrogen
- wemeet
- xdg-desktop-portal
- xdg-desktop-portal-gnome
- xdg-desktop-portal-gtk
- xdg-desktop-portal-luminous
- xdg-desktop-portal-phosh
- xdg-desktop-portal-shana
- xdg-desktop-portal-termfilechooser
- xdg-desktop-portal-xapp
- xdg-desktop-portal.tests.validate-icon

---

xdg-desktop-portal.tests.installedTests
<pre>../../nix/store/6k2ahbd8f432w0mcdhfacnpgv4ickymy-python3-3.14.6-env/lib/python3.14/site-packages/gi/overrides/__init__.py:159
  /nix/store/6k2ahbd8f432w0mcdhfacnpgv4ickymy-python3-3.14.6-env/lib/python3.14/site-packages/gi/overrides/__init__.py:159: PyGIDeprecationWarning: GLib.unix_signal_add_full is deprecated; use GLibUnix.signal_add_full instead
    value = getattr(proxy, attr)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
======================== 1 skipped, 1 warning in 0.08s =========================
Executing: xdg-desktop-portal/integration-document_fuse.test
SKIP: xdg-desktop-portal/integration-document_fuse.test
SUMMARY: total=24; passed=21; skipped=2; failed=1; user=111.8s; system=106.0s; maxrss=52220
FAIL: xdg-desktop-portal/integration-dynamiclauncher.test (Child process exited with code 1)

!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
!!!     machine.succeed(
!!!
!!! RequestedAssertionFailed: command `gnome-desktop-testing-runner  -d &#x27;/nix/store/fih7q386pzakirb9l5jcxlzi9d5br0yw-xdg-desktop-portal-1.22.1-installedTests/share&#x27;` failed (exit code 2)
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14)
(finished: cleanup, in 0.14 seconds)</pre>
