From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: random moments where screen gets locked
Date: Wed, 06 Aug 2025 13:35:17 +0000
Message-ID: <430719.c3160208590@nixpkgs.nixlore.dev>
In-Reply-To: <430719@nixpkgs.nixlore.dev>
References: <430719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430719#issuecomment-3160208590
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange. It works for me?

```
~ via  v3.11.12
❯ sudo journalctl -xeu session-3.scope | tee /dev/null
Aug 06 09:29:32 gavin-laptop-nixos-1 systemd[1]: Started Session 3 of User gavin.
░░ Subject: A start job for unit session-3.scope has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A start job for unit session-3.scope has finished successfully.
░░
░░ The job identifier is 1929.
Aug 06 09:29:32 gavin-laptop-nixos-1 cosmic-session[1509]: Starting cosmic-session
Aug 06 09:29:32 gavin-laptop-nixos-1 cosmic-session[1509]: starting process ' COSMIC_SESSION_SOCK=12 cosmic-comp '
Aug 06 09:29:32 gavin-laptop-nixos-1 .cosmic-comp-wrapped[1523]: Key-Binding 'Period' only matched case insensitive for "period"
Aug 06 09:29:32 gavin-laptop-nixos-1 .cosmic-comp-wrapped[1523]: Key-Binding 'Comma' only matched case insensitive for "comma"
Aug 06 09:29:32 gavin-laptop-nixos-1 .cosmic-comp-wrapped[1523]: tiling exceptions custom config error: GetKey("tiling_exception_custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Aug 06 09:29:32 gavin-laptop-nixos-1 .cosmic-comp-wrapped[1523]: Unable to become drm master, assuming unprivileged mode
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: got environmental variables from cosmic-comp: [("WAYLAND_DISPLAY", "wayland-1"), ("DISPLAY", ":1")]
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: starting process ' cosmic-settings-daemon '
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: starting process ' WAYLAND_DISPLAY=wayland-1 DISPLAY=:1 XDG_SESSION_TYPE=wayland DAEMON_NOTIFICATIONS_FD=23 WAYLAND_SOCKET=25 cosmic-notifications '
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: sending 1 fds
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: starting process ' WAYLAND_DISPLAY=wayland-1 DISPLAY=:1 XDG_SESSION_TYPE=wayland PANEL_NOTIFICATIONS_FD=21 WAYLAND_SOCKET=25 cosmic-panel '
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: sending 1 fds
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: starting process ' WAYLAND_DISPLAY=wayland-1 DISPLAY=:1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=25 cosmic-app-library '
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: sending 1 fds
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: starting process ' WAYLAND_DISPLAY=wayland-1 DISPLAY=:1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=38 cosmic-launcher '
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: sending 1 fds
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: starting process ' WAYLAND_DISPLAY=wayland-1 DISPLAY=:1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=44 cosmic-workspaces '
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: sending 1 fds
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: starting process ' WAYLAND_DISPLAY=wayland-1 DISPLAY=:1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=51 cosmic-osd '
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: sending 1 fds
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: starting process ' WAYLAND_DISPLAY=wayland-1 DISPLAY=:1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=55 cosmic-bg '
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: sending 1 fds
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: starting process ' WAYLAND_DISPLAY=wayland-1 DISPLAY=:1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=60 cosmic-greeter '
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: sending 1 fds
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: starting process ' WAYLAND_DISPLAY=wayland-1 DISPLAY=:1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=69 cosmic-files-applet '
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: sending 1 fds
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: starting process ' WAYLAND_DISPLAY=wayland-1 DISPLAY=:1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=73 cosmic-idle '
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: sending 1 fds
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: starting process ' WAYLAND_DISPLAY=wayland-1 DISPLAY=:1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=81 PORTAL_WAYLAND_SOCKET=65 /nix/store/5hkn56zhsnw1y8l4qg0cim13y5bh8c31-xdg-desktop-portal-cosmic-1.0.0-alpha.7/libexec/xdg-desktop-portal-cosmic '
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: sending 2 fds
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: [2025-08-06T13:29:33Z ERROR cosmic_settings_config::shortcuts] failed to read system shortcuts config 'system_actions': RonSpanned(SpannedError { code: NoSuchEnumVariant { expected: ["AppLibrary", "BrightnessDown", "BrightnessUp", "HomeFolder", "KeyboardBrightnessDown", "KeyboardBrightnessUp", "Launcher", "LockScreen", "Mute", "MuteMic", "PlayPause", "PlayNext", "PlayPrev", "Screenshot", "Terminal", "VolumeLower", "VolumeRaise", "WebBrowser", "WindowSwitcher", "WindowSwitcherPrevious", "WorkspaceOverview"], found: "InputSourceSwitch", outer: Some("System") }, position: Position { line: 9, col: 22 } })
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: Geolocation service not in use
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:29:33 gavin-laptop-nixos-1 cosmic-session[1509]: Geolocation service in use
Aug 06 09:29:34 gavin-laptop-nixos-1 cosmic-session[1509]: [2025-08-06T13:29:34Z WARN  wgpu_hal::gles::adapter] Detected skylake derivative running on mesa i915. Clears to srgb textures will use manual shader clears.
Aug 06 09:29:34 gavin-laptop-nixos-1 cosmic-session[1509]: [2025-08-06T13:29:34Z WARN  wgpu_hal::gles::egl] Re-initializing Gles context due to Wayland window
Aug 06 09:29:34 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:29:34 gavin-laptop-nixos-1 cosmic-session[1509]: [2025-08-06T13:29:34Z WARN  wgpu_hal::gles::adapter] Detected skylake derivative running on mesa i915. Clears to srgb textures will use manual shader clears.
Aug 06 09:29:34 gavin-laptop-nixos-1 cosmic-session[1509]: [2025-08-06T13:29:34Z WARN  wgpu_hal::gles::egl] Re-initializing Gles context due to Wayland window
Aug 06 09:29:34 gavin-laptop-nixos-1 .cosmic-panel-wrapped[1578]: com.system76.CosmicAppletStatusArea: Acquired bus name: org.kde.StatusNotifierWatcher
Aug 06 09:29:35 gavin-laptop-nixos-1 .cosmic-panel-wrapped[1578]: com.system76.CosmicAppletBluetooth: bluetooth request error: Bluetooth operation in progress: br-connection-busy
Aug 06 09:29:35 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:29:37 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:29:41 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:29:44 gavin-laptop-nixos-1 .cosmic-panel-wrapped[1578]: com.system76.CosmicAppletBluetooth: bluetooth request error: Bluetooth operation in progress: br-connection-busy
Aug 06 09:29:44 gavin-laptop-nixos-1 .cosmic-panel-wrapped[1578]: com.system76.CosmicAppletBluetooth: bluetooth request error: Bluetooth operation in progress: br-connection-busy
Aug 06 09:29:44 gavin-laptop-nixos-1 .cosmic-panel-wrapped[1578]: com.system76.CosmicAppletBluetooth: bluetooth request error: Bluetooth operation in progress: In Progress
Aug 06 09:29:44 gavin-laptop-nixos-1 .cosmic-panel-wrapped[1578]: com.system76.CosmicAppletBluetooth: bluetooth request error: Bluetooth operation in progress: In Progress
Aug 06 09:29:49 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:29:54 gavin-laptop-nixos-1 .cosmic-panel-wrapped[1578]: com.system76.CosmicAppletBluetooth: bluetooth request error: Bluetooth operation failed: br-connection-page-timeout
Aug 06 09:30:06 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:30:24 gavin-laptop-nixos-1 .cosmic-panel-wrapped[1578]: com.system76.CosmicAppletBluetooth: bluetooth request error: Bluetooth operation failed: le-connection-abort-by-local
Aug 06 09:30:24 gavin-laptop-nixos-1 .cosmic-panel-wrapped[1578]: com.system76.CosmicAppletBluetooth: bluetooth request error: Bluetooth operation failed: le-connection-abort-by-local
Aug 06 09:30:24 gavin-laptop-nixos-1 .cosmic-panel-wrapped[1578]: com.system76.CosmicAppletBluetooth: bluetooth request error: Bluetooth operation failed: le-connection-abort-by-local
Aug 06 09:30:38 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:31:44 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
Aug 06 09:32:48 gavin-laptop-nixos-1 .cosmic-comp-wrapped[1523]: Client bug: Unable to re-configure repositioned popup.
Aug 06 09:32:51 gavin-laptop-nixos-1 .cosmic-comp-wrapped[1523]: Failed to handle X11 event
Aug 06 09:32:51 gavin-laptop-nixos-1 .cosmic-comp-wrapped[1523]: Client bug: Unable to re-configure repositioned popup.
Aug 06 09:32:52 gavin-laptop-nixos-1 .cosmic-comp-wrapped[1523]: Client bug: Unable to re-configure repositioned popup.
Aug 06 09:32:52 gavin-laptop-nixos-1 .cosmic-comp-wrapped[1523]: Client bug: Unable to re-configure repositioned popup.
Aug 06 09:33:40 gavin-laptop-nixos-1 .cosmic-comp-wrapped[1523]: Client bug: Unable to re-configure repositioned popup.
Aug 06 09:33:40 gavin-laptop-nixos-1 .cosmic-comp-wrapped[1523]: Client bug: Unable to re-configure repositioned popup.
Aug 06 09:33:40 gavin-laptop-nixos-1 .cosmic-comp-wrapped[1523]: Client bug: Unable to re-configure repositioned popup.
Aug 06 09:33:55 gavin-laptop-nixos-1 cosmic-session[1509]: No such file or directory (os error 2)
```

(This is everything seemingly working normally)
