From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Cosmic stable 1.0.15
Date: Thu, 04 Jun 2026 15:52:18 +0000
Message-ID: <527825.c4623836511@nixpkgs.nixlore.dev>
In-Reply-To: <527825@nixpkgs.nixlore.dev>
References: <527825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527825#issuecomment-4623836511
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527825 --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic-autologin-noxwayland --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic`
Commit: `f34ae56606bb6459391b92d15d97963230c76a76`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- cosmic-osd
- cosmic-osd.debug
- nixosTests.cosmic
- nixosTests.cosmic-autologin
- nixosTests.cosmic-autologin-noxwayland
- nixosTests.cosmic-noxwayland

  :white_check_mark: 66 packages built:

- cosmic-applets
- cosmic-applets.debug
- cosmic-applibrary
- cosmic-applibrary.debug
- cosmic-bg
- cosmic-bg.debug
- cosmic-comp
- cosmic-comp.debug
- cosmic-design-demo
- cosmic-design-demo.debug
- cosmic-edit
- cosmic-edit.debug
- cosmic-ext-applet-caffeine
- cosmic-ext-applet-external-monitor-brightness
- cosmic-ext-applet-minimon
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-sysinfo
- cosmic-ext-applet-weather
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-ext-tweaks.debug
- cosmic-files
- cosmic-files.debug
- cosmic-greeter
- cosmic-greeter.debug
- cosmic-icons
- cosmic-idle
- cosmic-idle.debug
- cosmic-initial-setup
- cosmic-initial-setup.debug
- cosmic-launcher
- cosmic-launcher.debug
- cosmic-notifications
- cosmic-notifications.debug
- cosmic-panel
- cosmic-panel.debug
- cosmic-player
- cosmic-player.debug
- cosmic-randr
- cosmic-randr.debug
- cosmic-reader
- cosmic-reader.debug
- cosmic-screenshot
- cosmic-screenshot.debug
- cosmic-session
- cosmic-session.debug
- cosmic-settings
- cosmic-settings-daemon
- cosmic-settings-daemon.debug
- cosmic-settings.debug
- cosmic-store
- cosmic-store.debug
- cosmic-term
- cosmic-term.debug
- cosmic-wallpapers
- cosmic-workspaces-epoch
- cosmic-workspaces-epoch.debug
- examine
- forecast
- libcosmicAppHook
- miro
- oboete
- quick-webapps
- tasks
- xdg-desktop-portal-cosmic
- xdg-desktop-portal-cosmic.debug

---

Error logs: `x86_64-linux`

cosmic-osd
<pre>separate-debug-info: recording checksum of source files for debug support...
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cosmic-osd-1.0.15-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: libcosmicAppVergenHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;libcosmicAppVergenHook&quot; }
Running phase: libcosmicAppLinkerArgsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;libcosmicAppLinkerArgsHook&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 8 --target x86_64-unknown-linux-gnu --offline --profile release
error: source `original-source-git-8` defines source https://github.com/pop-os/cosmic-settings, but that source is already defined by `original-source-git-11`
note: Sources are not allowed to be defined multiple times.</pre>
