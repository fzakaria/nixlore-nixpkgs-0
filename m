From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: set meta.pkgConfigModules
Date: Sun, 24 Aug 2025 12:30:11 +0000
Message-ID: <436445.c3218071588@nixpkgs.nixlore.dev>
In-Reply-To: <436445@nixpkgs.nixlore.dev>
References: <436445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436445#issuecomment-3218071588
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436445`
Commit: `801fad36ce3d08cb1b8300e79e3a8d77270a6c3f`

---
### `x86_64-linux`

  :fast_forward: 15 packages marked as broken and skipped:

- haskellPackages.ghcjs-dom-hello
- haskellPackages.ghcjs-dom-hello.data
- haskellPackages.ghcjs-dom-hello.doc
- haskellPackages.gi-javascriptcore4
- haskellPackages.gi-javascriptcore4.doc
- haskellPackages.gi-webkit2
- haskellPackages.gi-webkit2.doc
- haskellPackages.jsaddle-hello
- haskellPackages.jsaddle-hello.doc
- haskellPackages.jsaddle-webkit2gtk
- haskellPackages.jsaddle-webkit2gtk.doc
- haskellPackages.reflex-dom
- haskellPackages.reflex-dom.doc
- haskellPackages.webkit2gtk3-javascriptcore
- haskellPackages.webkit2gtk3-javascriptcore.doc

  :x: 12 packages failed to build:

- haskellPackages.gi-adwaita
- haskellPackages.gi-adwaita.doc
- haskellPackages.gi-gdk4
- haskellPackages.gi-gdk4.doc
- haskellPackages.gi-gdkx114
- haskellPackages.gi-gdkx114.doc
- haskellPackages.gi-gsk
- haskellPackages.gi-gsk.doc
- haskellPackages.gi-gtk4
- haskellPackages.gi-gtk4.doc
- haskellPackages.gi-gtksource5
- haskellPackages.gi-gtksource5.doc

  :white_check_mark: 28 packages built:

- haskellPackages.Allure
- haskellPackages.Allure.doc
- haskellPackages.LambdaHack
- haskellPackages.LambdaHack.doc
- haskellPackages.WidgetRattus
- haskellPackages.WidgetRattus.doc
- haskellPackages.gi-javascriptcore
- haskellPackages.gi-javascriptcore6
- haskellPackages.gi-javascriptcore6.doc
- haskellPackages.libremidi
- haskellPackages.libremidi.doc
- haskellPackages.monomer
- haskellPackages.monomer-hagrid
- haskellPackages.monomer-hagrid.doc
- haskellPackages.monomer.doc
- haskellPackages.reflex-sdl2
- haskellPackages.reflex-sdl2.doc
- haskellPackages.sdl-try-drivers
- haskellPackages.sdl-try-drivers.doc
- haskellPackages.sdl2
- haskellPackages.sdl2-cairo
- haskellPackages.sdl2-cairo.doc
- haskellPackages.sdl2-gfx
- haskellPackages.sdl2-gfx.doc
- haskellPackages.sdl2-ttf
- haskellPackages.sdl2-ttf.doc
- haskellPackages.sdl2.data
- haskellPackages.sdl2.doc

---

Error logs: `x86_64-linux`

haskellPackages.gi-gdk4
<pre>Dependency gi-cairo >=1.0 && <1.1: using gi-cairo-1.0.30
Dependency gi-gdkpixbuf >=2.0 && <2.1: using gi-gdkpixbuf-2.0.32
Dependency gi-gio >=2.0 && <2.1: using gi-gio-2.0.38
Dependency gi-glib >=2.0 && <2.1: using gi-glib-2.0.30
Dependency gi-gobject >=2.0 && <2.1: using gi-gobject-2.0.31
Dependency gi-pango >=1.0 && <1.1: using gi-pango-1.0.30
Dependency haskell-gi >=0.26.14 && <0.27: using haskell-gi-0.26.16
Dependency haskell-gi-base >=0.26 && <0.27: using haskell-gi-base-0.26.9
Dependency haskell-gi-overloading <1.1: using haskell-gi-overloading-1.0
Dependency text >=1.0 && <3: using text-2.1.1
Dependency transformers >=0.4 && <1: using transformers-0.6.1.0
Dependency gtk4: using version 4.18.6
Error: Setup:
'/nix/store/kpm72cx1jysgxw485i2gj2dwwqrisxdk-pkg-config-wrapper-0.29.2/bin/pkg-config'
exited with an error:
Package libwebp was not found in the pkg-config search path.
Perhaps you should add the directory containing `libwebp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libwebp', required by 'libtiff-4', not found
</pre>

---

Seems like this needs to be done for other deps, too, to actually make it build?
