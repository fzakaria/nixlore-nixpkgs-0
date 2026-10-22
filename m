From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Cosmic stable 1.11.0
Date: Thu, 22 Oct 2026 03:25:17 +0000
Message-ID: <577012.c6331914515@nixpkgs.nixlore.dev>
In-Reply-To: <577012@nixpkgs.nixlore.dev>
References: <577012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577012#issuecomment-6331914515
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577012 --additional-package nixosTests.cosmic-autologin-noxwayland --additional-package nixosTests.cosmic --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic-noxwayland`
Commit: `5b28cd82dda00d6a377975ebed486dc15f50837c`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.cosmic-noxwayland

  ✅ 3 tests built:

- nixosTests.cosmic
- nixosTests.cosmic-autologin-noxwayland
- nixosTests.cosmic-autologin

  ✅ 51 packages built:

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
- cosmic-files
- cosmic-greeter
- cosmic-icons
- cosmic-idle
- cosmic-initial-setup
- cosmic-launcher
- cosmic-monitor
- cosmic-notifications
- cosmic-osd
- cosmic-osk
- cosmic-panel
- cosmic-bg
- cosmic-edit
- cosmic-randr
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-reader
- cosmic-sound-theme
- cosmic-applets
- cosmic-term
- cosmic-viewer
- cosmic-player
- cosmic-workspaces-epoch
- enroll
- examine
- forecast
- libcosmicAppHook
- miro
- cosmic-comp
- cosmic-wallpapers
- cosmic-app-library
- cosmic-store
- oboete
- cosmic-design-demo
- quick-webapps
- tasks
- open-scq30
- xdg-desktop-portal-cosmic
- cosmic-settings-daemon

---

nixosTests.cosmic-noxwayland
<pre>03:24:50Z [ERROR] [L:199] The polkit authentication test failed
03:24:50Z [INFO] [L:213] ================================================================================
03:24:50Z [INFO] [L:214] Performing test to launch GUI applications
03:24:50Z [INFO] [L:242] Running: [&#x27;cosmic-edit&#x27;]
03:24:53Z [INFO] [L:279] The GUI application test for &#x27;cosmic-edit&#x27; (com.system76.CosmicEdit) passed
03:24:53Z [INFO] [L:242] Running: [&#x27;cosmic-files&#x27;]
03:24:56Z [INFO] [L:279] The GUI application test for &#x27;cosmic-files&#x27; (com.system76.CosmicFiles) passed
03:24:56Z [INFO] [L:242] Running: [&#x27;cosmic-player&#x27;]
03:24:59Z [INFO] [L:279] The GUI application test for &#x27;cosmic-player&#x27; (com.system76.CosmicPlayer) passed
03:24:59Z [INFO] [L:242] Running: [&#x27;cosmic-reader&#x27;, &#x27;/nix/store/cvr1sypddsx9fbmzz9an55a6kkaa1nag-empty-pdf&#x27;]
03:25:01Z [INFO] [L:279] The GUI application test for &#x27;cosmic-reader&#x27; (com.system76.CosmicReader) passed
03:25:01Z [INFO] [L:242] Running: [&#x27;cosmic-settings&#x27;]
03:25:05Z [INFO] [L:279] The GUI application test for &#x27;cosmic-settings&#x27; (com.system76.CosmicSettings) passed
03:25:05Z [INFO] [L:242] Running: [&#x27;cosmic-store&#x27;]
03:25:08Z [INFO] [L:279] The GUI application test for &#x27;cosmic-store&#x27; (com.system76.CosmicStore) passed
03:25:08Z [INFO] [L:242] Running: [&#x27;cosmic-term&#x27;]
03:25:11Z [INFO] [L:279] The GUI application test for &#x27;cosmic-term&#x27; (com.system76.CosmicTerm) passed

cleanup
(finished: cleanup, in 0.00 seconds)</pre>
