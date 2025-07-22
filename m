From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 2.0.12 -> 2.0.13
Date: Tue, 22 Jul 2025 08:56:45 +0000
Message-ID: <427391.c3101737119@nixpkgs.nixlore.dev>
In-Reply-To: <427391@nixpkgs.nixlore.dev>
References: <427391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427391#issuecomment-3101737119
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427391`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16439442329

---
### `x86_64-linux`

  :x: 27 packages failed to build:

- fwupd
- fwupd.debug
- fwupd.dev
- fwupd.devdoc
- fwupd.installedTests
- fwupd.lib
- fwupd.man
- gnome-firmware
- gnome-software
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators

---

Error logs: `x86_64-linux`

fwupd
<pre>Hunk #2 succeeded at 96 (offset 3 lines).
applying patch /nix/store/z1f72hab19ss4qhzvl9x4jvmkcxvgc0h-efi-app-path.patch
patching file meson.build
Hunk #1 succeeded at 496 with fuzz 2 (offset 14 lines).
applying patch /nix/store/3shw6333rcki5r3ir5i6glq9r49crbgk-8959.diff?full_index=1
patching file meson.build
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file meson.build.rej
patching file plugins/uefi-capsule/fu-self-test.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file plugins/uefi-capsule/fu-self-test.c.rej
patching file plugins/uefi-capsule/fu-uefi-capsule-plugin.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
3 out of 3 hunks ignored -- saving rejects to file plugins/uefi-capsule/fu-uefi-capsule-plugin.c.rej</pre>

---
### `aarch64-linux`

  :x: 26 packages failed to build:

- fwupd
- fwupd.debug
- fwupd.dev
- fwupd.devdoc
- fwupd.installedTests
- fwupd.lib
- fwupd.man
- gnome-firmware
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators

---

Error logs: `aarch64-linux`

fwupd
<pre>Hunk #2 succeeded at 96 (offset 3 lines).
applying patch /nix/store/z1f72hab19ss4qhzvl9x4jvmkcxvgc0h-efi-app-path.patch
patching file meson.build
Hunk #1 succeeded at 496 with fuzz 2 (offset 14 lines).
applying patch /nix/store/3shw6333rcki5r3ir5i6glq9r49crbgk-8959.diff?full_index=1
patching file meson.build
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file meson.build.rej
patching file plugins/uefi-capsule/fu-self-test.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file plugins/uefi-capsule/fu-self-test.c.rej
patching file plugins/uefi-capsule/fu-uefi-capsule-plugin.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
3 out of 3 hunks ignored -- saving rejects to file plugins/uefi-capsule/fu-uefi-capsule-plugin.c.rej</pre>
