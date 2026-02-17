From: "MegaStellar" <MegaStellar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Got this when trying to change the icon theme to "Legacy" (I used the UI) - Not sure if it helps
Date: Tue, 17 Feb 2026 18:42:46 +0000
Message-ID: <491465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491465
X-GitHub-Login: MegaStellar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
GNU Image Manipulation Program version 3.0.4
git-describe: GIMP_3_0_4
Build: unknown rev 0 for linux
# C compiler #
gcc-14.3.0
# Libraries #
using babl version 0.1.116 (compiled against version 0.1.116)
using GEGL version 0.4.64 (compiled against version 0.4.64)
using GLib version 2.86.3 (compiled against version 2.86.3)
using GdkPixbuf version 2.44.4 (compiled against version 2.44.4)
using GTK+ version 3.24.51 (compiled against version 3.24.51)
using Pango version 1.57.0 (compiled against version 1.57.0)
using Fontconfig version 2.17.1 (compiled against version 2.17.1)
using Cairo version 1.18.4 (compiled against version 1.18.4)
using gexiv2 version 0.14.6 (compiled against version 0.14.6)
using exiv2 version 0.28.7

```
> fatal error: Aborted

Stack trace:
```
/nix/store/fgnv8n7gkd12bw4zrb48gr7dd1ynbc5p-gimp-3.0.4/lib/libgimpbase-3.0.so.0(gimp_stack_trace_print+0x4e2) [0x7f6f264a0432]
/run/current-system/sw/bin/gimp-3.0(+0x2e2dcc) [0x55fd96ce4dcc]
/run/current-system/sw/bin/gimp-3.0(+0x2e3468) [0x55fd96ce5468]
/run/current-system/sw/bin/gimp-3.0(+0x2e6521) [0x55fd96ce8521]
/nix/store/vr7ds8vwbl2fz7pr221d5y0f8n9a5wda-glibc-2.40-218/lib/libc.so.6(+0x419c0) [0x7f6f248419c0]
/nix/store/vr7ds8vwbl2fz7pr221d5y0f8n9a5wda-glibc-2.40-218/lib/libc.so.6(+0x9caac) [0x7f6f2489caac]
/nix/store/vr7ds8vwbl2fz7pr221d5y0f8n9a5wda-glibc-2.40-218/lib/libc.so.6(gsignal+0x1e) [0x7f6f2484190e]
/nix/store/vr7ds8vwbl2fz7pr221d5y0f8n9a5wda-glibc-2.40-218/lib/libc.so.6(abort+0xdf) [0x7f6f24828942]
/nix/store/wy4c9khmxwp1vd2p6nbf1lpg0rpnk61v-glib-2.86.3/lib/libglib-2.0.so.0(+0x24102) [0x7f6f25e5e102]
/nix/store/wy4c9khmxwp1vd2p6nbf1lpg0rpnk61v-glib-2.86.3/lib/libglib-2.0.so.0(g_assertion_message_error+0xaf) [0x7f6f25ed19bf]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x36bb59) [0x7f6f2516bb59]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x36c0b8) [0x7f6f2516c0b8]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x36c3ee) [0x7f6f2516c3ee]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x38184b) [0x7f6f2518184b]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x7f6f250c1252]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x7f6f250c665e]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x382027) [0x7f6f25182027]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x7f6f25253d66]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7f6f25254852]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x454fb0) [0x7f6f25254fb0]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x7f6f250c1252]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x7f6f250c665e]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x275af7) [0x7f6f25075af7]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x7f6f25253d66]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7f6f25254852]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x26728d) [0x7f6f2506728d]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x7f6f250c1252]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x7f6f250c665e]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x266677) [0x7f6f25066677]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x7f6f25253d66]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7f6f25254852]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x26728d) [0x7f6f2506728d]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x7f6f250c1252]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x7f6f250c665e]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x266677) [0x7f6f25066677]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x7f6f25253d66]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7f6f25254852]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x261481) [0x7f6f25061481]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x7f6f25253d66]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7f6f25254852]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x454fb0) [0x7f6f25254fb0]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x3d1179) [0x7f6f251d1179]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x7f6f250c1252]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x7f6f250c665e]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x26a0f3) [0x7f6f2506a0f3]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x7f6f250c665e]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x3d0f97) [0x7f6f251d0f97]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x7f6f25253d66]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7f6f25254852]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x26728d) [0x7f6f2506728d]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x7f6f250c1252]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x7f6f250c665e]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x266677) [0x7f6f25066677]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x7f6f25253d66]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7f6f25254852]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x26728d) [0x7f6f2506728d]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x7f6f250c1252]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x7f6f250c665e]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x266677) [0x7f6f25066677]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x7f6f25253d66]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7f6f25254852]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x26728d) [0x7f6f2506728d]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x7f6f250c1252]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x7f6f250c665e]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x266677) [0x7f6f25066677]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x7f6f25253d66]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7f6f25254852]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x26728d) [0x7f6f2506728d]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x7f6f250c1252]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x7f6f250c665e]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x266677) [0x7f6f25066677]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x7f6f25253d66]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7f6f25254852]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x26728d) [0x7f6f2506728d]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x7f6f250c1252]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x7f6f250c665e]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x266677) [0x7f6f25066677]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x7f6f25253d66]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7f6f25254852]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x454fb0) [0x7f6f25254fb0]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x3e35e0) [0x7f6f251e35e0]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x7f6f250c1252]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x7f6f250c665e]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x3e22c7) [0x7f6f251e22c7]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x7f6f25253d66]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7f6f25254852]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x26728d) [0x7f6f2506728d]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x7f6f250c1252]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x7f6f250c665e]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x266677) [0x7f6f25066677]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x7f6f25253d66]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7f6f25254852]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x26728d) [0x7f6f2506728d]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x7f6f250c1252]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x7f6f250c665e]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x266677) [0x7f6f25066677]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x7f6f25253d66]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7f6f25254852]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x52a330) [0x7f6f2532a330]
/nix/store/xlr3rn698ch27hzi38qarwfsxkd81865-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x259092) [0x7f6f25059092]

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491465
