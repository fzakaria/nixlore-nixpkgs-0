From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm-gps-map:_patch_libsoup_2.4_=E2=86=92_3.0?=
Date: Wed, 30 Jul 2025 10:32:26 +0000
Message-ID: <429473.c3135730914@nixpkgs.nixlore.dev>
In-Reply-To: <429473@nixpkgs.nixlore.dev>
References: <429473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429473#issuecomment-3135730914
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build darktable it includes map support:

`nix-build ./nixpkgs -A darktable`

```
...
Successfully managed to find version 5.2.0 in the output of the command /nix/store/hhj4cci8q6z97425qdcvf4xzpi1x9cm7-darktable-5.2.0/bin/darktable --version
darktable 5.2.0
Copyright (C) 2012-2025 Johannes Hanika and other contributors.

Compile options:
  Bit depth              -> 64 bit
  Debug                  -> DISABLED
  SSE2 optimizations     -> ENABLED
  OpenMP                 -> ENABLED
  OpenCL                 -> ENABLED
  Lua                    -> ENABLED  - API version 9.5.0
  Colord                 -> ENABLED
  gPhoto2                -> ENABLED
  OSMGpsMap              -> ENABLED  - map view is available
  GMIC                   -> ENABLED  - Compressed LUTs are supported
  GraphicsMagick         -> ENABLED
  ImageMagick            -> DISABLED
  libavif                -> DISABLED
  libheif                -> ENABLED
  libjxl                 -> ENABLED
  LibRaw                 -> ENABLED  - Version 0.22.0-Devel202502
  OpenJPEG               -> ENABLED
  OpenEXR                -> ENABLED
  WebP                   -> ENABLED
```

and in the built darktable the map tab is visible and functional.
