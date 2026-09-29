From: "eaves-dropper" <eaves-dropper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacity: sets `GDK_BACKEND=x11` by default
Date: Tue, 29 Sep 2026 14:01:37 +0000
Message-ID: <562979.c5891856306@nixpkgs.nixlore.dev>
In-Reply-To: <562979@nixpkgs.nixlore.dev>
References: <562979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562979#issuecomment-5891856306
X-GitHub-Login: eaves-dropper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried making it work with `Xwayland`, but it didn't
```
QGuiApplication::setDesktopFileName: the specified desktop file name ends with .desktop. For compatibility reasons, the .desktop suffix will be removed. Please specify a desktop file name without .desktop suffix
19:29:47.794 | WARN  | main_thread     | Qt              | could not connect to display 
19:29:47.794 | WARN  | main_thread     | Qt              | From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin.
19:29:47.794 | INFO  | main_thread     | Qt              | Could not load the Qt platform plugin "xcb" in "" even though it was found.
19:29:47.794 | ERROR | main_thread     | Qt              | This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb, vkkhrdisplay, wayland-brcm, wayland-egl, wayland, offscreen, minimalegl, minimal, linuxfb, eglfs, vnc.

Error: nu::shell::core_dumped

  × External command core dumped
   ╭─[repl_entry #16:1:1]
 1 │ audacity
   · ────┬───
   ·     ╰── core dumped with SIGABRT (6)
   ╰────
```
compositor: hyprland
installation method: `nix profile add nixpkgs#audacity`
