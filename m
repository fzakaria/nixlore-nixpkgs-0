From: "skyethepinkcat" <skyethepinkcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chafa: webp format missing
Date: Wed, 14 Oct 2026 20:34:12 +0000
Message-ID: <574058.c6177858209@nixpkgs.nixlore.dev>
In-Reply-To: <574058@nixpkgs.nixlore.dev>
References: <574058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574058#issuecomment-6177858209
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is working on unstable:

```
$ nix run github:nixos/nixpkgs/nixos-unstable#chafa -- --version
Chafa version 1.18.3

Loaders:  AVIF GIF JPEG JXL PNG QOI SVG TIFF WebP XWD
Features: mmx sse4.1 popcnt avx2
Applying: mmx sse4.1 popcnt avx2

Copyright (C) 2018-2025 Hans Petter Jansson et al.
Incl. libnsgif copyright (C) 2004 Richard Wilson, copyright (C) 2008 Sean Fox
Incl. LodePNG copyright (C) 2005-2018 Lode Vandevenne
Incl. QOI decoder copyright (C) 2021 Dominic Szablewski

This is free software; see the source for copying conditions. There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.


$ nix run github:nixos/nixpkgs/nixos-26.05#chafa -- --version
Chafa version 1.18.2

Loaders:  AVIF GIF JPEG JXL PNG QOI SVG TIFF XWD
Features: mmx sse4.1 popcnt avx2
Applying: mmx sse4.1 popcnt avx2

Copyright (C) 2018-2025 Hans Petter Jansson et al.
Incl. libnsgif copyright (C) 2004 Richard Wilson, copyright (C) 2008 Sean Fox
Incl. LodePNG copyright (C) 2005-2018 Lode Vandevenne
Incl. QOI decoder copyright (C) 2021 Dominic Szablewski

This is free software; see the source for copying conditions. There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
```
