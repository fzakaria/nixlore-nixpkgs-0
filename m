From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] gegl: 0.4.62 -> 0.4.64
Date: Mon, 06 Oct 2025 22:06:14 +0000
Message-ID: <448806.c3374425113@nixpkgs.nixlore.dev>
In-Reply-To: <448806@nixpkgs.nixlore.dev>
References: <448806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448806#issuecomment-3374425113
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448806`
Commit: [`0e8bb04827d26818eb897749712a83af83bc7073`](https://github.com/NixOS/nixpkgs/commit/0e8bb04827d26818eb897749712a83af83bc7073) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e8bb04827d26818eb897749712a83af83bc7073..pull/448806/head))
Merge: [`55ccaf89d073fdf6f2c06891ec03bd8e8464c26c`](https://github.com/NixOS/nixpkgs/commit/55ccaf89d073fdf6f2c06891ec03bd8e8464c26c)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/18293534601

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- gegl
- gegl.dev
- gegl.devdoc
- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimp.dev (gimpPlugins.gimp.dev)
- gimp3 (gimp3Plugins.gimp)
- gimp3-with-plugins
- gimp3.dev (gimp3Plugins.gimp.dev)
- gimp3.devdoc (gimp3Plugins.gimp.devdoc)
- gimp3Plugins.gmic
- gimp3Plugins.lightning
- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gimplensfun
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.resynthesizer
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen
- gnome-photos
- gnome-photos.installedTests
- toppler

---
### `aarch64-linux`

  :white_check_mark: 25 packages built:

- gegl
- gegl.dev
- gegl.devdoc
- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimp.dev (gimpPlugins.gimp.dev)
- gimp3 (gimp3Plugins.gimp)
- gimp3-with-plugins
- gimp3.dev (gimp3Plugins.gimp.dev)
- gimp3.devdoc (gimp3Plugins.gimp.devdoc)
- gimp3Plugins.gmic
- gimp3Plugins.lightning
- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gimplensfun
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.resynthesizer
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen
- gnome-photos
- gnome-photos.installedTests
- toppler

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- gimp-with-plugins
- gimpPlugins.gmic
- gimpPlugins.lqrPlugin
- gimpPlugins.resynthesizer

  :white_check_mark: 12 packages built:

- gegl
- gegl.dev
- gegl.devdoc
- gimp (gimpPlugins.gimp)
- gimp.dev (gimpPlugins.gimp.dev)
- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gimplensfun
- gimpPlugins.lightning
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen

---

Error logs: `x86_64-darwin`

gimpPlugins.lqrPlugin
<pre>      | ^
/nix/store/27y7f0srj9pnjyg322m4j3rfc1xsifzw-gimp-2.10.38-dev/include/gimp-2.0/libgimpbase/gimpbasetypes.h:43:32: note: expanded from macro &#x27;GIMP_DEPRECATED_FOR&#x27;
   43 | #define GIMP_DEPRECATED_FOR(f) G_DEPRECATED_FOR(f)
      |                                ^
/nix/store/8lwb4vhy6fzh0j7kyhxmzrjkqcwvn9bc-glib-2.84.3-dev/include/glib-2.0/glib/gmacros.h:1277:44: note: expanded from macro &#x27;G_DEPRECATED_FOR&#x27;
 1277 | #define G_DEPRECATED_FOR(f) __attribute__((__deprecated__(&quot;Use &#x27;&quot; #f &quot;&#x27; instead&quot;)))
      |                                            ^
interface_aux.c:87:13: warning: &#x27;gimp_drawable_is_layer&#x27; is deprecated: Use &#x27;gimp_item_is_layer&#x27; instead [-Wdeprecated-declarations]
   87 |   g_assert (gimp_drawable_is_layer (ui_state-&gt;layer_on_edit_ID) == TRUE);
      |             ^
/nix/store/27y7f0srj9pnjyg322m4j3rfc1xsifzw-gimp-2.10.38-dev/include/gimp-2.0/libgimp/gimpdrawable.h:88:1: note: &#x27;gimp_drawable_is_layer&#x27; has been explicitly marked deprecated here
   88 | GIMP_DEPRECATED_FOR(gimp_item_is_layer)
      | ^
/nix/store/27y7f0srj9pnjyg322m4j3rfc1xsifzw-gimp-2.10.38-dev/include/gimp-2.0/libgimpbase/gimpbasetypes.h:43:32: note: expanded from macro &#x27;GIMP_DEPRECATED_FOR&#x27;
   43 | #define GIMP_DEPRECATED_FOR(f) G_DEPRECATED_FOR(f)
      |                                ^
/nix/store/8lwb4vhy6fzh0j7kyhxmzrjkqcwvn9bc-glib-2.84.3-dev/include/glib-2.0/glib/gmacros.h:1277:44: note: expanded from macro &#x27;G_DEPRECATED_FOR&#x27;
 1277 | #define G_DEPRECATED_FOR(f) __attribute__((__deprecated__(&quot;Use &#x27;&quot; #f &quot;&#x27; instead&quot;)))
      |                                            ^
4 warnings generated.</pre>

gimpPlugins.resynthesizer
<pre>checking for dgettext in libc... yes
checking for bind_textdomain_codeset... yes
checking for msgfmt... (cached) /nix/store/f76r7x2pymp75y0ry98245zn9h3rip7i-gettext-0.22.5/bin/msgfmt
checking for dcgettext... yes
checking if msgfmt accepts -c... yes
checking for gmsgfmt... (cached) /nix/store/f76r7x2pymp75y0ry98245zn9h3rip7i-gettext-0.22.5/bin/msgfmt
checking for xgettext... (cached) /nix/store/f76r7x2pymp75y0ry98245zn9h3rip7i-gettext-0.22.5/bin/xgettext
checking for catalogs to be installed...  es ru
checking for bind_textdomain_codeset... (cached) yes
checking for g_thread_init in -lgthread-2.0... yes
checking if GTK+ is version 2.7.0 or newer... yes
checking if GIMP is version 2.3.0 or newer... yes
checking for ranlib... ranlib
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating lib/Makefile
config.status: creating src/Makefile
config.status: creating src/resynthesizer/Makefile
config.status: creating src/resynthesizer-gui/Makefile</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- gimp-with-plugins
- gimpPlugins.gmic
- gimpPlugins.lqrPlugin
- gimpPlugins.resynthesizer

  :white_check_mark: 12 packages built:

- gegl
- gegl.dev
- gegl.devdoc
- gimp (gimpPlugins.gimp)
- gimp.dev (gimpPlugins.gimp.dev)
- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gimplensfun
- gimpPlugins.lightning
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen

---

Error logs: `aarch64-darwin`

gimpPlugins.lqrPlugin
<pre>  else \
    /nix/store/ibk02s7zgjdbpkag2f7kbcjzr9r55iwz-coreutils-9.7/bin/install -c -m 644 ./$lang.gmo $dir/gimp20-lqr-plugin.mo; \
    echo &quot;installing ./$lang.gmo as&quot; \
	 &quot;$dir/gimp20-lqr-plugin.mo&quot;; \
  fi; \
  if test -r $lang.gmo.m; then \
    /nix/store/ibk02s7zgjdbpkag2f7kbcjzr9r55iwz-coreutils-9.7/bin/install -c -m 644 $lang.gmo.m $dir/gimp20-lqr-plugin.mo.m; \
    echo &quot;installing $lang.gmo.m as $dir/gimp20-lqr-plugin.mo.m&quot;; \
  else \
    if test -r ./$lang.gmo.m ; then \
      /nix/store/ibk02s7zgjdbpkag2f7kbcjzr9r55iwz-coreutils-9.7/bin/install -c -m 644 ./$lang.gmo.m \
	$dir/gimp20-lqr-plugin.mo.m; \
      echo &quot;installing ./$lang.gmo.m as&quot; \
	   &quot;$dir/gimp20-lqr-plugin.mo.m&quot;; \
    else \
      true; \
    fi; \
  fi; \
done
installing it.gmo as /nix/store/ckdg8xc9hdlxk0s23wais50851ih961p-gimp-plugin-lqr-plugin-0.7.2/share/locale/it/LC_MESSAGES/gimp20-lqr-plugin.mo</pre>

gimpPlugins.resynthesizer
<pre> 1329 | #define GLIB_DEPRECATED_TYPE_FOR(f) G_DEPRECATED_FOR(f)
      |                                     ^
/nix/store/nzmcjnjmn5widbr4cn0z98hx2bl7p8by-glib-2.84.3-dev/include/glib-2.0/glib/gmacros.h:1277:44: note: expanded from macro &#x27;G_DEPRECATED_FOR&#x27;
 1277 | #define G_DEPRECATED_FOR(f) __attribute__((__deprecated__(&quot;Use &#x27;&quot; #f &quot;&#x27; instead&quot;)))
      |                                            ^
In file included from resynth-gui.c:48:
./resynth-gui.h:99:10: warning: &#x27;gimp_drawable_menu_new&#x27; is deprecated: Use &#x27;gimp_drawable_combo_box_new&#x27; instead [-Wdeprecated-declarations]
   99 |   menu = gimp_drawable_menu_new(constraint,
      |          ^
/nix/store/j2nnsrb485aw9b3baim295gc9lx7qkkw-gimp-2.10.38-dev/include/gimp-2.0/libgimp/gimpmenu.h:58:1: note: &#x27;gimp_drawable_menu_new&#x27; has been explicitly marked deprecated here
   58 | GIMP_DEPRECATED_FOR(gimp_drawable_combo_box_new)
      | ^
/nix/store/j2nnsrb485aw9b3baim295gc9lx7qkkw-gimp-2.10.38-dev/include/gimp-2.0/libgimpbase/gimpbasetypes.h:43:32: note: expanded from macro &#x27;GIMP_DEPRECATED_FOR&#x27;
   43 | #define GIMP_DEPRECATED_FOR(f) G_DEPRECATED_FOR(f)
      |                                ^
/nix/store/nzmcjnjmn5widbr4cn0z98hx2bl7p8by-glib-2.84.3-dev/include/glib-2.0/glib/gmacros.h:1277:44: note: expanded from macro &#x27;G_DEPRECATED_FOR&#x27;
 1277 | #define G_DEPRECATED_FOR(f) __attribute__((__deprecated__(&quot;Use &#x27;&quot; #f &quot;&#x27; instead&quot;)))
      |                                            ^
3 warnings generated.
clang  -g -O2 -Wall   -o resynthesizer_gui resynthesizer_gui-resynth-gui.o -L/nix/store/p95h87rbi56wc8qbawh7xxhg34y75lx9-gimp-2.10.38/lib -L/nix/store/7pm2j55xvs4dykr33mixq00gds4j7gha-gegl-0.4.64/lib -L/nix/store/387fyrn7pr90iwjc535qwa1sfmng4ghl-glib-2.84.3/lib -L/nix/store/dn0k3wp4z6gb8862mi7pfbglcxdbxg7n-json-glib-1.10.6/lib -L/nix/store/j9rxacgp6hhzf791k4kk11mm6drfxbcv-babl-0.1.116/lib -L/nix/store/3sndz6cdy7dih5hjfwbmrjpc0vxai5qy-gtk+-2.24.33/lib -L/nix/store/csrivg279cf5pihkfk94bkn571x88z5g-at-spi2-core-2.56.2/lib -L/nix/store/f4n861qgbkgaay0066q10nsnbflc7n6z-cairo-1.18.2/lib -L/nix/store/pn0zcy6wb85bakbm8wggwng0s897q729-gdk-pixbuf-2.42.12/lib -L/nix/store/hsymni2s1z9l47398byjphqwyv6dir3a-pango-1.56.3/lib -L/nix/store/cb7yw14gs1xvb3gqsih05ppkdiic5gm5-harfbuzz-10.2.0/lib -lgimpui-2.0 -lgimpwidgets-2.0 -lgimpmodule-2.0 -lgimp-2.0 -lgimpmath-2.0 -lgimpconfig-2.0 -lgimpcolor-2.0 -lgimpbase-2.0 -lgegl-0.4 -lgegl-npd-0.4 -lgmodule-2.0 -ljson-glib-1.0 -lbabl-0.1 -lgtk-quartz-2.0 -lgdk-quartz-2.0 -lpangocairo-1.0 -lpango-1.0 -lharfbuzz -latk-1.0 -lcairo -lgdk_pixbuf-2.0 -lgio-2.0 -lgobject-2.0 -lglib-2.0 -lgthread-2.0 </pre>
