From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] COSMIC 1.12.0
Date: Tue, 01 Dec 2026 22:00:37 +0000
Message-ID: <594799.c7327137625@nixpkgs.nixlore.dev>
In-Reply-To: <594799@nixpkgs.nixlore.dev>
References: <594799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594799#issuecomment-7327137625
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594799 --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic --additional-package nixosTests.cosmic-autologin-noxwayland`
Commit: `a6e5dbd7182f866f1719c6083b7bfe66b14a671b`

---
### `x86_64-linux`

  ❌ 6 packages failed to build:

- cosmic-files
- cosmic-bg
- nixosTests.cosmic
- nixosTests.cosmic-autologin-noxwayland
- nixosTests.cosmic-autologin
- nixosTests.cosmic-noxwayland

  ✅ 51 packages built:

- cosmic-app-library
- cosmic-design-demo
- cosmic-edit
- cosmic-ext-applet-caffeine
- cosmic-ext-applet-external-monitor-brightness
- cosmic-applets
- cosmic-ext-applet-minimon
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-sysinfo
- cosmic-ext-applet-weather
- cosmic-ext-applet-workspace-icons
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-greeter
- cosmic-icons
- cosmic-idle
- cosmic-initial-setup
- cosmic-launcher
- cosmic-monitor
- cosmic-notifications
- cosmic-osd
- cosmic-osk
- cosmic-comp
- cosmic-randr
- cosmic-reader
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-panel
- cosmic-sound-theme
- cosmic-ext-applet-mare-player
- cosmic-term
- cosmic-viewer
- cosmic-wallpapers
- cosmic-workspaces-epoch
- enroll
- android-mic
- forecast
- libcosmicAppHook
- miro
- cosmic-player
- examine
- cosmic-store
- cosmic-settings-daemon
- oboete
- onagre
- open-scq30
- pop-launcher
- quick-webapps
- tasks
- xdg-desktop-portal-cosmic

---

cosmic-files
<pre>test tab::tests::scan_path_returns_empty_vec_for_invalid_path ... ok
test tab::tests::tab_click_double_opens_folder ... ok
test tab::tests::item_thumbnail_text_preview_small_utf8_returns_text ... ok
test tab::tests::tab_click_single_selects_item ... ok
test tab::tests::tab_locationup_moves_up_hierarchy ... ok
test operation::tests::copying_file_multiple_times_to_same_location ... ok
test operation::tests::copy_dir_to_same_location ... ok

failures:

---- operation::tests::extract_zip_with_files_and_symlink stdout ----
Error: OperationError { kind: Generic(&quot;unsupported mime type \&quot;application/x-zerosize\&quot;&quot;) }

failures:
    operation::tests::extract_zip_with_files_and_symlink

test result: FAILED. 44 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.10s

error: test failed, to rerun pass `-p cosmic-files --lib`</pre>

cosmic-bg
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/qbpkvq7ig4f3w50y6vklhlx4vcd70fs1-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
separate-debug-info: recording checksum of source files for debug support...
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation cosmic-bg-1.12.0: ERROR: pattern /usr/share/backgrounds/cosmic/orion_nebula_nasa_heic0601a.jpg doesn&#x27;t match anything in file &#x27;config/src/lib.rs&#x27;</pre>
