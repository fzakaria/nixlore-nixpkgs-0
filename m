From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: fix ubxtool failed to import pyserial
Date: Tue, 16 Sep 2025 15:37:02 +0000
Message-ID: <442603.c3299327071@nixpkgs.nixlore.dev>
In-Reply-To: <442603@nixpkgs.nixlore.dev>
References: <442603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442603#issuecomment-3299327071
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442603`
Commit: [`12e1455d3412ac14c8ea7134469b3c1e333441bd`](https://github.com/NixOS/nixpkgs/commit/12e1455d3412ac14c8ea7134469b3c1e333441bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12e1455d3412ac14c8ea7134469b3c1e333441bd..pull/442603/head))
Merge: [`5193dcd04e0df32bf4443e2b491865841b70c548`](https://github.com/NixOS/nixpkgs/commit/5193dcd04e0df32bf4443e2b491865841b70c548)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/17765769376

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- merkaartor

  :white_check_mark: 70 packages built:

- alfred
- foxtrotgps
- gpredict
- gpredict-unstable
- gpsd
- indi-3rdparty.indi-gpsd
- indi-full
- indi-full-nonfree
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.koi
- kdePackages.kup
- kdePackages.kup.debug
- kdePackages.kup.dev
- kdePackages.kup.devtools
- kdePackages.kwin-x11
- kdePackages.kwin-x11.debug
- kdePackages.kwin-x11.dev
- kdePackages.kwin-x11.devtools
- kdePackages.marble
- kdePackages.marble.debug
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-sdk
- kdePackages.plasma-sdk.debug
- kdePackages.plasma-sdk.dev
- kdePackages.plasma-sdk.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.plasma5support
- kdePackages.plasma5support.debug
- kdePackages.plasma5support.dev
- kdePackages.plasma5support.devtools
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- kdePackages.wacomtablet
- kdePackages.wacomtablet.debug
- kdePackages.wacomtablet.dev
- kdePackages.wacomtablet.devtools
- kgeotag
- kstars
- mepo
- nordic
- nordic.sddm
- phd2
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- utterly-nord-plasma
- viking
- waybar

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- merkaartor

  :white_check_mark: 70 packages built:

- alfred
- foxtrotgps
- gpredict
- gpredict-unstable
- gpsd
- indi-3rdparty.indi-gpsd
- indi-full
- indi-full-nonfree
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.koi
- kdePackages.kup
- kdePackages.kup.debug
- kdePackages.kup.dev
- kdePackages.kup.devtools
- kdePackages.kwin-x11
- kdePackages.kwin-x11.debug
- kdePackages.kwin-x11.dev
- kdePackages.kwin-x11.devtools
- kdePackages.marble
- kdePackages.marble.debug
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-sdk
- kdePackages.plasma-sdk.debug
- kdePackages.plasma-sdk.dev
- kdePackages.plasma-sdk.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.plasma5support
- kdePackages.plasma5support.debug
- kdePackages.plasma5support.dev
- kdePackages.plasma5support.devtools
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- kdePackages.wacomtablet
- kdePackages.wacomtablet.debug
- kdePackages.wacomtablet.dev
- kdePackages.wacomtablet.devtools
- kgeotag
- kstars
- mepo
- nordic
- nordic.sddm
- phd2
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- utterly-nord-plasma
- viking
- waybar

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- foxtrotgps

  :white_check_mark: 1 package built:

- gpsd

---

Error logs: `x86_64-darwin`

foxtrotgps
<pre>rm -rf $backupdir; exit $rc
make -C ../src foxtrotgps
make[3]: Entering directory &#x27;/nix/build/nix-build-foxtrotgps-1.2.2+331.drv-40519-2323550081/bzr-export/src&#x27;
make[3]: &#x27;foxtrotgps&#x27; is up to date.
make[3]: Leaving directory &#x27;/nix/build/nix-build-foxtrotgps-1.2.2+331.drv-40519-2323550081/bzr-export/src&#x27;
help2man sh --output=foxtrotgps.1.in \
	--help-option=&quot;-c \&quot;../src/foxtrotgps \
			--help | sed -e &#x27;1N;2s/\\n//&#x27;\&quot;&quot; \
	--version-option=&quot;-c \&quot;../src/foxtrotgps\
			--version\&quot;&quot; \
	--info-page=foxtrotgps \
	--include=./foxtrotgps.h2m.in
sh: line 1: 54954 Abort trap: 6           sh -c &quot;../src/foxtrotgps			--version&quot; 2&gt; /dev/null
help2man: can&#x27;t get `-c &quot;../src/foxtrotgps			--version&quot;&#x27; info from sh
Try `--no-discard-stderr&#x27; if option outputs to stderr
make[2]: *** [Makefile:955: foxtrotgps.1.in] Error 134
make[2]: Leaving directory &#x27;/nix/build/nix-build-foxtrotgps-1.2.2+331.drv-40519-2323550081/bzr-export/doc&#x27;
make[1]: *** [Makefile:514: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-build-foxtrotgps-1.2.2+331.drv-40519-2323550081/bzr-export&#x27;
make: *** [Makefile:425: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- foxtrotgps

  :white_check_mark: 1 package built:

- gpsd

---

Error logs: `aarch64-darwin`

foxtrotgps
<pre>rm -rf $backupdir; exit $rc
make -C ../src foxtrotgps
make[3]: Entering directory &#x27;/nix/build/nix-build-foxtrotgps-1.2.2+331.drv-5399-1237120446/bzr-export/src&#x27;
make[3]: &#x27;foxtrotgps&#x27; is up to date.
make[3]: Leaving directory &#x27;/nix/build/nix-build-foxtrotgps-1.2.2+331.drv-5399-1237120446/bzr-export/src&#x27;
help2man sh --output=foxtrotgps.1.in \
	--help-option=&quot;-c \&quot;../src/foxtrotgps \
			--help | sed -e &#x27;1N;2s/\\n//&#x27;\&quot;&quot; \
	--version-option=&quot;-c \&quot;../src/foxtrotgps\
			--version\&quot;&quot; \
	--info-page=foxtrotgps \
	--include=./foxtrotgps.h2m.in
sh: line 1: 13799 Abort trap: 6           sh -c &quot;../src/foxtrotgps			--version&quot; 2&gt; /dev/null
help2man: can&#x27;t get `-c &quot;../src/foxtrotgps			--version&quot;&#x27; info from sh
Try `--no-discard-stderr&#x27; if option outputs to stderr
make[2]: *** [Makefile:955: foxtrotgps.1.in] Error 134
make[2]: Leaving directory &#x27;/nix/build/nix-build-foxtrotgps-1.2.2+331.drv-5399-1237120446/bzr-export/doc&#x27;
make[1]: *** [Makefile:514: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-build-foxtrotgps-1.2.2+331.drv-5399-1237120446/bzr-export&#x27;
make: *** [Makefile:425: all] Error 2</pre>
