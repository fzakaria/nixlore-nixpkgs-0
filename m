From: "vanteutema" <vanteutema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GIMP crashed - fatal error - Segmentation fault
Date: Mon, 12 Oct 2026 15:53:35 +0000
Message-ID: <573257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573257
X-GitHub-Login: vanteutema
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
using GdkPixbuf version 2.44.6 (compiled against version 2.44.6)
using GTK+ version 3.24.51 (compiled against version 3.24.51)
using Pango version 1.57.0 (compiled against version 1.57.0)
using Fontconfig version 2.17.1 (compiled against version 2.17.1)
using Cairo version 1.18.4 (compiled against version 1.18.4)
using gexiv2 version 0.14.6 (compiled against version 0.14.6)
using exiv2 version 0.28.8

```
> fatal error: Segmentation fault

Stack trace:
```
/nix/store/1y95fw9qlx5ygbqcfw46l3cz8wds946d-gimp-3.0.4/lib/libgimpbase-3.0.so.0(gimp_stack_trace_print+0x4e2) [0x77665073a432]
gimp(+0x2e2dcc) [0x5890db34bdcc]
gimp(+0x2e3468) [0x5890db34c468]
gimp(+0x2e6521) [0x5890db34f521]
/nix/store/7nbi22pcc92y2fqbkyp7h3srvvklmckb-glibc-2.40-224/lib/libc.so.6(+0x419c0) [0x77664ea419c0]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(g_type_check_instance_is_a+0x44) [0x77665028d184]
gimp(gimp_viewable_get_children+0x2d) [0x5890db1dc61d]
gimp(+0x3eba1d) [0x5890db454a1d]
gimp(+0x3ebbfc) [0x5890db454bfc]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(g_closure_invoke+0x19e) [0x77665026649e]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(+0x2de1b) [0x77665027be1b]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(+0x2f95a) [0x77665027d95a]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7766502837ed]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7766502838bf]
gimp(gimp_drawable_filter_apply+0x1b5) [0x5890db20f065]
gimp(+0x3417ae) [0x5890db3aa7ae]
gimp(+0x343919) [0x5890db3ac919]
gimp(+0x35aab9) [0x5890db3c3ab9]
gimp(gimp_tool_initialize+0x90) [0x5890db3e18e0]
gimp(tool_manager_initialize_active+0x7c) [0x5890db3f31bc]
gimp(+0x488826) [0x5890db4f1826]
gimp(gimp_procedure_execute_async+0x1b0) [0x5890db2f4060]
gimp(procedure_commands_run_procedure_async+0x18c) [0x5890db50520c]
gimp(filters_run_procedure+0x8c) [0x5890db4f0cdc]
gimp(filters_apply_interactive_cmd_callback+0xf6) [0x5890db4f1306]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(g_closure_invoke+0x19e) [0x77665026649e]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(+0x2de1b) [0x77665027be1b]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(+0x2f95a) [0x77665027d95a]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7766502837ed]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7766502838bf]
gimp(gimp_action_emit_activate+0x55) [0x5890db4131b5]
gimp(+0x415ec0) [0x5890db47eec0]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(g_closure_invoke+0x19e) [0x77665026649e]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(+0x2de1b) [0x77665027be1b]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(+0x2f95a) [0x77665027d95a]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7766502837ed]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7766502838bf]
/nix/store/zfh3mslw4apgxv2i8chz0sq7qynais5n-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_widget_activate+0x7c) [0x77664f51286c]
/nix/store/zfh3mslw4apgxv2i8chz0sq7qynais5n-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_menu_shell_activate_item+0xf6) [0x77664f3c1316]
/nix/store/zfh3mslw4apgxv2i8chz0sq7qynais5n-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x3c167a) [0x77664f3c167a]
/nix/store/zfh3mslw4apgxv2i8chz0sq7qynais5n-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x226225) [0x77664f226225]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(+0x18731) [0x776650266731]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(+0x2ec4e) [0x77665027cc4e]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x3d) [0x7766502837ed]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7766502838bf]
/nix/store/zfh3mslw4apgxv2i8chz0sq7qynais5n-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x50f90c) [0x77664f50f90c]
/nix/store/zfh3mslw4apgxv2i8chz0sq7qynais5n-gtk+3-3.24.51/lib/libgtk-3.so.0(+0x3aa530) [0x77664f3aa530]
/nix/store/zfh3mslw4apgxv2i8chz0sq7qynais5n-gtk+3-3.24.51/lib/libgtk-3.so.0(gtk_main_do_event+0x736) [0x77664f3ac406]
/nix/store/zfh3mslw4apgxv2i8chz0sq7qynais5n-gtk+3-3.24.51/lib/libgdk-3.so.0(+0x43f6d) [0x77664f7c2f6d]
/nix/store/zfh3mslw4apgxv2i8chz0sq7qynais5n-gtk+3-3.24.51/lib/libgdk-3.so.0(+0xa541a) [0x77664f82441a]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libglib-2.0.so.0(+0x62a2d) [0x77665014fa2d]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libglib-2.0.so.0(+0x65eb8) [0x776650152eb8]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libglib-2.0.so.0(g_main_context_iteration+0x2f) [0x77665015374f]
/nix/store/bz34hjmhv4fvqxk6wkyxj1hc8mpwgy3w-glib-2.86.3/lib/libgio-2.0.so.0(g_application_run+0x1f5) [0x77664fcfeda5]
gimp(app_run+0x196) [0x5890db34b8d6]
gimp(main+0x38f) [0x5890db169e7f]
/nix/store/7nbi22pcc92y2fqbkyp7h3srvvklmckb-glibc-2.40-224/lib/libc.so.6(+0x2a4d8) [0x77664ea2a4d8]
/nix/store/7nbi22pcc92y2fqbkyp7h3srvvklmckb-glibc-2.40-224/lib/libc.so.6(__libc_start_main+0x8b) [0x77664ea2a59b]
gimp(_start+0x25) [0x5890db169fe5]

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573257
