From: "NcamGnrvngu" <NcamGnrvngu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape: Crashes when opening font panel
Date: Wed, 28 Jan 2026 16:14:29 +0000
Message-ID: <484771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484771
X-GitHub-Login: NcamGnrvngu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Since I updated from nixpkgs 25.05 my inkscape crashes every time I open the fonts dialog. Opening the dialog in Inkscape in a devshell with nixos-25.05 works, although 25.05 also uses version 1.4.2. The unstable channel uses 1.4.3 and also crashes.

### Steps to reproduce

1. Start Inkscape
2. Create a new image
3. Open the font dialog

### Expected behaviour

The font dialog opens without crashing inkscape

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Inkscape gives me the following crash report:
```
<pre>
 0# Inkscape::Application::crash_handler(int) in /nix/store/ggp6g57qgwi5zzc97ymq1bql8dy771vf-inkscape-1.4.2/bin/../lib/inkscape/libinkscape_base.so.1.4.2.0
 1# 0x00007F4BC22419C0 in /nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/libc.so.6
 2# 0x00007F4BC5492A44 in /nix/store/6l6an18i0n18i1q1rq02yvkdf27p6a9h-pango-1.57.0/lib/libpangoft2-1.0.so.0
 3# 0x00007F4BC5495761 in /nix/store/6l6an18i0n18i1q1rq02yvkdf27p6a9h-pango-1.57.0/lib/libpangoft2-1.0.so.0
 4# 0x00007F4BC54971F4 in /nix/store/6l6an18i0n18i1q1rq02yvkdf27p6a9h-pango-1.57.0/lib/libpangoft2-1.0.so.0
 5# 0x00007F4BC54975AA in /nix/store/6l6an18i0n18i1q1rq02yvkdf27p6a9h-pango-1.57.0/lib/libpangoft2-1.0.so.0
 6# 0x00007F4BC5439D53 in /nix/store/6l6an18i0n18i1q1rq02yvkdf27p6a9h-pango-1.57.0/lib/libpango-1.0.so.0
 7# 0x00007F4BC543A68D in /nix/store/6l6an18i0n18i1q1rq02yvkdf27p6a9h-pango-1.57.0/lib/libpango-1.0.so.0
 8# 0x00007F4BC544C388 in /nix/store/6l6an18i0n18i1q1rq02yvkdf27p6a9h-pango-1.57.0/lib/libpango-1.0.so.0
 9# 0x00007F4BC544FA1E in /nix/store/6l6an18i0n18i1q1rq02yvkdf27p6a9h-pango-1.57.0/lib/libpango-1.0.so.0
10# pango_layout_get_pixel_extents in /nix/store/6l6an18i0n18i1q1rq02yvkdf27p6a9h-pango-1.57.0/lib/libpango-1.0.so.0
11# 0x00007F4BC3297FAB in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
12# 0x00007F4BC3298354 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
13# gtk_cell_renderer_render in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
14# 0x00007F4BC3284C13 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
15# 0x00007F4BC3287DD1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
16# 0x00007F4BC3284693 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
17# 0x00007F4BC3509092 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
18# 0x00007F4BC34FF0F7 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
19# 0x00007F4BC3406D0B in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
20# 0x00007F4BC34E9202 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
21# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
22# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
23# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
24# 0x00007F4BC3439AEC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
25# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
26# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
27# 0x00007F4BC3437571 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
28# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
29# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
30# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
31# 0x00007F4BC33565CE in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
32# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
33# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
34# 0x00007F4BC3356491 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
35# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
36# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
37# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
38# 0x00007F4BC3360E86 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
39# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
40# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
41# 0x00007F4BC3361F21 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
42# Gtk::Widget::on_draw(Cairo::RefPtr<Cairo::Context> const&) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
43# Gtk::Widget_Class::draw_callback(_GtkWidget*, _cairo*) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
44# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
45# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
46# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
47# 0x00007F4BC3265156 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
48# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
49# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
50# 0x00007F4BC3266721 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
51# Gtk::Widget::on_draw(Cairo::RefPtr<Cairo::Context> const&) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
52# Gtk::Widget_Class::draw_callback(_GtkWidget*, _cairo*) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
53# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
54# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
55# 0x00007F4BC33D3B23 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
56# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
57# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
58# 0x00007F4BC32696D6 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
59# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
60# 0x00007F4BC33D2625 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
61# Gtk::Widget::on_draw(Cairo::RefPtr<Cairo::Context> const&) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
62# Gtk::Widget_Class::draw_callback(_GtkWidget*, _cairo*) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
63# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
64# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
65# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
66# 0x00007F4BC3265156 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
67# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
68# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
69# 0x00007F4BC3266721 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
70# Gtk::Widget::on_draw(Cairo::RefPtr<Cairo::Context> const&) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
71# Gtk::Widget_Class::draw_callback(_GtkWidget*, _cairo*) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
72# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
73# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
74# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
75# 0x00007F4BC3265156 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
76# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
77# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
78# 0x00007F4BC3266721 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
79# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
80# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
81# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
82# 0x00007F4BC350ADFB in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
83# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
84# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
85# 0x00007F4BC350BCE0 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
86# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
87# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
88# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
89# 0x00007F4BC3439AEC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
90# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
91# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
92# 0x00007F4BC3437571 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
93# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
94# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
95# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
96# 0x00007F4BC3265156 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
97# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
98# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
99# 0x00007F4BC3266721 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
100# Gtk::Widget::on_draw(Cairo::RefPtr<Cairo::Context> const&) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
101# Gtk::Widget_Class::draw_callback(_GtkWidget*, _cairo*) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
102# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
103# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
104# 0x00007F4BC33D3B23 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
105# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
106# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
107# 0x00007F4BC32696D6 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
108# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
109# 0x00007F4BC33D2625 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
110# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
111# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
112# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
113# 0x00007F4BC350ADFB in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
114# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
115# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
116# 0x00007F4BC350BCE0 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
117# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
118# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
119# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
120# 0x00007F4BC3439AEC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
121# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
122# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
123# 0x00007F4BC3437571 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
124# Gtk::Widget::on_draw(Cairo::RefPtr<Cairo::Context> const&) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
125# Gtk::Widget_Class::draw_callback(_GtkWidget*, _cairo*) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
126# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
127# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
128# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
129# Gtk::Widget::on_draw(Cairo::RefPtr<Cairo::Context> const&) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
130# Gtk::Widget_Class::draw_callback(_GtkWidget*, _cairo*) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
131# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
132# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
133# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
134# Gtk::Widget::on_draw(Cairo::RefPtr<Cairo::Context> const&) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
135# Gtk::Widget_Class::draw_callback(_GtkWidget*, _cairo*) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
136# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
137# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
138# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
139# 0x00007F4BC3265156 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
140# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
141# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
142# 0x00007F4BC3266721 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
143# Gtk::Widget::on_draw(Cairo::RefPtr<Cairo::Context> const&) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
144# Gtk::Widget_Class::draw_callback(_GtkWidget*, _cairo*) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
145# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
146# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
147# 0x00007F4BC33E21A2 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
148# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
149# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
150# 0x00007F4BC33E1FB1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
151# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
152# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
153# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
154# 0x00007F4BC3265156 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
155# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
156# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
157# 0x00007F4BC3266721 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
158# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
159# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
160# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
161# 0x00007F4BC3265156 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
162# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
163# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
164# 0x00007F4BC3266721 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
165# Gtk::Widget::on_draw(Cairo::RefPtr<Cairo::Context> const&) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
166# Gtk::Widget_Class::draw_callback(_GtkWidget*, _cairo*) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
167# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
168# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
169# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
170# 0x00007F4BC3265156 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
171# 0x00007F4BC32C12B1 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
172# 0x00007F4BC32C8311 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
173# 0x00007F4BC3266721 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
174# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
175# gtk_container_propagate_draw in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
176# 0x00007F4BC32BABAC in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
177# Gtk::Widget::on_draw(Cairo::RefPtr<Cairo::Context> const&) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
178# Gtk::Widget_Class::draw_callback(_GtkWidget*, _cairo*) in /nix/store/6b2nzdm1qyj6vi21rnhv65i7qfa08wzn-gtkmm-3.24.10/lib/libgtkmm-3.0.so.1
179# 0x00007F4BC351BA34 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
180# 0x00007F4BC35255B7 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
181# gtk_main_do_event in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgtk-3.so.0
182# 0x00007F4BC3B04F6D in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgdk-3.so.0
183# 0x00007F4BC3B15721 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgdk-3.so.0
184# 0x00007F4BC3B17566 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgdk-3.so.0
185# 0x00007F4BC3B17774 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgdk-3.so.0
186# 0x00007F4BC53C5731 in /nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/libgobject-2.0.so.0
187# 0x00007F4BC53DCAF2 in /nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/libgobject-2.0.so.0
188# g_signal_emit_valist in /nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/libgobject-2.0.so.0
189# g_signal_emit in /nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/libgobject-2.0.so.0
190# 0x00007F4BC3B0F196 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgdk-3.so.0
191# 0x00007F4BC3AF9259 in /nix/store/b8z05hhv5mk77n0d93hx14fnr1yraz6h-gtk+3-3.24.51/lib/libgdk-3.so.0
192# 0x00007F4BC4FD7F05 in /nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/libglib-2.0.so.0
193# 0x00007F4BC4FD3A2D in /nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/libglib-2.0.so.0
194# 0x00007F4BC4FD6EB8 in /nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/libglib-2.0.so.0
195# g_main_context_iteration in /nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/libglib-2.0.so.0
196# g_application_run in /nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/libgio-2.0.so.0
197# main in /etc/profiles/per-user/<redacted>/bin/inkscape
198# 0x00007F4BC222A4D8 in /nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/libc.so.6
199# __libc_start_main in /nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/libc.so.6
200# _start in /etc/profiles/per-user/<redacted>/bin/inkscape
</pre>
<details><summary>System info</summary>
Inkscape 1.4.2 (ebf0e940d0, 2025-05-08)

                      Compile  (Run)
    GLib version:     2.86.3
    GTK version:      3.24.51 (3.24.51)
    glibmm version:   2.66.8
    gtkmm version:    3.24.10
    libxml2 version:  2.15.1
    libxslt version:  1.1.45
    Cairo version:    1.18.4 (1.18.4)
    Pango version:    1.57.0 (1.57.0)
    HarfBuzz version: 12.1.0 (12.1.0)

    OS version:       NixOS 25.11 (Xantusia)
</details>
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 25.11 (Xantusia), 25.11.20260125.1cd347b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/9zpnbb6xbnv2yl1f4ss577figjxvsfjv-source`

### Notify maintainers

@jtojnar @x123  @Luflosi

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484771
