From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.{CpanelJSONXS,JSONXS}: Patches for CVE-2025-40928 and CVE-2025-40929
Date: Mon, 08 Sep 2025 16:56:09 +0000
Message-ID: <441228.c3267159848@nixpkgs.nixlore.dev>
In-Reply-To: <441228@nixpkgs.nixlore.dev>
References: <441228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441228#issuecomment-3267159848
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441228`
Commit: `cb88a6fe753fd90146abc2ea5bd6e7b3b4b56466`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- hydra
- hydra.doc
- perl538Packages.CatalystControllerPOD
- perl538Packages.CatalystControllerPOD.devdoc
- perl538Packages.LaTeXML
- perl538Packages.LaTeXML.tex

  :white_check_mark: 165 packages built:

- autotiling
- autotiling.dist
- blueberry
- bpfilter
- bpfilter.dev
- bpfilter.lib
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- convos
- convos.devdoc
- fgallery
- flashfocus
- flashfocus.dist
- glpi-agent
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- hw-probe
- hypnotix
- i3
- i3-balance-workspace
- i3-balance-workspace.dist
- i3-layout-manager
- i3-resurrect
- i3-resurrect.dist
- i3-rounded
- i3-rounded.debug
- i3-swallow
- i3-swallow.dist
- i3-wk-switch
- i3.debug
- i3a
- i3a.dist
- i3altlayout
- i3altlayout.dist
- inxi
- kitti3
- kitti3.dist
- lanraragi
- lcov
- makeGCOVReport
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nwg-displays
- nwg-displays.dist
- nwg-panel
- nwg-panel.dist
- nwg-wrapper
- nwg-wrapper.dist
- openroad
- perl538Packages.AnyEventI3
- perl538Packages.AnyEventI3.devdoc
- perl538Packages.Apppapersway
- perl538Packages.Apppapersway.devdoc
- perl538Packages.BSONXS
- perl538Packages.BSONXS.devdoc
- perl538Packages.CatalystPluginPrometheusTiny
- perl538Packages.CatalystPluginPrometheusTiny.devdoc
- perl538Packages.Catmandu
- perl538Packages.Catmandu.devdoc
- perl538Packages.CpanelJSONXS
- perl538Packages.CpanelJSONXS.devdoc
- perl538Packages.Deliantra
- perl538Packages.Deliantra.devdoc
- perl538Packages.DevelCamelcadedb
- perl538Packages.DevelCamelcadedb.devdoc
- perl538Packages.GraphicsColor
- perl538Packages.GraphicsColor.devdoc
- perl538Packages.JSONXS
- perl538Packages.JSONXS.devdoc
- perl538Packages.JSONXSVersionOneAndTwo
- perl538Packages.JSONXSVersionOneAndTwo.devdoc
- perl538Packages.MojoliciousPluginStatus
- perl538Packages.MojoliciousPluginStatus.devdoc
- perl538Packages.MongoDB
- perl538Packages.MongoDB.devdoc
- perl538Packages.MooseXStorage
- perl538Packages.MooseXStorage.devdoc
- perl538Packages.MooseXStorageFormatJSONpm
- perl538Packages.MooseXStorageFormatJSONpm.devdoc
- perl538Packages.PrometheusTinyShared
- perl538Packages.PrometheusTinyShared.devdoc
- perl538Packages.ZonemasterCLI
- perl538Packages.ZonemasterCLI.devdoc
- perlPackages.AnyEventI3 (perl540Packages.AnyEventI3)
- perlPackages.AnyEventI3.devdoc (perl540Packages.AnyEventI3.devdoc)
- perlPackages.Apppapersway (perl540Packages.Apppapersway)
- perlPackages.Apppapersway.devdoc (perl540Packages.Apppapersway.devdoc)
- perlPackages.BSONXS (perl540Packages.BSONXS)
- perlPackages.BSONXS.devdoc (perl540Packages.BSONXS.devdoc)
- perlPackages.CatalystControllerPOD (perl540Packages.CatalystControllerPOD)
- perlPackages.CatalystControllerPOD.devdoc (perl540Packages.CatalystControllerPOD.devdoc)
- perlPackages.CatalystPluginPrometheusTiny (perl540Packages.CatalystPluginPrometheusTiny)
- perlPackages.CatalystPluginPrometheusTiny.devdoc (perl540Packages.CatalystPluginPrometheusTiny.devdoc)
- perlPackages.Catmandu (perl540Packages.Catmandu)
- perlPackages.Catmandu.devdoc (perl540Packages.Catmandu.devdoc)
- perlPackages.CpanelJSONXS (perl540Packages.CpanelJSONXS)
- perlPackages.CpanelJSONXS.devdoc (perl540Packages.CpanelJSONXS.devdoc)
- perlPackages.Deliantra (perl540Packages.Deliantra)
- perlPackages.Deliantra.devdoc (perl540Packages.Deliantra.devdoc)
- perlPackages.DevelCamelcadedb (perl540Packages.DevelCamelcadedb)
- perlPackages.DevelCamelcadedb.devdoc (perl540Packages.DevelCamelcadedb.devdoc)
- perlPackages.GraphicsColor (perl540Packages.GraphicsColor)
- perlPackages.GraphicsColor.devdoc (perl540Packages.GraphicsColor.devdoc)
- perlPackages.JSONXS (perl540Packages.JSONXS)
- perlPackages.JSONXS.devdoc (perl540Packages.JSONXS.devdoc)
- perlPackages.JSONXSVersionOneAndTwo (perl540Packages.JSONXSVersionOneAndTwo)
- perlPackages.JSONXSVersionOneAndTwo.devdoc (perl540Packages.JSONXSVersionOneAndTwo.devdoc)
- perlPackages.LaTeXML (perl540Packages.LaTeXML)
- perlPackages.LaTeXML.tex (perl540Packages.LaTeXML.tex)
- perlPackages.MojoliciousPluginStatus (perl540Packages.MojoliciousPluginStatus)
- perlPackages.MojoliciousPluginStatus.devdoc (perl540Packages.MojoliciousPluginStatus.devdoc)
- perlPackages.MongoDB (perl540Packages.MongoDB)
- perlPackages.MongoDB.devdoc (perl540Packages.MongoDB.devdoc)
- perlPackages.MooseXStorage (perl540Packages.MooseXStorage)
- perlPackages.MooseXStorage.devdoc (perl540Packages.MooseXStorage.devdoc)
- perlPackages.MooseXStorageFormatJSONpm (perl540Packages.MooseXStorageFormatJSONpm)
- perlPackages.MooseXStorageFormatJSONpm.devdoc (perl540Packages.MooseXStorageFormatJSONpm.devdoc)
- perlPackages.PrometheusTinyShared (perl540Packages.PrometheusTinyShared)
- perlPackages.PrometheusTinyShared.devdoc (perl540Packages.PrometheusTinyShared.devdoc)
- zonemaster-cli (perlPackages.ZonemasterCLI)
- zonemaster-cli.devdoc (perlPackages.ZonemasterCLI.devdoc)
- pgbadger
- pipe-viewer
- pipe-viewer.devdoc
- pix
- polybarFull
- powerline (python313Packages.powerline)
- powerline.dist (python313Packages.powerline.dist)
- python312Packages.i3ipc
- python312Packages.i3ipc.dist
- python312Packages.powerline
- python312Packages.powerline.dist
- python312Packages.py3status
- python312Packages.py3status.dist
- python312Packages.python-xapp
- python313Packages.i3ipc
- python313Packages.i3ipc.dist
- python313Packages.py3status
- python313Packages.py3status.dist
- python313Packages.python-xapp
- raiseorlaunch
- raiseorlaunch.dist
- slimserver
- sticky
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency
- themechanger
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- warpinator
- xapp
- xapp.dev
- xdg-desktop-portal-xapp
- xed-editor
- xkb-switch-i3
- xreader
- xviewer

---

Error logs: `x86_64-linux`

hydra
<pre>       CPU Time: 1200.22 seconds (usr: 2.06s | sys: 0.29s | cusr: 970.86s | csys: 227.01s)
      CPU Usage: 680%
    --&gt;  Result: FAILED  &lt;--

1..1
not ok 1 - Passed tests when run by yath
stderr:
test.pl: Defaulting $YATH_JOB_COUNT to $NIX_BUILD_CORES (10)
yath exited with 256

Summary of Failures:

2/2 testsuite  FAIL           177.93s   (exit status 255 or signal 127 SIGinvalid)

Ok:                1
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>
