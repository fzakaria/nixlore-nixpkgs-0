From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] COSMIC 1.12.0
Date: Wed, 02 Dec 2026 14:25:23 +0000
Message-ID: <594799.c7348517654@nixpkgs.nixlore.dev>
In-Reply-To: <594799@nixpkgs.nixlore.dev>
References: <594799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594799#issuecomment-7348517654
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594799 --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic-autologin-noxwayland`
Commit: `b4d46b934f8b84c7ae72ef9613e0df61ee2e6a0f`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.cosmic

  ✅ 3 tests built:

- nixosTests.cosmic-autologin
- nixosTests.cosmic-noxwayland
- nixosTests.cosmic-autologin-noxwayland

  ✅ 53 packages built:

- android-mic
- cosmic-ext-applet-caffeine
- cosmic-ext-applet-external-monitor-brightness
- cosmic-ext-applet-mare-player
- cosmic-ext-applet-minimon
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-sysinfo
- cosmic-ext-applet-weather
- cosmic-ext-applet-workspace-icons
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-applets
- cosmic-edit
- cosmic-icons
- cosmic-idle
- cosmic-design-demo
- cosmic-comp
- cosmic-launcher
- cosmic-monitor
- cosmic-notifications
- cosmic-initial-setup
- cosmic-osd
- cosmic-osk
- cosmic-randr
- cosmic-panel
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-reader
- cosmic-sound-theme
- cosmic-greeter
- cosmic-term
- cosmic-viewer
- cosmic-app-library
- cosmic-workspaces-epoch
- enroll
- examine
- forecast
- libcosmicAppHook
- miro
- cosmic-wallpapers
- cosmic-player
- cosmic-store
- cosmic-files
- oboete
- onagre
- open-scq30
- pop-launcher
- cosmic-settings-daemon
- quick-webapps
- tasks
- xdg-desktop-portal-cosmic
- cosmic-bg

---

nixosTests.cosmic
<pre>14:24:11Z [ERROR] [L:199] The polkit authentication test failed
14:24:11Z [INFO] [L:213] ================================================================================
14:24:11Z [INFO] [L:214] Performing test to launch GUI applications
14:24:11Z [INFO] [L:242] Running: [&#x27;cosmic-edit&#x27;]
14:24:15Z [INFO] [L:279] The GUI application test for &#x27;cosmic-edit&#x27; (com.system76.CosmicEdit) passed
14:24:15Z [INFO] [L:242] Running: [&#x27;cosmic-files&#x27;]
14:24:18Z [INFO] [L:279] The GUI application test for &#x27;cosmic-files&#x27; (com.system76.CosmicFiles) passed
14:24:18Z [INFO] [L:242] Running: [&#x27;cosmic-player&#x27;]
14:24:21Z [INFO] [L:279] The GUI application test for &#x27;cosmic-player&#x27; (com.system76.CosmicPlayer) passed
14:24:21Z [INFO] [L:242] Running: [&#x27;cosmic-reader&#x27;, &#x27;/nix/store/hg2qwqk0hab65xdcx4b6lkr4ifj7l6i1-empty-pdf&#x27;]
14:24:23Z [INFO] [L:279] The GUI application test for &#x27;cosmic-reader&#x27; (com.system76.CosmicReader) passed
14:24:23Z [INFO] [L:242] Running: [&#x27;cosmic-settings&#x27;]
14:24:28Z [INFO] [L:279] The GUI application test for &#x27;cosmic-settings&#x27; (com.system76.CosmicSettings) passed
14:24:28Z [INFO] [L:242] Running: [&#x27;cosmic-store&#x27;]
14:24:31Z [INFO] [L:279] The GUI application test for &#x27;cosmic-store&#x27; (com.system76.CosmicStore) passed
14:24:31Z [INFO] [L:242] Running: [&#x27;cosmic-term&#x27;]
14:24:34Z [INFO] [L:279] The GUI application test for &#x27;cosmic-term&#x27; (com.system76.CosmicTerm) passed

[116.73s] cleanup
[116.73s] (finished: cleanup, in 0.00 seconds)</pre>
