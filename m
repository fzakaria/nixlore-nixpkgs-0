From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] GNOME update 2026-01-27
Date: Thu, 23 Apr 2026 08:17:00 +0000
Message-ID: <505006.c4302824726@nixpkgs.nixlore.dev>
In-Reply-To: <505006@nixpkgs.nixlore.dev>
References: <505006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505006#issuecomment-4302824726
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505006`
Commit: [`c7cf2a9fc1ecd94052b941b929a73f0d3dff1220`](https://github.com/NixOS/nixpkgs/commit/c7cf2a9fc1ecd94052b941b929a73f0d3dff1220) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7cf2a9fc1ecd94052b941b929a73f0d3dff1220..pull/505006/head))
Merge: [`e0c551921c4f0f83c368454d55f8a8967daeb310`](https://github.com/NixOS/nixpkgs/commit/e0c551921c4f0f83c368454d55f8a8967daeb310)

Logs: https://github.com/axodentally/nixpkgs-review-gha/actions/runs/24823434286

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- calls
- calls.devdoc

  :white_check_mark: 55 packages built:

- bubblemail
- bubblemail.dist
- cinnamon-gsettings-overrides
- code-nautilus
- collision
- dropbox-cli
- dropbox-cli.nautilusExtension
- eiciel
- eiciel.nautilusExtension
- file-roller
- folks
- folks.dev
- folks.devdoc
- geary
- gnome-contacts
- gnome-mahjongg
- gnome-terminal
- gnome.gvfs
- gnome.gvfs.debug
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- insync-nautilus
- libcloudproviders
- libcloudproviders.dev
- libcloudproviders.devdoc
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- nautilus
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- nautilus-open-in-blackbox
- nautilus-python
- nautilus-python.dev
- nautilus-python.devdoc
- nautilus-python.doc
- nautilus.dev
- nautilus.devdoc
- nemo-fileroller
- nemo-with-extensions
- nextcloud-client
- nextcloud-client.dev
- pantheon-tweaks
- pantheon.elementary-calendar
- pantheon.elementary-files
- pantheon.elementary-files.dev
- pantheon.elementary-greeter
- pantheon.elementary-mail
- pantheon.file-roller-contract
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- papers
- papers.dev
- papers.devdoc
- themechanger

---

Error logs: `x86_64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/srtp
[469/483] Linking target plugins/provider/tests/sip
[470/483] Linking target tests/emergency-call-types
[471/483] Linking target plugins/provider/tests/sdp-crypto
[472/483] Linking target tests/services/calls-dbus-server
[473/483] Linking target tests/manager
[474/483] Linking target tests/util
[475/483] Linking target tests/plugins
[476/483] Linking target tests/ui-call
[477/483] Linking target tests/contacts
[478/483] Linking target tests/settings
[479/483] Linking target tests/dbus
[480/483] Linking target tests/ringer
[481/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[482/483] Linking target doc/libcalls-doc.so
[483/483] Linking target tests/application
buildPhase completed in 3 minutes 26 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- calls
- calls.devdoc

  :white_check_mark: 52 packages built:

- bubblemail
- bubblemail.dist
- cinnamon-gsettings-overrides
- code-nautilus
- collision
- eiciel
- eiciel.nautilusExtension
- file-roller
- folks
- folks.dev
- folks.devdoc
- geary
- gnome-contacts
- gnome-mahjongg
- gnome-terminal
- gnome.gvfs
- gnome.gvfs.debug
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- libcloudproviders
- libcloudproviders.dev
- libcloudproviders.devdoc
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- nautilus
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- nautilus-open-in-blackbox
- nautilus-python
- nautilus-python.dev
- nautilus-python.devdoc
- nautilus-python.doc
- nautilus.dev
- nautilus.devdoc
- nemo-fileroller
- nemo-with-extensions
- nextcloud-client
- nextcloud-client.dev
- pantheon-tweaks
- pantheon.elementary-calendar
- pantheon.elementary-files
- pantheon.elementary-files.dev
- pantheon.elementary-greeter
- pantheon.elementary-mail
- pantheon.file-roller-contract
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- papers
- papers.dev
- papers.devdoc
- themechanger

---

Error logs: `aarch64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/sip
[469/483] Linking target plugins/provider/tests/srtp
[470/483] Linking target tests/emergency-call-types
[471/483] Linking target plugins/provider/tests/sdp-crypto
[472/483] Linking target tests/util
[473/483] Linking target tests/services/calls-dbus-server
[474/483] Linking target tests/manager
[475/483] Linking target tests/plugins
[476/483] Linking target tests/ringer
[477/483] Linking target tests/ui-call
[478/483] Linking target tests/settings
[479/483] Linking target tests/contacts
[480/483] Linking target tests/dbus
[481/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[482/483] Linking target doc/libcalls-doc.so
[483/483] Linking target tests/application
buildPhase completed in 2 minutes 49 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- gnome-mahjongg
- libcloudproviders
- libcloudproviders.dev
- libcloudproviders.devdoc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- gnome-mahjongg
- libcloudproviders
- libcloudproviders.dev
- libcloudproviders.devdoc
