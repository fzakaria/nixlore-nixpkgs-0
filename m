From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Cosmic stable 1.9.0
Date: Tue, 29 Sep 2026 23:19:38 +0000
Message-ID: <566696.c5900927728@nixpkgs.nixlore.dev>
In-Reply-To: <566696@nixpkgs.nixlore.dev>
References: <566696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566696#issuecomment-5900927728
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566696 --additional-package nixosTests.cosmic --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic-autologin-noxwayland --additional-package nixosTests.cosmic-noxwayland`
Commit: `ca282c0458f93534b247cb7748acf34f40eab954`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 2 packages failed to build:

- nixosTests.cosmic
- nixosTests.cosmic-noxwayland

  ✅ 2 tests built:

- nixosTests.cosmic-autologin
- nixosTests.cosmic-autologin-noxwayland

  ✅ 50 packages built:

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
- cosmic-player
- cosmic-randr
- cosmic-reader
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-settings-daemon
- cosmic-sound-theme
- cosmic-store
- cosmic-term
- cosmic-viewer
- cosmic-wallpapers
- cosmic-workspaces-epoch
- examine
- forecast
- libcosmicAppHook
- miro
- cosmic-bg
- cosmic-comp
- cosmic-applets
- oboete
- cosmic-edit
- cosmic-app-library
- quick-webapps
- open-scq30
- cosmic-design-demo
- tasks
- xdg-desktop-portal-cosmic

---

nixosTests.cosmic
<pre>23:19:10Z [ERROR] [L:199] The polkit authentication test failed
23:19:10Z [INFO] [L:213] ================================================================================
23:19:10Z [INFO] [L:214] Performing test to launch GUI applications
23:19:10Z [INFO] [L:242] Running: [&#x27;cosmic-edit&#x27;]
23:19:13Z [INFO] [L:279] The GUI application test for &#x27;cosmic-edit&#x27; (com.system76.CosmicEdit) passed
23:19:13Z [INFO] [L:242] Running: [&#x27;cosmic-files&#x27;]
23:19:16Z [INFO] [L:279] The GUI application test for &#x27;cosmic-files&#x27; (com.system76.CosmicFiles) passed
23:19:16Z [INFO] [L:242] Running: [&#x27;cosmic-player&#x27;]
23:19:19Z [INFO] [L:279] The GUI application test for &#x27;cosmic-player&#x27; (com.system76.CosmicPlayer) passed
23:19:19Z [INFO] [L:242] Running: [&#x27;cosmic-reader&#x27;, &#x27;/nix/store/sap4gn2jjbldcicx8clmnx6qr7nrzi4c-empty-pdf&#x27;]
23:19:21Z [INFO] [L:279] The GUI application test for &#x27;cosmic-reader&#x27; (com.system76.CosmicReader) passed
23:19:21Z [INFO] [L:242] Running: [&#x27;cosmic-settings&#x27;]
23:19:25Z [INFO] [L:279] The GUI application test for &#x27;cosmic-settings&#x27; (com.system76.CosmicSettings) passed
23:19:25Z [INFO] [L:242] Running: [&#x27;cosmic-store&#x27;]
23:19:28Z [INFO] [L:279] The GUI application test for &#x27;cosmic-store&#x27; (com.system76.CosmicStore) passed
23:19:28Z [INFO] [L:242] Running: [&#x27;cosmic-term&#x27;]
23:19:31Z [INFO] [L:279] The GUI application test for &#x27;cosmic-term&#x27; (com.system76.CosmicTerm) passed

cleanup
(finished: cleanup, in 0.00 seconds)</pre>
