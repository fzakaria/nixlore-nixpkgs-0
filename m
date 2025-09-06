From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joplin-desktop: wrong scaling on KDE Plasma when NIXOS_OZONE_WL is set
Date: Sat, 06 Sep 2025 16:38:26 +0000
Message-ID: <440567.c3262578748@nixpkgs.nixlore.dev>
In-Reply-To: <440567@nixpkgs.nixlore.dev>
References: <440567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440567#issuecomment-3262578748
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the log from the console.
```
tb% joplin-desktop --log-level debug   
Sentry: Initialized with autoUploadCrashDumps: false
(node:7616) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
(Use `joplin-desktop --trace-deprecation ...` to show where the warning was created)
[7616:0907/003242.400430:ERROR:base/nix/mime_util_xdg.cc:137] Invalid mime.cache file does not contain null prior to ALIAS_LIST_OFFSET=44

(joplin-desktop:7616): GLib-GIO-CRITICAL **: 00:32:42.836: g_settings_schema_source_lookup: assertion 'source != NULL' failed
[7616:0907/003244.753224:ERROR:ui/events/platform/wayland/wayland_event_watcher.cc:47] libwayland: warning: queue 0x5040757c340 destroyed while proxies still attached:

[7616:0907/003244.753305:ERROR:ui/events/platform/wayland/wayland_event_watcher.cc:47] libwayland:   wl_shm_pool#47 still attached
```
The application log `joplin-desktop --log-level debug` at `~/.config/joplin-desktop/log.txt`, which is not helpful.

[log.txt](https://github.com/user-attachments/files/22193825/log.txt)
