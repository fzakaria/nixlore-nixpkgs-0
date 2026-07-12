From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dblatex: use default python3
Date: Sun, 12 Jul 2026 22:45:45 +0000
Message-ID: <541222.c4953075297@nixpkgs.nixlore.dev>
In-Reply-To: <541222@nixpkgs.nixlore.dev>
References: <541222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541222#issuecomment-4953075297
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541222`
Commit: `52ad4c068369d880726fa61b29516b6f6ab61356`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- dia

  :white_check_mark: 19 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- auto-multiple-choice
- clevis
- dblatex
- dblatexFull
- denemo
- disorderfs
- frescobaldi
- rep (kakounePlugins.rep)
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- luksmeta
- python313Packages.jianpu-ly
- python314Packages.jianpu-ly
- solfege
- tang

---

dia
<pre>      |              ^~~~~
[502/573] Linking target app/libdiaapp.so
[503/573] Linking target plug-ins/wmf/libwmf_filter.so
[504/573] Linking target plug-ins/python/libpython_plugin.so
[505/573] Linking target plug-ins/libcairo_filter.so
[506/573] Linking target plug-ins/layout/liblayout_filter.so
[507/573] Linking target plug-ins/libcgm_filter.so
[508/573] Linking target plug-ins/xslt/libxslt_filter.so
[509/573] Linking target plug-ins/libdrs_filter.so
[510/573] Merging translations for data/org.gnome.Dia.desktop
[511/573] Merging translations for data/org.gnome.Dia.metainfo.xml
[512/573] Compiling C object plug-ins/libvdx_filter.so.p/vdx_vdx-xml.c.o
../plug-ins/vdx/vdx-xml.c: In function &#x27;vdx_write_object&#x27;:
../plug-ins/vdx/vdx-xml.c:3428:28: warning: variable &#x27;vdxText&#x27; set but not used [-Wunused-but-set-variable]
 3428 |     const struct vdx_Text *vdxText;
      |                            ^~~~~~~
../plug-ins/vdx/vdx-xml.c:3421:30: warning: variable &#x27;vdxShapes&#x27; set but not used [-Wunused-but-set-variable]
 3421 |     const struct vdx_Shapes *vdxShapes;
      |                              ^~~~~~~~~
ninja: build stopped: subcommand failed.</pre>
