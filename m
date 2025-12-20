From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.12.2-unstable-2025-09-23 -> 0.13.2-unstable-2025-12-19
Date: Sat, 20 Dec 2025 00:18:57 +0000
Message-ID: <472514.c3677068039@nixpkgs.nixlore.dev>
In-Reply-To: <472514@nixpkgs.nixlore.dev>
References: <472514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472514#issuecomment-3677068039
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SUPERCILEX When I run ``/nix/store/539am6kpchpkx147x32vbvjnmanq4if5-ringboard-0.13.2-unstable-2025-12-19/bin/ringboard-egui`` from the terminal and select a paste or kill it with my window-manager, the terminal command doesn't terminate.
Is that normal?
Maybe I shouldn't directly run the egui binary, and only call it via the .desktop file?
When I add the ``toggle`` argument, it **does** terminate, so I guess that's how it's supposed to be used, right?

In case it helps, here is the content of ``ringboard-egui.desktop``:
```
#!/usr/bin/env xdg-open
[Desktop Entry]
Version=1.0
Terminal=false
Type=Application
Name=Ringboard
GenericName=Clipboard Manager
Comment=A fast, efficient, and composable clipboard manager for Linux.
Exec=/nix/store/539am6kpchpkx147x32vbvjnmanq4if5-ringboard-0.13.2-unstable-2025-12-19/bin/ringboard-egui toggle
Icon=/nix/store/539am6kpchpkx147x32vbvjnmanq4if5-ringboard-0.13.2-unstable-2025-12-19/share/icons/hicolor/1024x1024/ringboard.jpeg
StartupWMClass=ringboard-egui
```
