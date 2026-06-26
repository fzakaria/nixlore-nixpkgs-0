From: "donteiser" <donteiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GIMP crashes reliably on NixOS 25.11 and latest KDE
Date: Fri, 26 Jun 2026 21:00:49 +0000
Message-ID: <535813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535813
X-GitHub-Login: donteiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GIMP crashed with a fatal error:  fatal error: Aborted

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
using GdkPixbuf version 2.44.6 (compiled against version 2.44.6)
using GTK+ version 3.24.51 (compiled against version 3.24.51)
using Pango version 1.57.0 (compiled against version 1.57.0)
using Fontconfig version 2.17.1 (compiled against version 2.17.1)
using Cairo version 1.18.4 (compiled against version 1.18.4)
using gexiv2 version 0.14.6 (compiled against version 0.14.6)
using exiv2 version 0.28.8

```
> fatal error: Aborted

Stack trace:
```
/nix/store/ffl5jrrifvy8kj45mwayf3dpm2z66hfp-gimp-3.0.4/lib/libgimpbase-3.0.so.0(gimp_stack_trace_print+0x4e2) [0x768dd9f98432]
/run/current-system/sw/bin/gimp-3.0(+0x2e2dcc) [0x5a9a9fc6bdcc]
/run/current-system/sw/bin/gimp-3.0(+0x2e3468) [0x5a9a9fc6c468]
/run/current-system/sw/bin/gimp-3.0(+0x2e6521) [0x5a9a9fc6f521]
/nix/store/7nbi22pcc92y2fqbkyp7h3srvvklmckb-glibc-2.40-224/lib/libc.so.6(+0x419c0) [0x768dd82419c0]
/nix/store/7nbi22pcc92y2fqbkyp7h3srvvklmckb-glibc-2.40-224/lib/libc.so.6(+0x9caac) [0x768dd829caac]
/nix/store/7nbi22pcc92y2fqbkyp7h3srvvklmckb-glibc-2.40-224/lib/libc.so.6(gsignal+0x1e) [0x768dd824190e]
/nix/store/7nbi22pcc92y2fqbkyp7h3srvvklmckb-glibc-2.40-224/lib/libc.so.6(abort+0xdf) [0x768dd8228942]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libglib-2.0.so.0(+0x24102) [0x768dd9911102]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libglib-2.0.so.0(g_assertion_message_error+0xaf) [0x768dd99849bf]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x36bb59) [0x768dd8b6bb59]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x36c3ee) [0x768dd8b6c3ee]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x38184b) [0x768dd8b8184b]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x768dd8ac1252]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x768dd8ac665e]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x382027) [0x768dd8b82027]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x768dd8c53d66]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x768dd8c54852]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x26728d) [0x768dd8a6728d]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x768dd8ac1252]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x768dd8ac665e]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x266677) [0x768dd8a66677]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x768dd8c53d66]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x768dd8c54852]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x768dd8c53d66]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x768dd8c54852]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x261481) [0x768dd8a61481]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x42d2d8) [0x768dd8c2d2d8]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x768dd8c53d66]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x768dd8c54852]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x768dd8ac1252]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x768dd8ac665e]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x39e7eb) [0x768dd8b9e7eb]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x453d66) [0x768dd8c53d66]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x768dd8c54852]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x39e492) [0x768dd8b9e492]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x768dd8ac1252]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x768dd8ac665e]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x39e61f) [0x768dd8b9e61f]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c1252) [0x768dd8ac1252]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x2c665e) [0x768dd8ac665e]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x39e75e) [0x768dd8b9e75e]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x4542b2) [0x768dd8c542b2]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_get_preferred_height+0x65) [0x768dd8c53b75]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x50afae) [0x768dd8d0afae]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x50b4fe) [0x768dd8d0b4fe]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(+0x1d5b9) [0x768dd9a6b5b9]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_object_set_valist+0x205) [0x768dd9a70a75]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_object_set+0xb7) [0x768dd9a71777]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_scrolled_window_set_hadjustment+0x161) [0x768dd8c3c481]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(+0x1d730) [0x768dd9a6b730]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(+0x1ff48) [0x768dd9a6df48]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_object_newv+0x25b) [0x768dd9a6f8ab]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x26f557) [0x768dd8a6f557]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x270ced) [0x768dd8a70ced]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x271ca5) [0x768dd8a71ca5]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libglib-2.0.so.0(+0x6a254) [0x768dd9957254]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libglib-2.0.so.0(g_markup_parse_context_parse+0x114d) [0x768dd99585ed]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x272de3) [0x768dd8a72de3]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_builder_extend_with_template+0x1da) [0x768dd8a6d51a]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_init_template+0xdd) [0x768dd8d2416d]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x33409e) [0x768dd8b3409e]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_type_create_instance+0x291) [0x768dd9a8af71]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(+0x1fdc0) [0x768dd9a6ddc0]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_object_newv+0x25b) [0x768dd9a6f8ab]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x26f557) [0x768dd8a6f557]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x270ced) [0x768dd8a70ced]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x271ca5) [0x768dd8a71ca5]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libglib-2.0.so.0(+0x6a254) [0x768dd9957254]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libglib-2.0.so.0(g_markup_parse_context_parse+0x114d) [0x768dd99585ed]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x272de3) [0x768dd8a72de3]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_builder_extend_with_template+0x1da) [0x768dd8a6d51a]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_init_template+0xdd) [0x768dd8d2416d]
/nix/store/r2lxnnf254mmdrk3knn2yg7p1wh7f4yw-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x32a766) [0x768dd8b2a766]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_type_create_instance+0x247) [0x768dd9a8af27]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(+0x1fdc0) [0x768dd9a6ddc0]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_object_new_valist+0x68b) [0x768dd9a700fb]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_object_new+0x9b) [0x768dd9a7047b]
/nix/store/ffl5jrrifvy8kj45mwayf3dpm2z66hfp-gimp-3.0.4/lib/libgimpwidgets-3.0.so.0(gimp_color_profile_chooser_dialog_new+0x2c6) [0x768dd9c30fc6]
/run/current-system/sw/bin/gimp-3.0(+0x4fff6d) [0x5a9a9fe88f6d]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_type_create_instance+0x291) [0x768dd9a8af71]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(+0x1fdc0) [0x768dd9a6ddc0]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_object_new_with_properties+0x24c) [0x768dd9a6f48c]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_object_new+0xc9) [0x768dd9a704a9]
/run/current-system/sw/bin/gimp-3.0(+0x4f53e7) [0x5a9a9fe7e3e7]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(+0x1ff66) [0x768dd9a6df66]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_object_new_valist+0x68b) [0x768dd9a700fb]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_object_new+0x9b) [0x768dd9a7047b]
/run/current-system/sw/bin/gimp-3.0(gimp_display_shell_new+0xd2) [0x5a9a9fe7b972]
/run/current-system/sw/bin/gimp-3.0(gimp_display_new+0x14f) [0x5a9a9fe66d1f]
/run/current-system/sw/bin/gimp-3.0(+0x328db4) [0x5a9a9fcb1db4]
/run/current-system/sw/bin/gimp-3.0(+0x321926) [0x5a9a9fcaa926]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_closure_invoke+0x19e) [0x768dd9a6649e]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(+0x2e17d) [0x768dd9a7c17d]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(+0x2f95a) [0x768dd9a7d95a]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x768dd9a837ed]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x768dd9a838bf]
/run/current-system/sw/bin/gimp-3.0(gimp_restore+0x109) [0x5a9a9fa8bd69]
/run/current-system/sw/bin/gimp-3.0(+0x2e231c) [0x5a9a9fc6b31c]
/nix/store/dkc0qzar8f5yp3yzxv2wg448rf04b101-glib-2.86.3/lib/libgobject-2.0.so.0(g_closure_invoke+0x19e) [0x768dd9a6649e]

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535813
