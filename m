From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twinejs: init at 2.11.1
Date: Wed, 08 Apr 2026 23:47:00 +0000
Message-ID: <507480.c4210461735@nixpkgs.nixlore.dev>
In-Reply-To: <507480@nixpkgs.nixlore.dev>
References: <507480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507480#issuecomment-4210461735
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you test this PR on your desktop environment?

Looks like it errors deleting a story.. I'm on KDE Plasma.

```
Backing up story library to /home/keenan/Documents/Twine/Backups
Backed up story library to /home/keenan/Documents/Twine/Backups/2026-4-8 18-44-52-731
[557159:0408/184452.811595:ERROR:ui/ozone/platform/wayland/host/wayland_wp_color_manager.cc:277] Unable to set image transfer function.
[557159:0408/184452.811604:ERROR:ui/ozone/platform/wayland/host/wayland_wp_color_manager.cc:195] Failed to populate image description for color space {primaries:BT709, transfer:SRGB, matrix:RGB, range:FULL}
Could not load story formats, returning empty array: Error: ENOENT: no such file or directory, open '/home/keenan/.config/Twine/story-formats.json'
Error while loading user CSS, skipping: ENOENT: no such file or directory, open '/home/keenan/Documents/Twine/user.css'
Could not load prefs, returning empty object: Error: ENOENT: no such file or directory, open '/home/keenan/.config/Twine/prefs.json'
[557159:0408/184452.873618:ERROR:ui/ozone/platform/wayland/host/wayland_wp_color_manager.cc:277] Unable to set image transfer function.
[557159:0408/184452.873627:ERROR:ui/ozone/platform/wayland/host/wayland_wp_color_manager.cc:195] Failed to populate image description for color space {primaries:BT709, transfer:SRGB, matrix:RGB, range:FULL}
[557159:0408/184452.873634:ERROR:ui/ozone/platform/wayland/host/wayland_wp_color_management_surface.cc:64] Failed to get image description for color space.
Saving /home/keenan/Documents/Twine/Stories/Untitled Story.html
Successfully saved /home/keenan/Documents/Twine/Stories/Untitled Story.html
Saving /home/keenan/Documents/Twine/Stories/Untitled Story.html
Successfully saved /home/keenan/Documents/Twine/Stories/Untitled Story.html
Trashing /home/keenan/Documents/Twine/Stories/Untitled Story.html
LaunchProcess: failed to execvp:
gio
Error while deleting story: Error: Failed to move item to trash                                                                                                                                                                         (node:557159) UnhandledPromiseRejectionWarning: Error: Failed to move item to trash
(node:557159) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)
```
