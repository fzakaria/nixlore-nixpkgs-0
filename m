From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 2.0.13 -> 2.0.14
Date: Fri, 29 Aug 2025 12:01:58 +0000
Message-ID: <438235.c3236798348@nixpkgs.nixlore.dev>
In-Reply-To: <438235@nixpkgs.nixlore.dev>
References: <438235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438235#issuecomment-3236798348
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438235`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17323066498

---
### `x86_64-linux`

  :x: 26 packages failed to build:

- fwupd
- fwupd.debug
- fwupd.dev
- fwupd.devdoc
- fwupd.installedTests
- fwupd.lib
- fwupd.man
- gnome-firmware
- gnome-software
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators

---

Error logs: `x86_64-linux`

fwupd
<pre>source root is source
separate-debug-info: recording checksum of source files for debug support...
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/subprojects/passim.wrap"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/8hgz143d64fyb38bimjy6n0f0vjjrbjc-install-fwupdplugin-to-out.patch
patching file meson.build
Hunk #1 succeeded at 548 (offset -5 lines).
applying patch /nix/store/jqlj7ygq8jv8js4y225hq57z9h1hnkdl-installed-tests-path.patch
patching file data/tests/meson.build
Hunk #1 FAILED at 105.
1 out of 1 hunk FAILED -- saving rejects to file data/tests/meson.build.rej
patching file meson.build
Hunk #1 succeeded at 205 (offset 11 lines).
Hunk #2 succeeded at 536 (offset -9 lines).
patching file meson_options.txt
Hunk #1 succeeded at 174 with fuzz 2 (offset -159 lines).
patching file src/tests/host-emulate/meson.build
Hunk #1 FAILED at 9.
1 out of 1 hunk FAILED -- saving rejects to file src/tests/host-emulate/meson.build.rej</pre>

---
### `aarch64-linux`

  :x: 25 packages failed to build:

- fwupd
- fwupd.debug
- fwupd.dev
- fwupd.devdoc
- fwupd.installedTests
- fwupd.lib
- fwupd.man
- gnome-firmware
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators

---

Error logs: `aarch64-linux`

fwupd
<pre>source root is source
separate-debug-info: recording checksum of source files for debug support...
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/subprojects/passim.wrap"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/8hgz143d64fyb38bimjy6n0f0vjjrbjc-install-fwupdplugin-to-out.patch
patching file meson.build
Hunk #1 succeeded at 548 (offset -5 lines).
applying patch /nix/store/jqlj7ygq8jv8js4y225hq57z9h1hnkdl-installed-tests-path.patch
patching file data/tests/meson.build
Hunk #1 FAILED at 105.
1 out of 1 hunk FAILED -- saving rejects to file data/tests/meson.build.rej
patching file meson.build
Hunk #1 succeeded at 205 (offset 11 lines).
Hunk #2 succeeded at 536 (offset -9 lines).
patching file meson_options.txt
Hunk #1 succeeded at 174 with fuzz 2 (offset -159 lines).
patching file src/tests/host-emulate/meson.build
Hunk #1 FAILED at 9.
1 out of 1 hunk FAILED -- saving rejects to file src/tests/host-emulate/meson.build.rej</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
