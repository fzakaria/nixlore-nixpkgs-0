From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.5.0
Date: Wed, 29 Jul 2026 18:10:47 +0000
Message-ID: <547132.c5121757785@nixpkgs.nixlore.dev>
In-Reply-To: <547132@nixpkgs.nixlore.dev>
References: <547132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547132#issuecomment-5121757785
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547132 --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic-autologin-noxwayland --additional-package nixosTests.cosmic`
Commit: `b283f0d111b11953aeb64725681dff6e03067bbe`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.cosmic

  :white_check_mark: 3 tests built:

- nixosTests.cosmic-autologin
- nixosTests.cosmic-autologin-noxwayland
- nixosTests.cosmic-noxwayland

  :white_check_mark: 44 packages built:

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
- cosmic-settings-daemon
- cosmic-sound-theme
- cosmic-store
- cosmic-term
- cosmic-wallpapers
- cosmic-workspaces-epoch
- examine
- forecast
- libcosmicAppHook
- miro
- oboete
- quick-webapps
- tasks
- xdg-desktop-portal-cosmic

---

nixosTests.cosmic
<pre>18:08:43Z [INFO] [L:197] The polkit authentication test passed
18:08:43Z [INFO] [L:213] ================================================================================
18:08:43Z [INFO] [L:214] Performing test to launch GUI applications
18:08:43Z [INFO] [L:242] Running: [&#x27;cosmic-edit&#x27;]
18:08:46Z [INFO] [L:279] The GUI application test for &#x27;cosmic-edit&#x27; (com.system76.CosmicEdit) passed
18:08:46Z [INFO] [L:242] Running: [&#x27;cosmic-files&#x27;]
18:08:50Z [INFO] [L:279] The GUI application test for &#x27;cosmic-files&#x27; (com.system76.CosmicFiles) passed
18:08:50Z [INFO] [L:242] Running: [&#x27;cosmic-player&#x27;]
18:08:53Z [INFO] [L:279] The GUI application test for &#x27;cosmic-player&#x27; (com.system76.CosmicPlayer) passed
18:08:53Z [INFO] [L:242] Running: [&#x27;cosmic-reader&#x27;, &#x27;/nix/store/9ckam32380v63031yvb61w3a3gsfz7d8-empty-pdf&#x27;]
18:08:56Z [INFO] [L:279] The GUI application test for &#x27;cosmic-reader&#x27; (com.system76.CosmicReader) passed
18:08:56Z [INFO] [L:242] Running: [&#x27;cosmic-settings&#x27;]
18:09:02Z [INFO] [L:279] The GUI application test for &#x27;cosmic-settings&#x27; (com.system76.CosmicSettings) passed
18:09:02Z [INFO] [L:242] Running: [&#x27;cosmic-store&#x27;]
18:09:05Z [INFO] [L:279] The GUI application test for &#x27;cosmic-store&#x27; (com.system76.CosmicStore) passed
18:09:05Z [INFO] [L:242] Running: [&#x27;cosmic-term&#x27;]
18:09:08Z [INFO] [L:279] The GUI application test for &#x27;cosmic-term&#x27; (com.system76.CosmicTerm) passed

cleanup
(finished: cleanup, in 0.00 seconds)</pre>

Edit: Seems to be a flaky test. Was that already known? Should we investigate more?
