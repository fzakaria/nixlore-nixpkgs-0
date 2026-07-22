From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: COSMIC - Wallpaper page in `cosmic-settings` is black
Date: Wed, 22 Jul 2026 19:03:44 +0000
Message-ID: <508831.c5050280630@nixpkgs.nixlore.dev>
In-Reply-To: <508831@nixpkgs.nixlore.dev>
References: <508831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508831#issuecomment-5050280630
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can add the /run/ folder in COSMIC as a custom folder and it works but it does not recognize this folder as the default folder for the Wallpapers option.

https://github.com/user-attachments/assets/6da2899b-ccda-4de7-bd38-fdb18f4d0f7a
https://github.com/user-attachments/assets/499ad13a-5755-4cd3-a944-b849c67abd66

From the terminal side I get this from opening cosmic-settings
```
  ERROR  Failed to read config 'accessibility_zoom', err: GetKey("accessibility_zoom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
    at cosmic-settings/src/pages/accessibility/magnifier.rs:55 on main

  ERROR  shortcuts custom config error: GetKey("custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
    at /build/cosmic-settings-1.2.0-vendor/source-git-14/cosmic-settings-config-0.1.0/src/shortcuts/mod.rs:43 on main

  ERROR  Failed to read config 'focus_follows_cursor_delay', err: GetKey("focus_follows_cursor_delay", Os { code: 2, kind: NotFound, message: "No such file or directory" })
    at cosmic-settings/src/pages/desktop/window_management.rs:66 on main

  ERROR  Failed to read config 'active_hint', err: GetKey("active_hint", Os { code: 2, kind: NotFound, message: "No such file or directory" })
    at cosmic-settings/src/pages/desktop/window_management.rs:75 on main

  ERROR  shortcuts custom config error: GetKey("custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
    at /build/cosmic-settings-1.2.0-vendor/source-git-14/cosmic-settings-config-0.1.0/src/shortcuts/mod.rs:43 on main

  ERROR  Failed to read config 'workspaces', err: GetKey("workspaces", Os { code: 2, kind: NotFound, message: "No such file or directory" })
    at cosmic-settings/src/pages/desktop/workspaces.rs:40 on main

  ERROR  Failed to read config 'workspaces', err: GetKey("workspaces", Os { code: 2, kind: NotFound, message: "No such file or directory" })
    at cosmic-settings/src/pages/input/touchpad.rs:26 on main

  ERROR  Failed to read config 'descale_xwayland', err: GetKey("descale_xwayland", Os { code: 2, kind: NotFound, message: "No such file or directory" })
    at cosmic-settings/src/pages/applications/legacy_applications.rs:53 on main

  ERROR  Failed to read config 'xwayland_eavesdropping', err: GetKey("xwayland_eavesdropping", Os { code: 2, kind: NotFound, message: "No such file or directory" })
    at cosmic-settings/src/pages/applications/legacy_applications.rs:62 on main

  ERROR  error reading background config, why: RonSpanned(SpannedError { code: ExpectedString, span: Span { start: Position { line: 1, col: 2 }, end: Position { line: 1, col: 2 } } })
    at /build/cosmic-settings-1.2.0-vendor/source-git-5/cosmic-bg-config-1.0.3/src/lib.rs:39 on main

  ERROR  error reading background config, why: RonSpanned(SpannedError { code: ExpectedString, span: Span { start: Position { line: 1, col: 2 }, end: Position { line: 1, col: 2 } } })
    at /build/cosmic-settings-1.2.0-vendor/source-git-5/cosmic-bg-config-1.0.3/src/lib.rs:39 on main

  ERROR  error reading background config, why: RonSpanned(SpannedError { code: ExpectedString, span: Span { start: Position { line: 1, col: 2 }, end: Position { line: 1, col: 2 } } })
    at /build/cosmic-settings-1.2.0-vendor/source-git-5/cosmic-bg-config-1.0.3/src/lib.rs:39 on main

```
