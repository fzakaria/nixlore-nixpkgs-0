From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] COSMIC Stable 1.10.0
Date: Sun, 11 Oct 2026 11:11:42 +0000
Message-ID: <572347.c6108410025@nixpkgs.nixlore.dev>
In-Reply-To: <572347@nixpkgs.nixlore.dev>
References: <572347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572347#issuecomment-6108410025
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572347 --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic`
Commit: `33fbae2dadfaf7e86cfba41b479c1d1d4199d96f`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- cosmic-comp
- nixosTests.cosmic-noxwayland
- nixosTests.cosmic
- nixosTests.cosmic-autologin

  ✅ 50 packages built:

- android-mic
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
- cosmic-ext-calculator
- cosmic-sound-theme
- cosmic-ext-applet-weather
- cosmic-term
- cosmic-viewer
- cosmic-workspaces-epoch
- enroll
- examine
- forecast
- libcosmicAppHook
- cosmic-applets
- miro
- cosmic-wallpapers
- cosmic-ext-applet-caffeine
- oboete
- cosmic-ext-applet-workspace-icons
- quick-webapps
- cosmic-store
- cosmic-ext-applet-minimon
- open-scq30
- tasks
- cosmic-app-library
- xdg-desktop-portal-cosmic
- cosmic-edit
- cosmic-design-demo
- cosmic-ext-applet-external-monitor-brightness
- cosmic-settings-daemon
- cosmic-ext-applet-sysinfo
- cosmic-bg
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-mare-player

---

cosmic-comp
<pre>   Compiling cosmic-settings-config v0.1.0 (https://github.com/pop-os/cosmic-settings-daemon#e37160f1)
   Compiling iced_tiny_skia v0.14.0 (https://github.com/pop-os/libcosmic#d922ac38)
   Compiling iced_program v0.14.0 (https://github.com/pop-os/libcosmic#d922ac38)
   Compiling iced_renderer v0.14.0 (https://github.com/pop-os/libcosmic#d922ac38)
   Compiling iced_widget v0.14.2 (https://github.com/pop-os/libcosmic#d922ac38)
   Compiling cosmic-settings-daemon-config v0.1.0 (https://github.com/pop-os/cosmic-settings-daemon#e37160f1)
   Compiling iced v0.14.0 (https://github.com/pop-os/libcosmic#d922ac38)
    Finished `release` profile [optimized] target(s) in 8m 02s
warning: the following packages contain code that will be rejected by a future version of Rust: proc-macro-error2 v2.0.1
note: to see what the problems were, use the option `--future-incompat-report`, or run `cargo report future-incompatibilities --id 1`
buildPhase completed in 8 minutes 3 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
no test target found in just, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: --set prefix /nix/store/v90jf8z5abifhdp510by98kf0c5v5xj2-cosmic-comp-1.10.0 --set cargo-target-dir target/x86_64-unknown-linux-gnu install
install -Dm0755 target/x86_64-unknown-linux-gnu/release/cosmic-comp /nix/store/v90jf8z5abifhdp510by98kf0c5v5xj2-cosmic-comp-1.10.0/bin/cosmic-comp
install: cannot stat &#x27;target/x86_64-unknown-linux-gnu/release/cosmic-comp&#x27;: No such file or directory
error: recipe `install` failed on line 46 with exit code 1</pre>
