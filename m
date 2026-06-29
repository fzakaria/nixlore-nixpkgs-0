From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glycin in flatpak apps fails to launch, all SVG rendering broken, "Loader process exited early with status '1'Command"
Date: Mon, 29 Jun 2026 16:05:29 +0000
Message-ID: <535787.c4834564712@nixpkgs.nixlore.dev>
In-Reply-To: <535787@nixpkgs.nixlore.dev>
References: <535787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535787#issuecomment-4834564712
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inkscape Flatpak crashes too

Log from within Inkscape
<pre>
 0# Inkscape::Application::crash_handler(int) in /app/bin/../lib/inkscape/libinkscape_base.so.1.4.4.0
 1# 0x00007AB9132434F0 in /usr/lib/x86_64-linux-gnu/libc.so.6
 2# 0x00007AB91329D61C in /usr/lib/x86_64-linux-gnu/libc.so.6
 3# gsignal in /usr/lib/x86_64-linux-gnu/libc.so.6
 4# abort in /usr/lib/x86_64-linux-gnu/libc.so.6
 5# 0x00007AB913AC50B8 in /usr/lib/x86_64-linux-gnu/libglib-2.0.so.0
 6# g_assertion_message_error in /usr/lib/x86_64-linux-gnu/libglib-2.0.so.0
 7# 0x00007AB9113EAD89 in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
 8# 0x00007AB9113EB2C8 in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
 9# 0x00007AB9113EB58A in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
10# 0x00007AB91140053F in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
11# 0x00007AB911345C46 in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
12# 0x00007AB91134A9FC in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
13# 0x00007AB911400CFE in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
14# 0x00007AB9114CF4EC in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
15# gtk_widget_get_preferred_height_and_baseline_for_width in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
16# 0x00007AB911345C46 in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
17# 0x00007AB91134A9FC in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
18# 0x00007AB9112FB83E in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
19# Gtk::Widget_Class::get_preferred_height_vfunc_callback(_GtkWidget*, int*, int*) in /app/bin/../lib/inkscape/../libgtkmm-3.0.so.1
20# 0x00007AB9114CF4EC in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
21# gtk_widget_get_preferred_height_and_baseline_for_width in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
22# 0x00007AB9114CFE5B in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
23# 0x00007AB91145BE2F in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
24# Gtk::Overlay::on_get_child_position(Gtk::Widget*, Gdk::Rectangle&) in /app/bin/../lib/inkscape/../libgtkmm-3.0.so.1
25# Gtk::Overlay_Class::get_child_position_callback(_GtkOverlay*, _GtkWidget*, _cairo_rectangle_int*) in /app/bin/../lib/inkscape/../libgtkmm-3.0.so.1
26# 0x00007AB9112AFAFB in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
27# 0x00007AB912F0A876 in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
28# 0x00007AB912F20C6D in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
29# g_signal_emit_valist in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
30# g_signal_emit in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
31# 0x00007AB91145C495 in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
32# 0x00007AB91145C771 in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
33# Gtk::Widget_Class::size_allocate_callback(_GtkWidget*, _cairo_rectangle_int*) in /app/bin/../lib/inkscape/../libgtkmm-3.0.so.1
34# gtk_widget_size_allocate_with_baseline in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
35# 0x00007AB9115ABE91 in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
36# 0x00007AB9115ABF38 in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
37# Gtk::Widget_Class::size_allocate_callback(_GtkWidget*, _cairo_rectangle_int*) in /app/bin/../lib/inkscape/../libgtkmm-3.0.so.1
38# gtk_widget_size_allocate_with_baseline in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
39# 0x00007AB9115A9C15 in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
40# Gtk::Widget_Class::realize_callback(_GtkWidget*) in /app/bin/../lib/inkscape/../libgtkmm-3.0.so.1
41# g_closure_invoke in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
42# 0x00007AB912F1FF61 in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
43# 0x00007AB912F218DD in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
44# g_signal_emit_valist in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
45# g_signal_emit in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
46# gtk_widget_realize in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
47# 0x00007AB9115A7694 in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
48# Gtk::Widget_Class::show_callback(_GtkWidget*) in /app/bin/../lib/inkscape/../libgtkmm-3.0.so.1
49# g_closure_invoke in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
50# 0x00007AB912F1FF61 in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
51# 0x00007AB912F218DD in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
52# g_signal_emit_valist in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
53# g_signal_emit in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
54# gtk_widget_show in /usr/lib/x86_64-linux-gnu/libgtk-3.so.0
55# Inkscape::UI::Dialog::StartScreen::show_now() in /app/bin/../lib/inkscape/libinkscape_base.so.1.4.4.0
56# InkscapeApplication::on_startup() in /app/bin/../lib/inkscape/libinkscape_base.so.1.4.4.0
57# Glib::SignalProxyNormal::slot0_void_callback(_GObject*, void*) in /app/lib/libglibmm-2.4.so.1
58# g_closure_invoke in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
59# 0x00007AB912F20405 in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
60# 0x00007AB912F218DD in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
61# g_signal_emit_valist in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
62# g_signal_emit in /usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0
63# g_application_register in /usr/lib/x86_64-linux-gnu/libgio-2.0.so.0
64# 0x00007AB910EFE691 in /usr/lib/x86_64-linux-gnu/libgio-2.0.so.0
65# g_application_run in /usr/lib/x86_64-linux-gnu/libgio-2.0.so.0
66# main in inkscape
67# 0x00007AB91322C975 in /usr/lib/x86_64-linux-gnu/libc.so.6
68# __libc_start_main in /usr/lib/x86_64-linux-gnu/libc.so.6
69# _start in inkscape
</pre>

System info
Inkscape 1.4.4 (dcaf3e7d9e, 2026-05-05)

                      Compile  (Run)
    GLib version:     2.88.0
    GTK version:      3.24.52 (3.24.52)
    glibmm version:   2.66.1
    gtkmm version:    3.24.5
    libxml2 version:  2.14.6
    libxslt version:  1.1.43
    Cairo version:    1.18.4 (1.18.4)
    Pango version:    1.57.1 (1.57.1)
    HarfBuzz version: 11.4.5 (11.4.5)

    OS version:       GNOME 50 (Flatpak runtime)

KDE Crash log
```
           PID: 337619 (inkscape)
           UID: 1002 (user)
           GID: 100 (users)
        Signal: 6 (ABRT)
     Timestamp: Mon 2026-06-29 18:02:56 CEST (5s ago)
  Command Line: inkscape /home/user/.local/share/icons/oxylite/apps/thunderbird.svg
    Executable: /app/bin/inkscape
 Control Group: /user.slice/user-1002.slice/user@1002.service/app.slice/app-flatpak-org.inkscape.Inkscape-1152557242.scope
          Unit: user@1002.service
     User Unit: app-flatpak-org.inkscape.Inkscape-1152557242.scope
         Slice: user-1002.slice
     Owner UID: 1002 (user)
       Boot ID: 14067ad4af6947fb92a43da4ef6f0e88
    Machine ID: da46997997df4405b979152f4b4eb448
      Hostname: PC
       Storage: /var/lib/systemd/coredump/core.inkscape.1002.14067ad4af6947fb92a43da4ef6f0e88.337619.1782748976000000.zst (present)
  Size on Disk: 4.7M
       Message: Process 337619 (inkscape) of user 1002 dumped core.
                
                Module /usr/lib/x86_64-linux-gnu/libglycin-2.so.0 without build-id.
                Module /usr/lib/x86_64-linux-gnu/libglycin-2.so.0
                Stack trace of thread 2:
                #0  0x00007ab91322a952 n/a (/usr/lib/x86_64-linux-gnu/libc.so.6 + 0x29952)
                #1  0x00007ab913ac50b8 n/a (/usr/lib/x86_64-linux-gnu/libglib-2.0.so.0.8800.1 + 0x250b8)
                #2  0x00007ab913b376d2 n/a (/usr/lib/x86_64-linux-gnu/libglib-2.0.so.0.8800.1 + 0x976d2)
                #3  0x00007ab9113ead89 n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x1ead89)
                #4  0x00007ab9113eb2c8 n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x1eb2c8)
                #5  0x00007ab9113eb58a n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x1eb58a)
                #6  0x00007ab91140053f n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x20053f)
                #7  0x00007ab911345c46 n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x145c46)
                #8  0x00007ab91134a9fc n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x14a9fc)
                #9  0x00007ab911400cfe n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x200cfe)
                #10 0x00007ab9114cf4ec n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x2cf4ec)
                #11 0x00007ab9114cfcfc n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x2cfcfc)
                #12 0x00007ab911345c46 n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x145c46)
                #13 0x00007ab91134a9fc n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x14a9fc)
                #14 0x00007ab9112fb83e n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0xfb83e)
                #15 0x00007ab911e494d2 n/a (/app/lib/libgtkmm-3.0.so.1.1.0 + 0x4494d2)
                #16 0x00007ab9114cf4ec n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x2cf4ec)
                #17 0x00007ab9114cfcfc n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x2cfcfc)
                #18 0x00007ab9114cfe5b n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x2cfe5b)
                #19 0x00007ab91145be2f n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x25be2f)
                #20 0x00007ab911de1777 n/a (/app/lib/libgtkmm-3.0.so.1.1.0 + 0x3e1777)
                #21 0x00007ab911de1860 n/a (/app/lib/libgtkmm-3.0.so.1.1.0 + 0x3e1860)
                #22 0x00007ab9112afafb n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0xafafb)
                #23 0x00007ab912f0a876 n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x18876)
                #24 0x00007ab912f20c6d n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x2ec6d)
                #25 0x00007ab912f27488 n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x35488)
                #26 0x00007ab912f27543 n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x35543)
                #27 0x00007ab91145c495 n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x25c495)
                #28 0x00007ab91145c771 n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x25c771)
                #29 0x00007ab911e4d2dd n/a (/app/lib/libgtkmm-3.0.so.1.1.0 + 0x44d2dd)
                #30 0x00007ab911593808 n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x393808)
                #31 0x00007ab9115abe91 n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x3abe91)
                #32 0x00007ab9115abf38 n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x3abf38)
                #33 0x00007ab911e4d2dd n/a (/app/lib/libgtkmm-3.0.so.1.1.0 + 0x44d2dd)
                #34 0x00007ab911593808 n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x393808)
                #35 0x00007ab9115a9c15 n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x3a9c15)
                #36 0x00007ab911e49a3b n/a (/app/lib/libgtkmm-3.0.so.1.1.0 + 0x449a3b)
                #37 0x00007ab912f0a5fc n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x185fc)
                #38 0x00007ab912f1ff61 n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x2df61)
                #39 0x00007ab912f218dd n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x2f8dd)
                #40 0x00007ab912f27488 n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x35488)
                #41 0x00007ab912f27543 n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x35543)
                #42 0x00007ab911598f00 n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x398f00)
                #43 0x00007ab9115a7694 n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x3a7694)
                #44 0x00007ab911e4988b n/a (/app/lib/libgtkmm-3.0.so.1.1.0 + 0x44988b)
                #45 0x00007ab912f0a5fc n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x185fc)
                #46 0x00007ab912f1ff61 n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x2df61)
                #47 0x00007ab912f218dd n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x2f8dd)
                #48 0x00007ab912f27488 n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x35488)
                #49 0x00007ab912f27543 n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x35543)
                #50 0x00007ab911592568 n/a (/usr/lib/x86_64-linux-gnu/libgtk-3.so.0.2420.32 + 0x392568)
                #51 0x00007ab9150c1e10 n/a (/app/lib/inkscape/libinkscape_base.so.1.4.4.0 + 0x14c1e10)
                #52 0x00007ab9154d9bbf n/a (/app/lib/inkscape/libinkscape_base.so.1.4.4.0 + 0x18d9bbf)
                #53 0x00007ab9137d3e24 n/a (/app/lib/libglibmm-2.4.so.1.3.0 + 0x73e24)
                #54 0x00007ab912f0a5fc n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x185fc)
                #55 0x00007ab912f20405 n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x2e405)
                #56 0x00007ab912f218dd n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x2f8dd)
                #57 0x00007ab912f27488 n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x35488)
                #58 0x00007ab912f27543 n/a (/usr/lib/x86_64-linux-gnu/libgobject-2.0.so.0.8800.1 + 0x35543)
                #59 0x00007ab910efe176 n/a (/usr/lib/x86_64-linux-gnu/libgio-2.0.so.0.8800.1 + 0xfe176)
                #60 0x00007ab910efe691 n/a (/usr/lib/x86_64-linux-gnu/libgio-2.0.so.0.8800.1 + 0xfe691)
                #61 0x00007ab910efea41 n/a (/usr/lib/x86_64-linux-gnu/libgio-2.0.so.0.8800.1 + 0xfea41)
                #62 0x0000643ab1b068ff n/a (/app/bin/inkscape + 0x38ff)
                #63 0x00007ab91322c975 n/a (/usr/lib/x86_64-linux-gnu/libc.so.6 + 0x2b975)
                
                Stack trace of thread 5:
                #0  0x00007ab9132a3ce2 n/a (/usr/lib/x86_64-linux-gnu/libc.so.6 + 0xa2ce2)
                #1  0x00007ab913297e84 n/a (/usr/lib/x86_64-linux-gnu/libc.so.6 + 0x96e84)
                #2  0x00007ab9133122d6 n/a (/usr/lib/x86_64-linux-gnu/libc.so.6 + 0x1112d6)
                #3  0x00007ab913b05a71 n/a (/usr/lib/x86_64-linux-gnu/libglib-2.0.so.0.8800.1 + 0x65a71)
                #4  0x00007ab913b064a7 n/a (/usr/lib/x86_64-linux-gnu/libglib-2.0.so.0.8800.1 + 0x664a7)
                #5  0x00007ab910f40532 n/a (/usr/lib/x86_64-linux-gnu/libgio-2.0.so.0.8800.1 + 0x140532)
                #6  0x00007ab913b395f9 n/a (/usr/lib/x86_64-linux-gnu/libglib-2.0.so.0.8800.1 + 0x995f9)
                #7  0x00007ab91329b66a n/a (/usr/lib/x86_64-linux-gnu/libc.so.6 + 0x9a66a)
                #8  0x00007ab91331ef94 n/a (/usr/lib/x86_64-linux-gnu/libc.so.6 + 0x11df94)
                ELF object binary architecture: AMD x86-64
```
