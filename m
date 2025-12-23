From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtdialog: fix 404 src
Date: Tue, 23 Dec 2025 02:50:15 +0000
Message-ID: <472883.c3684858707@nixpkgs.nixlore.dev>
In-Reply-To: <472883@nixpkgs.nixlore.dev>
References: <472883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472883#issuecomment-3684858707
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472883
- Attribute: `gtdialog`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).gtdialog.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/9f4f7gzj4pq1nyd4m63jm4zwnmgsvwzx-source.drv
building '/nix/store/9f4f7gzj4pq1nyd4m63jm4zwnmgsvwzx-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/orbitalquark/gtdialog/archive/gtdialog_1.4.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 328567   0 328567   0     0 494558     0  --:--:-- --:--:-- --:--:--  5225k
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).gtdialog'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/wgh4wbmlby5mjma3pcky131mccswgk6a-gtdialog-1.4.drv
building '/nix/store/wgh4wbmlby5mjma3pcky131mccswgk6a-gtdialog-1.4.drv'...
gtdialog> Running phase: unpackPhase
gtdialog> unpacking source archive /nix/store/bjb8zsi6abl3zav2458lirhnp03501jn-source
gtdialog> source root is source
gtdialog> Running phase: patchPhase
gtdialog> Running phase: updateAutotoolsGnuConfigScriptsPhase
gtdialog> Running phase: configurePhase
gtdialog> no configure script, doing nothing
gtdialog> Running phase: buildPhase
gtdialog> build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash PREFIX=\$\(out\)
gtdialog> gcc -c  -std=c99 -pedantic -W -Wall -Wno-unused -DGTK -I/nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0 -I/nix/store/vhky6yr1d2dsyqw7sdigy7dybfhqpqpk-gtk+-2.24.33/lib/gtk-2.0/include -I/nix/store/8hmax96hh41z898iwc2alj3rwi1yqb72-at-spi2-core-2.58.1-dev/include/atk-1.0 -I/nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include -I/nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include/glib-2.0 -I/nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib/glib-2.0/include -I/nix/store/kx95a2drx2mgkxb61k65xlvp0dcbpsly-cairo-1.18.4-dev/include/cairo -I/nix/store/zykjcxzj7mg1x325xxfnrymf50daqvgb-freetype-2.13.3-dev/include/freetype2 -I/nix/store/zykjcxzj7mg1x325xxfnrymf50daqvgb-freetype-2.13.3-dev/include -I/nix/store/m4yklwaw26d8hhyl82fl6jmx1waqrakg-fontconfig-2.17.1-dev/include -I/nix/store/zykjcxzj7mg1x325xxfnrymf50daqvgb-freetype-2.13.3-dev/include/freetype2 -I/nix/store/y66pci58v5axqy1zyfw6ny2akl2hfmc1-gdk-pixbuf-2.44.4-dev/include/gdk-pixbuf-2.0 -I/nix/store/why5pbcax1xhy1g18qbhh54l3zvm8csl-pango-1.57.0-dev/include/pango-1.0 -I/nix/store/fyf45yywbqkfzli3k153lngkkdhk7w58-harfbuzz-12.1.0-dev/include/harfbuzz -o gtdialog.o gtdialog.c
gtdialog> In file included from /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkobject.h:37,
gtdialog>                  from /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwidget.h:36,
gtdialog>                  from /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkcontainer.h:35,
gtdialog>                  from /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkbin.h:35,
gtdialog>                  from /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwindow.h:36,
gtdialog>                  from /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkdialog.h:35,
gtdialog>                  from /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkaboutdialog.h:32,
gtdialog>                  from /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:33,
gtdialog>                  from gtdialog.c:33:
gtdialog> /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktypeutils.h:236:1: warning: 'GTypeDebugFlags' is deprecated [-Wdeprecated-declarations]
gtdialog>   236 | void            gtk_type_init   (GTypeDebugFlags    debug_flags);
gtdialog>       | ^~~~
gtdialog> In file included from /nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include/glib-2.0/gobject/gobject.h:26,
gtdialog>                  from /nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include/glib-2.0/gobject/gbinding.h:31,
gtdialog>                  from /nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include/glib-2.0/glib-object.h:24,
gtdialog>                  from /nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include/glib-2.0/gio/gioenums.h:30,
gtdialog>                  from /nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include/glib-2.0/gio/giotypes.h:30,
gtdialog>                  from /nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include/glib-2.0/gio/gio.h:28,
gtdialog>                  from /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdkapplaunchcontext.h:30,
gtdialog>                  from /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdk.h:32,
gtdialog>                  from /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:32:
gtdialog> /nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include/glib-2.0/gobject/gtype.h:725:1: note: declared here
gtdialog>   725 | {
gtdialog>       | ^
gtdialog> In file included from /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolitem.h:31,
gtdialog>                  from /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolbutton.h:30,
gtdialog>                  from /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkmenutoolbutton.h:30,
gtdialog>                  from /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:126:
gtdialog> /nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktooltips.h:73:3: warning: 'GTimeVal' is deprecated: Use 'GDateTime' instead [-Wdeprecated-declarations]
gtdialog>    73 |   GTimeVal last_popdown;
gtdialog>       |   ^~~~~~~~
gtdialog> In file included from /nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include/glib-2.0/glib/galloca.h:34,
gtdialog>                  from /nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include/glib-2.0/glib.h:32,
gtdialog>                  from /nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include/glib-2.0/gobject/gbinding.h:30:
gtdialog> /nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include/glib-2.0/glib/gtypes.h:580:8: note: declared here
gtdialog>   580 | struct _GTimeVal
gtdialog>       |        ^~~~~~~~~
gtdialog> gtdialog.c: In function 'gtdialog':
gtdialog> gtdialog.c:1278:32: warning: 'entry' may be used uninitialized [-Wmaybe-uninitialized]
gtdialog>  1278 |           } else txt = (char *)gtk_entry_get_text(GTK_ENTRY(entry));
gtdialog>       |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
gtdialog> gtdialog.c:728:23: note: 'entry' was declared here
gtdialog>   728 |   GtkWidget *dialog, *entry, *entries[nrows], *textview, *progressbar,
gtdialog>       |                       ^~~~~
gtdialog> gtdialog.c:1318:13: warning: 'combobox' may be used uninitialized [-Wmaybe-uninitialized]
gtdialog>  1318 |             sprintf(txt, "%i",
gtdialog>       |             ^~~~~~~~~~~~~~~~~~
gtdialog>  1319 | #if GTK
gtdialog>       | ~~~~~~~
gtdialog>  1320 |                     gtk_combo_box_get_active(GTK_COMBO_BOX(combobox)));
gtdialog>       |                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
gtdialog> gtdialog.c:729:14: note: 'combobox' was declared here
gtdialog>   729 |             *combobox, *treeview, *options[nrows];
gtdialog>       |              ^~~~~~~~
gtdialog> gtdialog.c:1328:11: warning: 'treeview' may be used uninitialized [-Wmaybe-uninitialized]
gtdialog>  1328 |           gtk_tree_selection_selected_foreach(
gtdialog>       |           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
gtdialog>  1329 |             gtk_tree_view_get_selection(GTK_TREE_VIEW(treeview)), list_foreach,
gtdialog>       |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
gtdialog>  1330 |                                         gstr);
gtdialog>       |                                         ~~~~~
gtdialog> gtdialog.c:729:25: note: 'treeview' was declared here
gtdialog>   729 |             *combobox, *treeview, *options[nrows];
gtdialog>       |                         ^~~~~~~~
gtdialog> gcc  -DGTK -I/nix/store/2bdh5k155vr10jv41rjgw7sgbmv3wqf7-gtk+-2.24.33-dev/include/gtk-2.0 -I/nix/store/vhky6yr1d2dsyqw7sdigy7dybfhqpqpk-gtk+-2.24.33/lib/gtk-2.0/include -I/nix/store/8hmax96hh41z898iwc2alj3rwi1yqb72-at-spi2-core-2.58.1-dev/include/atk-1.0 -I/nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include -I/nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include/glib-2.0 -I/nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib/glib-2.0/include -I/nix/store/kx95a2drx2mgkxb61k65xlvp0dcbpsly-cairo-1.18.4-dev/include/cairo -I/nix/store/zykjcxzj7mg1x325xxfnrymf50daqvgb-freetype-2.13.3-dev/include/freetype2 -I/nix/store/zykjcxzj7mg1x325xxfnrymf50daqvgb-freetype-2.13.3-dev/include -I/nix/store/m4yklwaw26d8hhyl82fl6jmx1waqrakg-fontconfig-2.17.1-dev/include -I/nix/store/zykjcxzj7mg1x325xxfnrymf50daqvgb-freetype-2.13.3-dev/include/freetype2 -I/nix/store/y66pci58v5axqy1zyfw6ny2akl2hfmc1-gdk-pixbuf-2.44.4-dev/include/gdk-pixbuf-2.0 -I/nix/store/why5pbcax1xhy1g18qbhh54l3zvm8csl-pango-1.57.0-dev/include/pango-1.0 -I/nix/store/fyf45yywbqkfzli3k153lngkkdhk7w58-harfbuzz-12.1.0-dev/include/harfbuzz -o gtdialog gtdialog.o -L/nix/store/vhky6yr1d2dsyqw7sdigy7dybfhqpqpk-gtk+-2.24.33/lib -L/nix/store/ildy6f9q59c8c4imgwcbdbf3xc9dnc5j-at-spi2-core-2.58.1/lib -L/nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib -L/nix/store/0ci3da6db19gckz0i5j3br992cspvlz1-cairo-1.18.4/lib -L/nix/store/5l5wsn4qxkw90h6sxxz43gbnar7w5x8s-fontconfig-2.17.1-lib/lib -L/nix/store/b6rhgkvrwzq0bzfpaw79b60i1bfbhk3w-freetype-2.13.3/lib -L/nix/store/cfnas28yx8ni9izjmk3f9hgwzin798nl-gdk-pixbuf-2.44.4/lib -L/nix/store/2ryq506h3bjvkrbydqjrr5b4id9m63a3-pango-1.57.0/lib -L/nix/store/8mk1lafnnrx0a6lvjh69afm8w3i4pvqx-harfbuzz-12.1.0/lib -lgtk-x11-2.0 -lgdk-x11-2.0 -lpangocairo-1.0 -latk-1.0 -lcairo -lgdk_pixbuf-2.0 -lgio-2.0 -lpangoft2-1.0 -lpango-1.0 -lgobject-2.0 -lglib-2.0 -lharfbuzz -lfontconfig -lfreetype
gtdialog> Running phase: glibPreInstallPhase
gtdialog> Running phase: installPhase
gtdialog> install flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash PREFIX=\$\(out\) gsettingsschemadir=/nix/store/6anflss8yz64g5pa00l8vvv0a2w9hpvz-gtdialog-1.4/share/gsettings-schemas/gtdialog-1.4/glib-2.0/schemas/ install
gtdialog> install -d /nix/store/6anflss8yz64g5pa00l8vvv0a2w9hpvz-gtdialog-1.4/bin
gtdialog> install gtdialog /nix/store/6anflss8yz64g5pa00l8vvv0a2w9hpvz-gtdialog-1.4/bin
gtdialog> Running phase: dropIconThemeCache
gtdialog> Running phase: fixupPhase
gtdialog> shrinking RPATHs of ELF executables and libraries in /nix/store/6anflss8yz64g5pa00l8vvv0a2w9hpvz-gtdialog-1.4
gtdialog> shrinking /nix/store/6anflss8yz64g5pa00l8vvv0a2w9hpvz-gtdialog-1.4/bin/gtdialog
gtdialog> checking for references to /build/ in /nix/store/6anflss8yz64g5pa00l8vvv0a2w9hpvz-gtdialog-1.4...
gtdialog> patching script interpreter paths in /nix/store/6anflss8yz64g5pa00l8vvv0a2w9hpvz-gtdialog-1.4
gtdialog> stripping (with command strip and flags -S -p) in  /nix/store/6anflss8yz64g5pa00l8vvv0a2w9hpvz-gtdialog-1.4/bin

```
