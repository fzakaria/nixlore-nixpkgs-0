From: "jalseth" <jalseth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gimp: Crashes after splash screen
Date: Sun, 14 Jun 2026 05:32:14 +0000
Message-ID: <531558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531558
X-GitHub-Login: jalseth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After opening GIMP, the splash screen loads and I can see the plugins loading. Then, right before the main GUI loads, it crashes.

### Steps to reproduce

* Install GIMP @ nixpkgs d233902339c02a9c334e7e593de68855ad26c4cb
* Open GIMP


### Expected behaviour

It doesn't crash.

### Screenshots

_No response_

### Relevant log output

```console
Crash log:



GNU Image Manipulation Program version 3.2.4
git-describe: GIMP_3_2_4
Build: unknown rev 0 for linux
# C compiler #
gcc-15.2.0
# Libraries #
using babl version 0.1.126 (compiled against version 0.1.126)
using GEGL version 0.4.70 (compiled against version 0.4.70)
using GLib version 2.88.1 (compiled against version 2.88.1)
using GdkPixbuf version 2.44.6 (compiled against version 2.44.6)
using GTK+ version 3.24.52 (compiled against version 3.24.52)
using Pango version 1.57.1 (compiled against version 1.57.1)
using Fontconfig version 2.17.1 (compiled against version 2.17.1)
using Cairo version 1.18.4 (compiled against version 1.18.4)
using gexiv2 version 0.14.6 (compiled against version 0.14.6)
using exiv2 version 0.28.8


> fatal error: Aborted

Stack trace:

/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/libgimpbase-3.0.so.0(gimp_stack_trace_print+0x4d6) [0x7b0c7c7f1536]
gimp-3.2(+0x2ff75c) [0x56ca9f62375c]
gimp-3.2(+0x2ffde8) [0x56ca9f623de8]
gimp-3.2(+0x302db1) [0x56ca9f626db1]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(+0x42790) [0x7b0c7aa42790]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(+0x9fdcc) [0x7b0c7aa9fdcc]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(gsignal+0x1e) [0x7b0c7aa4265e]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(abort+0x26) [0x7b0c7aa29350]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0(+0x240f8) [0x7b0c7c15a0f8]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0(g_assertion_message_error+0xae) [0x7b0c7c1cec8e]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1e8e59) [0x7b0c7b1e8e59]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1e966a) [0x7b0c7b1e966a]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1fed7b) [0x7b0c7b1fed7b]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x7b0c7b140822]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x7b0c7b1458e4]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1ff5a7) [0x7b0c7b1ff5a7]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x7b0c7b2d181e]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7b0c7b2d2302]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe5e3d) [0x7b0c7b0e5e3d]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x7b0c7b140822]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x7b0c7b1458e4]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe51c7) [0x7b0c7b0e51c7]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x7b0c7b2d181e]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7b0c7b2d2302]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x7b0c7b2d181e]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7b0c7b2d2302]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xdfff0) [0x7b0c7b0dfff0]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2aa9a7) [0x7b0c7b2aa9a7]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x7b0c7b2d181e]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7b0c7b2d2302]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x7b0c7b140822]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x7b0c7b1458e4]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x21bc5b) [0x7b0c7b21bc5b]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x7b0c7b2d181e]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7b0c7b2d2302]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x21b8ff) [0x7b0c7b21b8ff]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x7b0c7b140822]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x7b0c7b1458e4]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x21ba8f) [0x7b0c7b21ba8f]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x7b0c7b140822]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x7b0c7b1458e4]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x21bbce) [0x7b0c7b21bbce]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d1d5c) [0x7b0c7b2d1d5c]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_height+0x65) [0x7b0c7b2d1635]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x3899fe) [0x7b0c7b3899fe]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x389f4c) [0x7b0c7b389f4c]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x1d568) [0x7b0c7c702568]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_set_valist+0x21d) [0x7b0c7c707c8d]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_set+0xb7) [0x7b0c7c7089b7]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_scrolled_window_set_hadjustment+0x166) [0x7b0c7b2b9bc6]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x1d6df) [0x7b0c7c7026df]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x200e8) [0x7b0c7c7050e8]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_newv+0x258) [0x7b0c7c706a68]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xee087) [0x7b0c7b0ee087]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xef855) [0x7b0c7b0ef855]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xf0812) [0x7b0c7b0f0812]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0(+0x6a809) [0x7b0c7c1a0809]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0(g_markup_parse_context_parse+0x1222) [0x7b0c7c1a1c82]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xf18c3) [0x7b0c7b0f18c3]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_builder_extend_with_template+0x1da) [0x7b0c7b0ec07a]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_init_template+0xdd) [0x7b0c7b3a2e7d]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1b125e) [0x7b0c7b1b125e]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_type_create_instance+0x291) [0x7b0c7c721f41]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x1ff74) [0x7b0c7c704f74]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_newv+0x258) [0x7b0c7c706a68]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xee087) [0x7b0c7b0ee087]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xef855) [0x7b0c7b0ef855]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xf0812) [0x7b0c7b0f0812]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0(+0x6a809) [0x7b0c7c1a0809]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0(g_markup_parse_context_parse+0x1222) [0x7b0c7c1a1c82]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xf18c3) [0x7b0c7b0f18c3]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_builder_extend_with_template+0x1da) [0x7b0c7b0ec07a]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_init_template+0xdd) [0x7b0c7b3a2e7d]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1a77d6) [0x7b0c7b1a77d6]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_type_create_instance+0x247) [0x7b0c7c721ef7]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x1ff74) [0x7b0c7c704f74]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new_valist+0x68b) [0x7b0c7c7072bb]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new+0x9b) [0x7b0c7c70766b]
/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/libgimpwidgets-3.0.so.0(gimp_color_profile_chooser_dialog_new+0x2c6) [0x7b0c7c430ea6]
gimp-3.2(+0x52545b) [0x56ca9f84945b]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_type_create_instance+0x291) [0x7b0c7c721f41]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x1ff74) [0x7b0c7c704f74]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new_with_properties+0x24c) [0x7b0c7c70667c]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new+0xc9) [0x7b0c7c707699]
gimp-3.2(+0x51a4fb) [0x56ca9f83e4fb]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x2010a) [0x7b0c7c70510a]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new_valist+0x68b) [0x7b0c7c7072bb]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new+0x9b) [0x7b0c7c70766b]
gimp-3.2(gimp_display_shell_new+0xd1) [0x56ca9f83baf1]
gimp-3.2(gimp_display_new+0x151) [0x56ca9f8280f1]
gimp-3.2(+0x347e64) [0x56ca9f66be64]
gimp-3.2(+0x340066) [0x56ca9f664066]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_closure_invoke+0x19c) [0x7b0c7c6fd1bc]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x2e74e) [0x7b0c7c71374e]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x2fbcc) [0x7b0c7c714bcc]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x34) [0x7b0c7c71a804]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7b0c7c71a8cf]
gimp-3.2(gimp_restore+0x109) [0x56ca9f42c229]
gimp-3.2(+0x2fec2c) [0x56ca9f622c2c]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_closure_invoke+0x19c) [0x7b0c7c6fd1bc]
```

### Additional context

It seems likely this was broken in https://github.com/NixOS/nixpkgs/pull/526359

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.11 (Zokor), 26.11.20260612.173d0ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/zhgikzp6qjf14hqc7yiz1cfpjbqzi2j9-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/531558
