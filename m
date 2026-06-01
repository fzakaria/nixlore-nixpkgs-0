From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] uriparser: move gtest from nativeCheckInputs to checkInputs
Date: Mon, 01 Jun 2026 00:46:38 +0000
Message-ID: <526450.c4588768162@nixpkgs.nixlore.dev>
In-Reply-To: <526450@nixpkgs.nixlore.dev>
References: <526450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526450#issuecomment-4588768162
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526450`
Commit: `406fc80e79d8eb605c30f47a2c4177c814ac4863`

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- boca
- brutespray
- crowbar
- freac
- freerdp
- gnome-connections
- gnome-control-center
- gnome-remote-desktop
- gtk-frdp
- guacamole-server
- kdePackages.krdc
- kdePackages.krdp
- librenms
- medusa
- miktex
- monitoring-plugins
- nagiosPlugins.check_wmi_plus
- phosh
- phosh-mobile-settings
- remmina
- uriparser
- weston
- winboat
- x11docker
- xwayland-run

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- boca
- brutespray
- crowbar
- freac
- freerdp
- gnome-connections
- gnome-control-center
- gnome-remote-desktop
- gtk-frdp
- kdePackages.krdc
- kdePackages.krdp
- librenms
- medusa
- miktex
- monitoring-plugins
- phosh
- phosh-mobile-settings
- remmina
- uriparser
- weston
- x11docker
- xwayland-run

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- gtk-frdp

  :white_check_mark: 5 packages built:

- brutespray
- freerdp
- medusa
- remmina
- uriparser

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- gtk-frdp

  :white_check_mark: 5 packages built:

- brutespray
- freerdp
- medusa
- remmina
- uriparser

---

gtk-frdp
<pre>   45 | #define SETTINGS_DEPRECATED(x) WINPR_DEPRECATED(x)
      |                                ^
/nix/store/jpv5axnjh91bbv09hk4sw6y8vc841c2f-freerdp-3.26.0/lib/pkgconfig/../../include/winpr3/winpr/platform.h:567:50: note: expanded from macro &#x27;WINPR_DEPRECATED&#x27;
  567 | #define WINPR_DEPRECATED(obj) obj __attribute__((deprecated))
      |                                                  ^
../src/frdp-session.c:1238:15: warning: &#x27;GfxAVC444&#x27; is deprecated [-Wdeprecated-declarations]
 1238 |     settings-&gt;GfxAVC444 = FALSE;
      |               ^
/nix/store/jpv5axnjh91bbv09hk4sw6y8vc841c2f-freerdp-3.26.0/lib/pkgconfig/../../include/freerdp3/freerdp/settings_types_private.h:741:2: note: &#x27;GfxAVC444&#x27; has been explicitly marked deprecated here
  741 |         SETTINGS_DEPRECATED(ALIGN64 BOOL GfxAVC444);        /* 3845 */
      |         ^
/nix/store/jpv5axnjh91bbv09hk4sw6y8vc841c2f-freerdp-3.26.0/lib/pkgconfig/../../include/freerdp3/freerdp/settings_types_private.h:45:32: note: expanded from macro &#x27;SETTINGS_DEPRECATED&#x27;
   45 | #define SETTINGS_DEPRECATED(x) WINPR_DEPRECATED(x)
      |                                ^
/nix/store/jpv5axnjh91bbv09hk4sw6y8vc841c2f-freerdp-3.26.0/lib/pkgconfig/../../include/winpr3/winpr/platform.h:567:50: note: expanded from macro &#x27;WINPR_DEPRECATED&#x27;
  567 | #define WINPR_DEPRECATED(obj) obj __attribute__((deprecated))
      |                                                  ^
67 warnings and 7 errors generated.
[3/9] Compiling C object src/libgtk-frdp-0.2.dylib.p/frdp-channel.c.o
ninja: build stopped: subcommand failed.</pre>

---

gtk-frdp
<pre>   45 | #define SETTINGS_DEPRECATED(x) WINPR_DEPRECATED(x)
      |                                ^
/nix/store/3wbfci2gvqxma885h8mc22c6padq1hvb-freerdp-3.26.0/lib/pkgconfig/../../include/winpr3/winpr/platform.h:567:50: note: expanded from macro &#x27;WINPR_DEPRECATED&#x27;
  567 | #define WINPR_DEPRECATED(obj) obj __attribute__((deprecated))
      |                                                  ^
../src/frdp-session.c:1238:15: warning: &#x27;GfxAVC444&#x27; is deprecated [-Wdeprecated-declarations]
 1238 |     settings-&gt;GfxAVC444 = FALSE;
      |               ^
/nix/store/3wbfci2gvqxma885h8mc22c6padq1hvb-freerdp-3.26.0/lib/pkgconfig/../../include/freerdp3/freerdp/settings_types_private.h:741:2: note: &#x27;GfxAVC444&#x27; has been explicitly marked deprecated here
  741 |         SETTINGS_DEPRECATED(ALIGN64 BOOL GfxAVC444);        /* 3845 */
      |         ^
/nix/store/3wbfci2gvqxma885h8mc22c6padq1hvb-freerdp-3.26.0/lib/pkgconfig/../../include/freerdp3/freerdp/settings_types_private.h:45:32: note: expanded from macro &#x27;SETTINGS_DEPRECATED&#x27;
   45 | #define SETTINGS_DEPRECATED(x) WINPR_DEPRECATED(x)
      |                                ^
/nix/store/3wbfci2gvqxma885h8mc22c6padq1hvb-freerdp-3.26.0/lib/pkgconfig/../../include/winpr3/winpr/platform.h:567:50: note: expanded from macro &#x27;WINPR_DEPRECATED&#x27;
  567 | #define WINPR_DEPRECATED(obj) obj __attribute__((deprecated))
      |                                                  ^
67 warnings and 7 errors generated.
[2/9] Compiling C object src/libgtk-frdp-0.2.dylib.p/frdp-display.c.o
ninja: build stopped: subcommand failed.</pre>
