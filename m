From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] COSMIC Stable 1.10.0
Date: Tue, 13 Oct 2026 14:39:53 +0000
Message-ID: <572347.c6148095838@nixpkgs.nixlore.dev>
In-Reply-To: <572347@nixpkgs.nixlore.dev>
References: <572347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572347#issuecomment-6148095838
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572347 --additional-package nixosTests.cosmic --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic-noxwayland`
Commit: `c1a77c2ed8e2165817b986795b01473d03561e3c`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- nixosTests.cosmic-noxwayland
- nixosTests.cosmic

  ✅ 1 test built:

- nixosTests.cosmic-autologin

  ✅ 51 packages built:

- cosmic-icons
- cosmic-ext-calculator
- cosmic-idle
- cosmic-ext-applet-external-monitor-brightness
- cosmic-app-library
- cosmic-applets
- cosmic-comp
- cosmic-design-demo
- cosmic-ext-applet-sysinfo
- cosmic-randr
- cosmic-reader
- cosmic-ext-applet-caffeine
- cosmic-ext-applet-workspace-icons
- cosmic-settings
- cosmic-screenshot
- cosmic-bg
- cosmic-ext-tweaks
- cosmic-ext-applet-minimon
- cosmic-ext-applet-weather
- cosmic-wallpapers
- cosmic-files
- cosmic-term
- cosmic-sound-theme
- cosmic-notifications
- libcosmicAppHook
- cosmic-panel
- cosmic-ext-applet-privacy-indicator
- cosmic-viewer
- cosmic-launcher
- cosmic-osk
- cosmic-player
- cosmic-session
- examine
- cosmic-osd
- cosmic-ext-applet-mare-player
- open-scq30
- enroll
- miro
- cosmic-greeter
- cosmic-edit
- quick-webapps
- cosmic-store
- oboete
- android-mic
- cosmic-monitor
- cosmic-settings-daemon
- forecast
- cosmic-initial-setup
- tasks
- cosmic-workspaces-epoch
- xdg-desktop-portal-cosmic

---

nixosTests.cosmic-noxwayland
<pre>14:39:16Z [INFO] [L:197] The polkit authentication test passed
14:39:16Z [INFO] [L:213] ================================================================================
14:39:16Z [INFO] [L:214] Performing test to launch GUI applications
14:39:16Z [INFO] [L:242] Running: [&#x27;cosmic-edit&#x27;]
14:39:19Z [INFO] [L:279] The GUI application test for &#x27;cosmic-edit&#x27; (com.system76.CosmicEdit) passed
14:39:19Z [INFO] [L:242] Running: [&#x27;cosmic-files&#x27;]
14:39:22Z [INFO] [L:279] The GUI application test for &#x27;cosmic-files&#x27; (com.system76.CosmicFiles) passed
14:39:22Z [INFO] [L:242] Running: [&#x27;cosmic-player&#x27;]
14:39:25Z [INFO] [L:279] The GUI application test for &#x27;cosmic-player&#x27; (com.system76.CosmicPlayer) passed
14:39:25Z [INFO] [L:242] Running: [&#x27;cosmic-reader&#x27;, &#x27;/nix/store/sap4gn2jjbldcicx8clmnx6qr7nrzi4c-empty-pdf&#x27;]
14:39:27Z [INFO] [L:279] The GUI application test for &#x27;cosmic-reader&#x27; (com.system76.CosmicReader) passed
14:39:27Z [INFO] [L:242] Running: [&#x27;cosmic-settings&#x27;]
14:39:32Z [INFO] [L:279] The GUI application test for &#x27;cosmic-settings&#x27; (com.system76.CosmicSettings) passed
14:39:32Z [INFO] [L:242] Running: [&#x27;cosmic-store&#x27;]
14:39:35Z [INFO] [L:279] The GUI application test for &#x27;cosmic-store&#x27; (com.system76.CosmicStore) passed
14:39:35Z [INFO] [L:242] Running: [&#x27;cosmic-term&#x27;]
14:39:38Z [INFO] [L:279] The GUI application test for &#x27;cosmic-term&#x27; (com.system76.CosmicTerm) passed

cleanup
(finished: cleanup, in 0.00 seconds)</pre>

nixosTests.cosmic
<pre>14:39:16Z [INFO] [L:197] The polkit authentication test passed
14:39:16Z [INFO] [L:213] ================================================================================
14:39:16Z [INFO] [L:214] Performing test to launch GUI applications
14:39:16Z [INFO] [L:242] Running: [&#x27;cosmic-edit&#x27;]
14:39:19Z [INFO] [L:279] The GUI application test for &#x27;cosmic-edit&#x27; (com.system76.CosmicEdit) passed
14:39:19Z [INFO] [L:242] Running: [&#x27;cosmic-files&#x27;]
14:39:22Z [INFO] [L:279] The GUI application test for &#x27;cosmic-files&#x27; (com.system76.CosmicFiles) passed
14:39:22Z [INFO] [L:242] Running: [&#x27;cosmic-player&#x27;]
14:39:25Z [INFO] [L:279] The GUI application test for &#x27;cosmic-player&#x27; (com.system76.CosmicPlayer) passed
14:39:25Z [INFO] [L:242] Running: [&#x27;cosmic-reader&#x27;, &#x27;/nix/store/sap4gn2jjbldcicx8clmnx6qr7nrzi4c-empty-pdf&#x27;]
14:39:27Z [INFO] [L:279] The GUI application test for &#x27;cosmic-reader&#x27; (com.system76.CosmicReader) passed
14:39:28Z [INFO] [L:242] Running: [&#x27;cosmic-settings&#x27;]
14:39:33Z [INFO] [L:279] The GUI application test for &#x27;cosmic-settings&#x27; (com.system76.CosmicSettings) passed
14:39:33Z [INFO] [L:242] Running: [&#x27;cosmic-store&#x27;]
14:39:36Z [INFO] [L:279] The GUI application test for &#x27;cosmic-store&#x27; (com.system76.CosmicStore) passed
14:39:36Z [INFO] [L:242] Running: [&#x27;cosmic-term&#x27;]
14:39:39Z [INFO] [L:279] The GUI application test for &#x27;cosmic-term&#x27; (com.system76.CosmicTerm) passed

cleanup
(finished: cleanup, in 0.00 seconds)</pre>
