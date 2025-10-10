From: "jbsilva" <jbsilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK+3: Fails to build on nix-darwin (Tahoe 26.0.1) with sincos() error
Date: Fri, 10 Oct 2025 00:23:56 +0000
Message-ID: <450042.c3387859807@nixpkgs.nixlore.dev>
In-Reply-To: <450042@nixpkgs.nixlore.dev>
References: <450042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450042#issuecomment-3387859807
X-GitHub-Login: jbsilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here on Sequoia 15.6.1
```
[885/1158] Building translation po/bs/LC_MESSAGES/gtk30-bs.mo
[886/1158] Compiling C object docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o
FAILED: [code=1] docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o
clang -Idocs/tools/doc-shooter.p -Idocs/tools -I../docs/tools -I. -I.. -Igdk -I../gdk -Igtk -I../gtk -I../tests -Igdk/x11 -I../gdk/x11 -I/nix/store/v91r1bkx0ln0yp015m3ij6ab2fz9qslk-glib-2.84.4-dev/include -I/nix/store/v91r1>
../tests/gtkgears.c:309:5: error: call to undeclared library function 'sincos' with type 'void (double, double *, double *)'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  309 |     sincos(i * 2.0 * G_PI / teeth + da * 0, &s[0], &c[0]);
      |     ^
../tests/gtkgears.c:309:5: note: include the header <math.h> or explicitly provide a declaration for 'sincos'
1 error generated.
[887/1158] Generating symbol file gtk/libgtk-3.0.dylib.p/libgtk-3.0.dylib.symbols
[888/1158] Building translation po/ca/LC_MESSAGES/gtk30-ca.mo
[889/1158] Building translation po/ca@valencia/LC_MESSAGES/gtk30-ca@valencia.mo
[890/1158] Building translation po/ckb/LC_MESSAGES/gtk30-ckb.mo
[891/1158] Building translation po/crh/LC_MESSAGES/gtk30-crh.mo
[892/1158] Building translation po/cy/LC_MESSAGES/gtk30-cy.mo
[893/1158] Building translation po/cs/LC_MESSAGES/gtk30-cs.mo
[894/1158] Building translation po/da/LC_MESSAGES/gtk30-da.mo
[895/1158] Building translation po/de/LC_MESSAGES/gtk30-de.mo
[896/1158] Building translation po/en/LC_MESSAGES/gtk30-en.mo
[897/1158] Building translation po/dz/LC_MESSAGES/gtk30-dz.mo
[898/1158] Generating gdk/Gdk-3.0.typelib with a custom command
[899/1158] Building translation po/el/LC_MESSAGES/gtk30-el.mo
[900/1158] Generating gdk/GdkX11-3.0.gir with a custom command (wrapped by meson to set env)
[901/1158] Generating gtk/Gtk-3.0.gir with a custom command (wrapped by meson to set env)
../gtk/gtkentry.c:2116: Warning: Gtk: multiple comment blocks documenting 'GtkEntry:inner-border:' identifier (already seen at gtkentry.c:889).
../gtk/a11y/gtkcellaccessibleparent.c:45: Warning: Gtk: multiple comment blocks documenting 'gtk_cell_accessible_parent_get_cell_extents:' identifier (already seen at gtkcellaccessibleparent.c:45).
../gtk/a11y/gtkcellaccessibleparent.c:71: Warning: Gtk: multiple comment blocks documenting 'gtk_cell_accessible_parent_get_cell_area:' identifier (already seen at gtkcellaccessibleparent.c:71).
../gtk/a11y/gtkcellaccessibleparent.c:202: Warning: Gtk: multiple comment blocks documenting 'gtk_cell_accessible_parent_get_cell_position:' identifier (already seen at gtkcellaccessibleparent.c:202).
../gtk/a11y/gtkcellaccessibleparent.c:231: Warning: Gtk: multiple comment blocks documenting 'gtk_cell_accessible_parent_get_column_header_cells:' identifier (already seen at gtkcellaccessibleparent.c:231).
../gtk/a11y/gtkcellaccessibleparent.c:252: Warning: Gtk: multiple comment blocks documenting 'gtk_cell_accessible_parent_get_row_header_cells:' identifier (already seen at gtkcellaccessibleparent.c:252).
../gtk/a11y/gtkcontainercellaccessible.c:174: Warning: Gtk: multiple comment blocks documenting 'gtk_container_cell_accessible_get_children:' identifier (already seen at gtkcontainercellaccessible.c:174).
../gtk/a11y/gtktoplevelaccessible.c:302: Warning: Gtk: multiple comment blocks documenting 'gtk_toplevel_accessible_get_children:' identifier (already seen at gtktoplevelaccessible.c:302).
../gtk/gtktreeviewcolumn.c:1775: Warning: Gtk: invalid "closure" annotation: only valid on callback parameters
../gtk/gtkcelllayout.c:504: Warning: Gtk: invalid "closure" annotation: only valid on callback parameters
../gtk/gtkicontheme.c:4195: Warning: Gtk: invalid "closure" annotation: only valid on callback parameters
../gtk/gtkicontheme.c:4923: Warning: Gtk: invalid "closure" annotation: only valid on callback parameters
../gtk/gtkicontheme.c:5076: Warning: Gtk: invalid "closure" annotation: only valid on callback parameters
../gtk/gtkmain.c:2370: Warning: Gtk: invalid "closure" annotation: only valid on callback parameters
../gtk/gtkdnd.h:80: Warning: Gtk: gtk_drag_cancel: Methods must belong to the same namespace as the class they belong to
../gtk/gtkcelllayout.c:504: Warning: Gtk: invalid "closure" annotation: only valid on callback parameters
ninja: build stopped: subcommand failed.
```
