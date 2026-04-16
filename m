From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kwin: backport https://invent.kde.org/plasma/kwin/-/merge_requests/8716 from 6.6 to fix https://bugs.kde.org/show_bug.cgi?id=511611
Date: Thu, 16 Apr 2026 08:26:32 +0000
Message-ID: <510034.c4258496542@nixpkgs.nixlore.dev>
In-Reply-To: <510034@nixpkgs.nixlore.dev>
References: <510034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510034#issuecomment-4258496542
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510034`
Commit: `ba4ce7894216263e97579068e57bc453be6d533e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- kdePackages.sierra-breeze-enhanced

  :white_check_mark: 56 packages built:

- kde-rounded-corners
- kdePackages.dynamic-workspaces
- kdePackages.karousel
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.kinfocenter
- kdePackages.kinfocenter.debug
- kdePackages.kinfocenter.dev
- kdePackages.kinfocenter.devtools
- kdePackages.koi
- kdePackages.krohnkite
- kdePackages.kwin
- kdePackages.kwin-x11
- kdePackages.kwin-x11.debug
- kdePackages.kwin-x11.dev
- kdePackages.kwin-x11.devtools
- kdePackages.kwin.debug
- kdePackages.kwin.dev
- kdePackages.kwin.devtools
- kdePackages.kzones
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- kdePackages.xdg-desktop-portal-kde
- kdePackages.xdg-desktop-portal-kde.debug
- kdePackages.xdg-desktop-portal-kde.dev
- kdePackages.xdg-desktop-portal-kde.devtools
- nixpkgs-manual
- nordic
- nordic.sddm
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- utterly-nord-plasma

---

Error logs: `x86_64-linux`

kdePackages.sierra-breeze-enhanced
<pre>  Target &quot;kcm_sierrabreezeenhanceddecoration&quot; links to:

    Qt6::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
