From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.114 -> 0.1.116
Date: Sat, 04 Oct 2025 13:08:42 +0000
Message-ID: <448110.r3301848805@nixpkgs.nixlore.dev>
In-Reply-To: <448110@nixpkgs.nixlore.dev>
References: <448110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448110#pullrequestreview-3301848805
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream changelog is pretty minimal, nixpkgs-review is happy on Linux x86_64.

> Many improvements for MSVC, and meson cleanups.

This is a pre-requisite to bump gegl to the latest version which include a security fix, requesting the backport.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448110`
Commit: `d3ad5c595abf68f073310cc8234ec49a0e0bb6ed`

---
### `x86_64-linux`

  :white_check_mark: 29 packages built:

- babl
- babl.dev
- babl.devdoc
- ctx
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

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
