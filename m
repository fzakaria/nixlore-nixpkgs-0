From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: 1.55.1 -> 1.56.0
Date: Tue, 14 Jul 2026 01:59:24 +0000
Message-ID: <540268.c4964665664@nixpkgs.nixlore.dev>
In-Reply-To: <540268@nixpkgs.nixlore.dev>
References: <540268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540268#issuecomment-4964665664
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540268`
Commit: `471a77b25746b817a98ee1020e9a83a8d95f349e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- open-scq30

  :white_check_mark: 54 packages built:

- aba
- catppuccin-cursors
- catppuccin-sddm
- celeste
- cosmic-app-library
- cosmic-applets
- cosmic-bg
- cosmic-comp
- cosmic-design-demo
- cosmic-edit
- cosmic-ext-applet-caffeine
- cosmic-ext-applet-external-monitor-brightness
- cosmic-ext-applet-minimon
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-sysinfo
- cosmic-ext-applet-weather
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-files
- cosmic-greeter
- cosmic-icons
- cosmic-idle
- cosmic-initial-setup
- cosmic-launcher
- cosmic-monitor
- cosmic-notifications
- cosmic-osd
- cosmic-panel
- cosmic-player
- cosmic-randr
- cosmic-reader
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-store
- cosmic-term
- cosmic-workspaces-epoch
- examine
- find-billy
- forecast
- just
- kabeljau
- libcosmicAppHook
- miro
- oboete
- onagre
- pop-launcher
- quick-webapps
- rofi-games
- ssh-openpgp-auth
- sshd-openpgp-auth
- tasks
- turnon
- xdg-desktop-portal-cosmic

---

open-scq30
<pre>./cli/scripts/uninstall.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash&quot;
./scripts/update-build-tool-versions.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash&quot;
./scripts/set-version.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash&quot;
./scripts/get-next-version.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash&quot;
./scripts/soundcore-device-name.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash&quot;
./scripts/bump-version.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash&quot;
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/open-scq30-2.6.2-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
error: the `which()` function requires `set lists`
  ——▶ justfile:14:14
   │
14 │ fdfind := if which(&quot;fdfind&quot;) == &quot;&quot; { &quot;fd&quot; } else { &quot;fdfind&quot; }
   │              ^^^^^</pre>
