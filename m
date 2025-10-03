From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GIMP crashed with a fatal error: fatal error: Segmentation fault
Date: Fri, 03 Oct 2025 11:57:35 +0000
Message-ID: <448216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448216
X-GitHub-Login: ghost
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
using babl version 0.1.114 (compiled against version 0.1.114)
using GEGL version 0.4.62 (compiled against version 0.4.62)
using GLib version 2.84.4 (compiled against version 2.84.4)
using GdkPixbuf version 2.42.12 (compiled against version 2.42.12)
using GTK+ version 3.24.49 (compiled against version 3.24.49)
using Pango version 1.56.3 (compiled against version 1.56.3)
using Fontconfig version 2.16.2 (compiled against version 2.16.2)
using Cairo version 1.18.4 (compiled against version 1.18.4)
using gexiv2 version 0.14.6 (compiled against version 0.14.6)
using exiv2 version 0.28.7

```
> fatal error: Segmentation fault

Stack trace:
```
/nix/store/8dn88c3gkass1xkp90a1vjckai5c61wj-gimp-3.0.4/lib/libgimpbase-3.0.so.0(gimp_stack_trace_print+0x501) [0x7f581cb9f451]
/etc/profiles/per-user/rynx/bin/gimp-3.0() [0x69fcec]
/etc/profiles/per-user/rynx/bin/gimp-3.0() [0x6a0388]
/etc/profiles/per-user/rynx/bin/gimp-3.0() [0x6a3441]
/nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libc.so.6(+0x419c0) [0x7f581ae419c0]
/etc/profiles/per-user/rynx/bin/gimp-3.0(gimp_viewable_get_children+0x1f) [0x5305cf]
/etc/profiles/per-user/rynx/bin/gimp-3.0() [0x7a88dd]
/etc/profiles/per-user/rynx/bin/gimp-3.0() [0x7a8abc]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_closure_invoke+0x16a) [0x7f581caae48a]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(+0x2d4fb) [0x7f581cac34fb]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(+0x2f03a) [0x7f581cac503a]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7f581cacae6d]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7f581cacaf3f]
/etc/profiles/per-user/rynx/bin/gimp-3.0() [0x55fc84]
/etc/profiles/per-user/rynx/bin/gimp-3.0(gimp_drawable_filter_abort+0x78) [0x5635c8]
/etc/profiles/per-user/rynx/bin/gimp-3.0() [0x7019b4]
/etc/profiles/per-user/rynx/bin/gimp-3.0(gimp_tool_control+0x116) [0x735396]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_cclosure_marshal_VOID__BOOLEANv+0x59) [0x7f581cab0b19]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(+0x186a2) [0x7f581caae6a2]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(+0x2f1d2) [0x7f581cac51d2]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7f581cacae6d]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7f581cacaf3f]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_closure_invoke+0x16a) [0x7f581caae48a]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(+0x2d4fb) [0x7f581cac34fb]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(+0x2f03a) [0x7f581cac503a]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7f581cacae6d]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7f581cacaf3f]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(+0x186a2) [0x7f581caae6a2]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(+0x2f1d2) [0x7f581cac51d2]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7f581cacae6d]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7f581cacaf3f]
/nix/store/lw4v9xvxyqrabifarmvj36prncj0c947-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x335929) [0x7f581b735929]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(+0x186a2) [0x7f581caae6a2]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(+0x2f1d2) [0x7f581cac51d2]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7f581cacae6d]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7f581cacaf3f]
/nix/store/lw4v9xvxyqrabifarmvj36prncj0c947-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x333a29) [0x7f581b733a29]
/nix/store/lw4v9xvxyqrabifarmvj36prncj0c947-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x2ebf68) [0x7f581b6ebf68]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(+0x186a2) [0x7f581caae6a2]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(+0x2f1d2) [0x7f581cac51d2]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7f581cacae6d]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7f581cacaf3f]
/nix/store/lw4v9xvxyqrabifarmvj36prncj0c947-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x41a1d3) [0x7f581b81a1d3]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_cclosure_marshal_VOID__BOXEDv+0xa1) [0x7f581cab1a11]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(+0x186a2) [0x7f581caae6a2]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(+0x2f1d2) [0x7f581cac51d2]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7f581cacae6d]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7f581cacaf3f]
/nix/store/lw4v9xvxyqrabifarmvj36prncj0c947-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x416e70) [0x7f581b816e70]
/nix/store/lw4v9xvxyqrabifarmvj36prncj0c947-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x418633) [0x7f581b818633]
/nix/store/lw4v9xvxyqrabifarmvj36prncj0c947-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x41bcd2) [0x7f581b81bcd2]
/nix/store/lw4v9xvxyqrabifarmvj36prncj0c947-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_event_controller_handle_event+0x73) [0x7f581b7dd153]
/nix/store/lw4v9xvxyqrabifarmvj36prncj0c947-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5cc5c0) [0x7f581b9cc5c0]
/nix/store/lw4v9xvxyqrabifarmvj36prncj0c947-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x2e5225) [0x7f581b6e5225]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(+0x186a2) [0x7f581caae6a2]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(+0x2e32e) [0x7f581cac432e]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7f581cacae6d]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7f581cacaf3f]
/nix/store/lw4v9xvxyqrabifarmvj36prncj0c947-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5ce1cc) [0x7f581b9ce1cc]
/nix/store/lw4v9xvxyqrabifarmvj36prncj0c947-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x468e30) [0x7f581b868e30]
/nix/store/lw4v9xvxyqrabifarmvj36prncj0c947-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_main_do_event+0x736) [0x7f581b86ad06]
/nix/store/lw4v9xvxyqrabifarmvj36prncj0c947-gtk+3-3.24.49/lib/libgdk-3.so.0(+0x43f0d) [0x7f581b32ef0d]
/nix/store/lw4v9xvxyqrabifarmvj36prncj0c947-gtk+3-3.24.49/lib/libgdk-3.so.0(+0x7da0a) [0x7f581b368a0a]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libglib-2.0.so.0(+0x62f2d) [0x7f581c5b6f2d]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libglib-2.0.so.0(+0x65278) [0x7f581c5b9278]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libglib-2.0.so.0(g_main_context_iteration+0x2f) [0x7f581c5b9b0f]
/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgio-2.0.so.0(g_application_run+0x1f5) [0x7f581c2fccd5]
/etc/profiles/per-user/rynx/bin/gimp-3.0(app_run+0x196) [0x69f7f6]
/etc/profiles/per-user/rynx/bin/gimp-3.0(main+0x38f) [0x4bde7f]
/nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libc.so.6(+0x2a4d8) [0x7f581ae2a4d8]
/nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libc.so.6(__libc_start_main+0x8b) [0x7f581ae2a59b]
/etc/profiles/per-user/rynx/bin/gimp-3.0(_start+0x25) [0x4bdfe5]

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448216
