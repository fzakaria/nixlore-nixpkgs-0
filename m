From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Cosmic stable 1.11.0
Date: Thu, 22 Oct 2026 11:31:42 +0000
Message-ID: <577012.c6339687985@nixpkgs.nixlore.dev>
In-Reply-To: <577012@nixpkgs.nixlore.dev>
References: <577012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577012#issuecomment-6339687985
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577012 --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic`
Commit: `5b28cd82dda00d6a377975ebed486dc15f50837c`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- nixosTests.cosmic-noxwayland
- nixosTests.cosmic

  ✅ 1 test built:

- nixosTests.cosmic-autologin

  ✅ 51 packages built:

- cosmic-ext-applet-privacy-indicator
- cosmic-icons
- cosmic-design-demo
- cosmic-initial-setup
- cosmic-launcher
- cosmic-app-library
- cosmic-idle
- cosmic-osd
- cosmic-osk
- cosmic-ext-applet-weather
- cosmic-files
- cosmic-randr
- cosmic-edit
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-comp
- cosmic-sound-theme
- cosmic-ext-applet-minimon
- cosmic-ext-tweaks
- cosmic-viewer
- cosmic-ext-applet-workspace-icons
- cosmic-workspaces-epoch
- enroll
- cosmic-panel
- cosmic-ext-applet-sysinfo
- libcosmicAppHook
- cosmic-notifications
- cosmic-ext-calculator
- cosmic-ext-applet-caffeine
- examine
- oboete
- cosmic-ext-applet-mare-player
- cosmic-applets
- android-mic
- cosmic-term
- cosmic-monitor
- forecast
- miro
- cosmic-reader
- cosmic-ext-applet-external-monitor-brightness
- open-scq30
- quick-webapps
- tasks
- cosmic-player
- cosmic-store
- cosmic-wallpapers
- cosmic-bg
- xdg-desktop-portal-cosmic
- cosmic-greeter
- cosmic-settings-daemon

---

nixosTests.cosmic-noxwayland
<pre>11:30:16Z [ERROR] [L:199] The polkit authentication test failed
11:30:16Z [INFO] [L:213] ================================================================================
11:30:16Z [INFO] [L:214] Performing test to launch GUI applications
11:30:16Z [INFO] [L:242] Running: [&#x27;cosmic-edit&#x27;]
11:30:19Z [INFO] [L:279] The GUI application test for &#x27;cosmic-edit&#x27; (com.system76.CosmicEdit) passed
11:30:19Z [INFO] [L:242] Running: [&#x27;cosmic-files&#x27;]
11:30:23Z [INFO] [L:279] The GUI application test for &#x27;cosmic-files&#x27; (com.system76.CosmicFiles) passed
11:30:23Z [INFO] [L:242] Running: [&#x27;cosmic-player&#x27;]
11:30:26Z [INFO] [L:279] The GUI application test for &#x27;cosmic-player&#x27; (com.system76.CosmicPlayer) passed
11:30:26Z [INFO] [L:242] Running: [&#x27;cosmic-reader&#x27;, &#x27;/nix/store/cvr1sypddsx9fbmzz9an55a6kkaa1nag-empty-pdf&#x27;]
11:30:29Z [INFO] [L:279] The GUI application test for &#x27;cosmic-reader&#x27; (com.system76.CosmicReader) passed
11:30:29Z [INFO] [L:242] Running: [&#x27;cosmic-settings&#x27;]
11:30:34Z [INFO] [L:279] The GUI application test for &#x27;cosmic-settings&#x27; (com.system76.CosmicSettings) passed
11:30:34Z [INFO] [L:242] Running: [&#x27;cosmic-store&#x27;]
11:30:37Z [INFO] [L:279] The GUI application test for &#x27;cosmic-store&#x27; (com.system76.CosmicStore) passed
11:30:37Z [INFO] [L:242] Running: [&#x27;cosmic-term&#x27;]
11:30:40Z [INFO] [L:279] The GUI application test for &#x27;cosmic-term&#x27; (com.system76.CosmicTerm) passed

cleanup
(finished: cleanup, in 0.00 seconds)</pre>

nixosTests.cosmic
<pre>11:30:16Z [ERROR] [L:199] The polkit authentication test failed
11:30:16Z [INFO] [L:213] ================================================================================
11:30:16Z [INFO] [L:214] Performing test to launch GUI applications
11:30:16Z [INFO] [L:242] Running: [&#x27;cosmic-edit&#x27;]
11:30:19Z [INFO] [L:279] The GUI application test for &#x27;cosmic-edit&#x27; (com.system76.CosmicEdit) passed
11:30:19Z [INFO] [L:242] Running: [&#x27;cosmic-files&#x27;]
11:30:22Z [INFO] [L:279] The GUI application test for &#x27;cosmic-files&#x27; (com.system76.CosmicFiles) passed
11:30:22Z [INFO] [L:242] Running: [&#x27;cosmic-player&#x27;]
11:30:25Z [INFO] [L:279] The GUI application test for &#x27;cosmic-player&#x27; (com.system76.CosmicPlayer) passed
11:30:25Z [INFO] [L:242] Running: [&#x27;cosmic-reader&#x27;, &#x27;/nix/store/cvr1sypddsx9fbmzz9an55a6kkaa1nag-empty-pdf&#x27;]
11:30:28Z [INFO] [L:279] The GUI application test for &#x27;cosmic-reader&#x27; (com.system76.CosmicReader) passed
11:30:28Z [INFO] [L:242] Running: [&#x27;cosmic-settings&#x27;]
11:30:33Z [INFO] [L:279] The GUI application test for &#x27;cosmic-settings&#x27; (com.system76.CosmicSettings) passed
11:30:33Z [INFO] [L:242] Running: [&#x27;cosmic-store&#x27;]
11:30:36Z [INFO] [L:279] The GUI application test for &#x27;cosmic-store&#x27; (com.system76.CosmicStore) passed
11:30:36Z [INFO] [L:242] Running: [&#x27;cosmic-term&#x27;]
11:30:39Z [INFO] [L:279] The GUI application test for &#x27;cosmic-term&#x27; (com.system76.CosmicTerm) passed

cleanup
(finished: cleanup, in 0.00 seconds)</pre>

Edit: I have been looking last week a bit into the failing tests, I think this is a timing problem. We likely can wait a bit in the test for a precondition first. Maybe I will get some time this weekend to continue looking into it. The past hydra run had both tests green two days ago.
