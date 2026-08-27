From: "lancelot821" <lancelot821@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Crashed for GNU Image Manipulation Program
Date: Thu, 27 Aug 2026 09:04:06 +0000
Message-ID: <556976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556976
X-GitHub-Login: lancelot821
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was in the process of changing the default icons to the traditional icons when the program crashed.
Best regard...
```
GNU Image Manipulation Program version 3.0.8
git-describe: GIMP_3_0_8
Build: unknown rev 0 for linux
# C compiler #
gcc-15.2.0
# Libraries #
using babl version 0.1.124 (compiled against version 0.1.124)
using GEGL version 0.4.68 (compiled against version 0.4.68)
using GLib version 2.88.1 (compiled against version 2.88.1)
using GdkPixbuf version 2.44.6 (compiled against version 2.44.6)
using GTK+ version 3.24.52 (compiled against version 3.24.52)
using Pango version 1.57.1 (compiled against version 1.57.1)
using Fontconfig version 2.17.1 (compiled against version 2.17.1)
using Cairo version 1.18.4 (compiled against version 1.18.4)
using gexiv2 version 0.14.6 (compiled against version 0.14.6)
using exiv2 version 0.28.8

```
> fatal error: Abandon

Stack trace:
```
/nix/store/dbi5vd8phcrpim2b2am1f7zw7xakxdg2-gimp-3.0.8/lib/libgimpbase-3.0.so.0(gimp_stack_trace_print+0x4d6) [0x72fcfd9193b6]
/run/current-system/sw/bin/gimp-3.0(+0x2e659c) [0x64828f47659c]
/run/current-system/sw/bin/gimp-3.0(+0x2e6c28) [0x64828f476c28]
/run/current-system/sw/bin/gimp-3.0(+0x2e9fa1) [0x64828f479fa1]
/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libc.so.6(+0x42790) [0x72fcfba42790]
/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libc.so.6(+0x9fdcc) [0x72fcfba9fdcc]
/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libc.so.6(gsignal+0x1e) [0x72fcfba4265e]
/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libc.so.6(abort+0x26) [0x72fcfba29350]
/nix/store/q4pf5c7z7yx8n37272r58hcjdf58ix3j-glib-2.88.1/lib/libglib-2.0.so.0(+0x240f8) [0x72fcfd2c60f8]
/nix/store/q4pf5c7z7yx8n37272r58hcjdf58ix3j-glib-2.88.1/lib/libglib-2.0.so.0(g_assertion_message_error+0xae) [0x72fcfd33ac8e]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1e8e59) [0x72fcfc3e8e59]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1e9398) [0x72fcfc3e9398]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1e966a) [0x72fcfc3e966a]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1fed7b) [0x72fcfc3fed7b]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x72fcfc340822]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x72fcfc3458e4]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1ff5a7) [0x72fcfc3ff5a7]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x72fcfc4d181e]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x72fcfc4d2302]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d2a70) [0x72fcfc4d2a70]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x72fcfc340822]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x72fcfc3458e4]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xf46e7) [0x72fcfc2f46e7]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x72fcfc4d181e]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x72fcfc4d2302]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe5e3d) [0x72fcfc2e5e3d]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x72fcfc340822]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x72fcfc3458e4]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe51c7) [0x72fcfc2e51c7]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x72fcfc4d181e]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x72fcfc4d2302]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe5e3d) [0x72fcfc2e5e3d]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x72fcfc340822]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x72fcfc3458e4]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe51c7) [0x72fcfc2e51c7]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x72fcfc4d181e]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x72fcfc4d2302]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xdfff0) [0x72fcfc2dfff0]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x72fcfc4d181e]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x72fcfc4d2302]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d2a70) [0x72fcfc4d2a70]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x24eaa9) [0x72fcfc44eaa9]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x72fcfc340822]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x72fcfc3458e4]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe8ca3) [0x72fcfc2e8ca3]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x72fcfc3458e4]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x24e8c7) [0x72fcfc44e8c7]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x72fcfc4d181e]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x72fcfc4d2302]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe5e3d) [0x72fcfc2e5e3d]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x72fcfc340822]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x72fcfc3458e4]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe51c7) [0x72fcfc2e51c7]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x72fcfc4d181e]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x72fcfc4d2302]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe5e3d) [0x72fcfc2e5e3d]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x72fcfc340822]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x72fcfc3458e4]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe51c7) [0x72fcfc2e51c7]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x72fcfc4d181e]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x72fcfc4d2302]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe5e3d) [0x72fcfc2e5e3d]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x72fcfc340822]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x72fcfc3458e4]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe51c7) [0x72fcfc2e51c7]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x72fcfc4d181e]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x72fcfc4d2302]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe5e3d) [0x72fcfc2e5e3d]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x72fcfc340822]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x72fcfc3458e4]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe51c7) [0x72fcfc2e51c7]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x72fcfc4d181e]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x72fcfc4d2302]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe5e3d) [0x72fcfc2e5e3d]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x72fcfc340822]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x72fcfc3458e4]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe51c7) [0x72fcfc2e51c7]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x72fcfc4d181e]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x72fcfc4d2302]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d2a70) [0x72fcfc4d2a70]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2611f0) [0x72fcfc4611f0]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x72fcfc340822]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x72fcfc3458e4]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x25fe87) [0x72fcfc45fe87]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x72fcfc4d181e]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x72fcfc4d2302]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe5e3d) [0x72fcfc2e5e3d]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x72fcfc340822]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x72fcfc3458e4]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe51c7) [0x72fcfc2e51c7]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x72fcfc4d181e]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x72fcfc4d2302]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe5e3d) [0x72fcfc2e5e3d]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x72fcfc340822]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x72fcfc3458e4]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe51c7) [0x72fcfc2e51c7]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x72fcfc4d181e]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x72fcfc4d2302]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x3a90a0) [0x72fcfc5a90a0]
/nix/store/r3zfzi2zb89r6ag7m3vrmgby6ym1zjsg-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xd7b82) [0x72fcfc2d7b82]

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/556976
