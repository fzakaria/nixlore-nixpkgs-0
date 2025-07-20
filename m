From: "hashcube-dev" <hashcube-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "GIMP crashed with a fatal error: fatal error: Segmentation fault" when trying to pick a text outline color
Date: Sun, 20 Jul 2025 00:44:53 +0000
Message-ID: <426793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426793
X-GitHub-Login: hashcube-dev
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
using GLib version 2.84.2 (compiled against version 2.84.2)
using GdkPixbuf version 2.42.12 (compiled against version 2.42.12)
using GTK+ version 3.24.49 (compiled against version 3.24.49)
using Pango version 1.56.3 (compiled against version 1.56.3)
using Fontconfig version 2.16.2 (compiled against version 2.16.2)
using Cairo version 1.18.2 (compiled against version 1.18.2)
using gexiv2 version 0.14.5 (compiled against version 0.14.5)
using exiv2 version 0.28.5

```
> fatal error: Segmentation fault

Stack trace:
```
/nix/store/rj7aydscw8hzcc8f1h26pf83ighyi8np-gimp-3.0.4/lib/libgimpbase-3.0.so.0(gimp_stack_trace_print+0x501) [0x7fa3dedc4451]
gimp() [0x69fcec]
gimp() [0x6a0388]
gimp() [0x6a3441]
/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libc.so.6(+0x419c0) [0x7fa3dd0419c0]
/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libc.so.6(__libc_free+0x71) [0x7fa3dd0ac861]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libglib-2.0.so.0(g_free+0x11) [0x7fa3de7c0a31]
gimp() [0x77940d]
/nix/store/rj7aydscw8hzcc8f1h26pf83ighyi8np-gimp-3.0.4/lib/libgimpwidgets-3.0.so.0(+0x300ab) [0x7fa3dea300ab]
/nix/store/rj7aydscw8hzcc8f1h26pf83ighyi8np-gimp-3.0.4/lib/libgimpwidgets-3.0.so.0(gimp_color_selection_set_config+0x66) [0x7fa3dea36c26]
gimp(gimp_color_dialog_new+0x32e) [0x7f4d1e]
gimp() [0x778998]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(+0x186a2) [0x7fa3decd36a2]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(+0x2f1d2) [0x7fa3decea1d2]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7fa3decefe6d]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7fa3deceff3f]
/nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x335929) [0x7fa3dd935929]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(+0x186a2) [0x7fa3decd36a2]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(+0x2f1d2) [0x7fa3decea1d2]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7fa3decefe6d]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7fa3deceff3f]
/nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x333a29) [0x7fa3dd933a29]
/nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x2ebf68) [0x7fa3dd8ebf68]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(+0x186a2) [0x7fa3decd36a2]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(+0x2f1d2) [0x7fa3decea1d2]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7fa3decefe6d]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7fa3deceff3f]
/nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x41a1d3) [0x7fa3dda1a1d3]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(g_cclosure_marshal_VOID__BOXEDv+0xa1) [0x7fa3decd6a11]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(+0x186a2) [0x7fa3decd36a2]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(+0x2f1d2) [0x7fa3decea1d2]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7fa3decefe6d]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7fa3deceff3f]
/nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x416e70) [0x7fa3dda16e70]
/nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x418633) [0x7fa3dda18633]
/nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x41bcd2) [0x7fa3dda1bcd2]
/nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_event_controller_handle_event+0x73) [0x7fa3dd9dd153]
/nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5cc5c0) [0x7fa3ddbcc5c0]
/nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x2e5225) [0x7fa3dd8e5225]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(+0x186a2) [0x7fa3decd36a2]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(+0x2e32e) [0x7fa3dece932e]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7fa3decefe6d]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7fa3deceff3f]
/nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5ce1cc) [0x7fa3ddbce1cc]
/nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x468e30) [0x7fa3dda68e30]
/nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_main_do_event+0x736) [0x7fa3dda6ad06]
/nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgdk-3.so.0(+0x43f0d) [0x7fa3dde7cf0d]
/nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgdk-3.so.0(+0x7da0a) [0x7fa3ddeb6a0a]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libglib-2.0.so.0(+0x62f6d) [0x7fa3de7b6f6d]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libglib-2.0.so.0(+0x652b8) [0x7fa3de7b92b8]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libglib-2.0.so.0(g_main_context_iteration+0x2f) [0x7fa3de7b9b4f]
/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgio-2.0.so.0(g_application_run+0x1f5) [0x7fa3de4fcc95]
gimp(app_run+0x196) [0x69f7f6]
gimp(main+0x38f) [0x4bde7f]
/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libc.so.6(+0x2a4d8) [0x7fa3dd02a4d8]
/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libc.so.6(__libc_start_main+0x8b) [0x7fa3dd02a59b]
gimp(_start+0x25) [0x4bdfe5]

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426793
